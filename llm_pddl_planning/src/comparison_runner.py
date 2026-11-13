"""Run independent comparison jobs with bounded local concurrency."""

import argparse
import fcntl
import os
import re
import shlex
import shutil
import signal
import subprocess
import sys
import tempfile
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DOMAINS = [
    ("ood_domains", "alchemy_workshop"), ("ood_domains", "arcade_questnight"),
    ("ood_domains", "aviary_perches"), ("ood_domains", "concert_production"),
    ("ood_domains", "deep_sea_lift"), ("ood_domains", "dragon_transit"),
    ("ood_domains", "evacuation_convoy"), ("ood_domains", "forge_conveyor"),
    ("connectR_Project", "canonical"), ("connectR_Project", "canonical_countable"),
]


def load_config(path, environ):
    """Read KEY=value configuration without executing shell code."""
    config = {}
    if path.exists():
        for number, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
            line = line.strip()
            if not line or line.startswith("#"):
                continue
            key, separator, value = line.partition("=")
            if not separator or not re.fullmatch(r"[A-Z][A-Z0-9_]*", key):
                raise ValueError(f"{path}:{number}: expected KEY=value")
            parts = shlex.split(value, comments=True, posix=True)
            if len(parts) > 1:
                raise ValueError(f"{path}:{number}: quote values containing spaces")
            config[key] = parts[0] if parts else ""
    config.update(environ)
    return config


def jobs(config, tag, domains=None):
    seeds = config.get("SEEDS", "42,43").split(",")
    if not seeds or any(not seed.isdigit() for seed in seeds) or len(set(seeds)) != len(seeds):
        raise ValueError("SEEDS must be distinct comma-separated nonnegative integers")
    model = config.get("MODEL_NAME", "deepseek-v4-pro")
    if not re.fullmatch(r"[A-Za-z0-9._-]+", model):
        raise ValueError("MODEL_NAME must be a filesystem-safe name")
    input_mode = config.get("COMPARISON_INPUT", "template")
    feedback = config.get("COMPARISON_FEEDBACK", "trace")
    if input_mode not in ("template", "description") or feedback not in ("trace", "validation"):
        raise ValueError("Invalid comparison input or feedback condition")
    score_mode = config.get("CONTINUAL_SCORE", "legacy")
    walk_strategy = config.get("CONTINUAL_WALK_STRATEGY", "initial")
    if score_mode not in ("legacy", "correspondence", "paired_validation") or walk_strategy not in ("initial", "failure_prefix"):
        raise ValueError("Invalid continual score or walk strategy")
    if score_mode == "correspondence" and feedback != "trace":
        raise ValueError("Correspondence search requires trace feedback")
    if score_mode == "paired_validation" and feedback != "validation":
        raise ValueError("Paired validation requires validation feedback")
    counts = {}
    for name, default in (("CONTINUAL_WALK_COUNT", "2"), ("CONTINUAL_WALK_LENGTH", "5"),
                          ("CONTINUAL_HELDOUT_WALK_COUNT", "2")):
        value = config.get(name, default)
        if not value.isdigit() or int(value) < 1:
            raise ValueError(f"{name} must be a positive integer")
        counts[name] = value
    run_tag = f"{tag}-{input_mode}-{feedback}"
    if score_mode == "correspondence":
        run_tag += f"-correspondence-{walk_strategy}"
    elif score_mode == "paired_validation":
        run_tag += "-paired"
    sequential = config.get("SEQUENTIAL_GOALS", "False").lower()
    if sequential not in ("true", "false"):
        raise ValueError("SEQUENTIAL_GOALS must be True or False")
    infer_predicates = config.get("CONTINUAL_INFER_PREDICATES", "True").lower()
    if infer_predicates not in ("true", "false"):
        raise ValueError("CONTINUAL_INFER_PREDICATES must be True or False")
    include_description = config.get("CONTINUAL_INCLUDE_DESCRIPTION", "False").lower()
    if include_description not in ("true", "false"):
        raise ValueError("CONTINUAL_INCLUDE_DESCRIPTION must be True or False")
    if sequential == "true":
        if score_mode == "legacy" or input_mode != "template":
            raise ValueError("Sequential goals require paired search and template input")
        run_tag += "-sequential"
        if infer_predicates == "false":
            run_tag += "-givenpred"
        if include_description == "true":
            run_tag += "-described"
    result = []
    for data_dir, domain in DOMAINS if domains is None else domains:
        for seed in seeds:
            for method in ("greedy", "evolve"):
                run_dir = (ROOT / "llm_pddl_planning" / "experiments" / "paper_table_2" /
                           domain / f"{model}-{method}-continual-{run_tag}" / f"seed_{seed}")
                env = dict(config)
                env.update({
                    "EXPERIMENT_MODE": "continual", "TARGET_DOMAINS": f"{data_dir}:{domain}",
                    "EXPERIMENT_VARIANTS": method, "MAX_TASKS": "1", "SEEDS": seed,
                    "RESUME_CONTINUAL": config.get("RESUME_CONTINUAL", "True"),
                    "BEST_OF_N": config.get("BEST_OF_N", "3"),
                    "SEARCH_TURNS": config.get("SEARCH_TURNS", "5"),
                    "MODEL_NAME": model, "RUN_TAG": run_tag, "GENERATE_EXPERIMENT_REPORT": "False",
                    "EXTRA_MAIN_ARGS": (
                        f"--cfg.continual_input={input_mode} --cfg.continual_feedback={feedback} "
                        f"--cfg.continual_infer_predicates={infer_predicates.capitalize()} "
                        f"--cfg.continual_include_description={include_description.capitalize()} "
                        f"--cfg.exp_flags.random_walk_count={config.get('RANDOM_WALK_COUNT', '20')} "
                        f"--cfg.exp_flags.random_walk_batch_size={config.get('RANDOM_WALK_BATCH_SIZE', '2')} "
                        f"--cfg.continual_score={score_mode} --cfg.continual_walk_strategy={walk_strategy} "
                        f"--cfg.continual_walk_count={counts['CONTINUAL_WALK_COUNT']} "
                        f"--cfg.continual_walk_length={counts['CONTINUAL_WALK_LENGTH']} "
                        f"--cfg.continual_heldout_walk_count={counts['CONTINUAL_HELDOUT_WALK_COUNT']}"
                        f" --cfg.continual_sequential_goals={sequential.capitalize()}"
                    ),
                })
                result.append((data_dir, domain, seed, method, run_dir, env))
    return result


def run_phase(phase, workers):
    pending = iter(phase)
    active = {}
    try:
        while True:
            while len(active) < workers:
                job = next(pending, None)
                if job is None:
                    break
                _, domain, seed, method, run_dir, env = job
                run_dir.mkdir(parents=True, exist_ok=True)
                log = (run_dir / "launcher.log").open("a", encoding="utf-8")
                try:
                    process = subprocess.Popen(
                        ["bash", "reproduce.sh"], cwd=ROOT, env=env,
                        stdout=log, stderr=subprocess.STDOUT, start_new_session=True,
                    )
                except BaseException:
                    log.close()
                    raise
                active[process] = (job, log)
                print(f"Started {domain} {method} seed={seed}; log: {run_dir / 'launcher.log'}",
                      flush=True)
            if not active:
                return
            for process, (job, log) in list(active.items()):
                code = process.poll()
                if code is None:
                    continue
                log.close()
                del active[process]
                print(f"Finished {job[1]} {job[3]} seed={job[2]} exit={code}", flush=True)
                if code:
                    raise RuntimeError(f"Run failed; inspect {job[4] / 'launcher.log'}")
            if active:
                time.sleep(0.5)
    finally:
        for process in active:
            if process.poll() is None:
                os.killpg(process.pid, signal.SIGTERM)
        for process, (_, log) in active.items():
            try:
                process.wait(timeout=10)
            except subprocess.TimeoutExpired:
                os.killpg(process.pid, signal.SIGKILL)
                process.wait()
            log.close()


def open_dashboard(batch_tag):
    """Open a separate terminal if available; keep the run usable without a GUI."""
    script = ROOT / "llm_pddl_planning" / "src" / "live_plot_terminal.py"
    dashboard = [sys.executable, str(script), "--batch-tag", batch_tag]
    manual = shlex.join(dashboard)
    distro = os.environ.get("WSL_DISTRO_NAME")
    windows_terminal = shutil.which("wt.exe") if distro else None
    wsl = shutil.which("wsl.exe") if distro else None
    linux_terminal = shutil.which("x-terminal-emulator") if not distro else None
    if windows_terminal and wsl:
        command = [windows_terminal, "-w", "new", "new-tab", "--title",
                   "Experiment live charts", "wsl.exe", "--distribution", distro, "--exec", *dashboard]
    elif linux_terminal and (os.environ.get("DISPLAY") or os.environ.get("WAYLAND_DISPLAY")):
        command = [linux_terminal, "-e", *dashboard]
    else:
        print(f"Unable to open a terminal window. Start the dashboard manually:\n{manual}", flush=True)
        return False
    safe_env = os.environ.copy()
    safe_env.pop("OPENAI_API_KEY", None)
    # The venv's python is a symlink to the system python; when the terminal
    # resolves it, the venv context (and plotext) is lost. Export its
    # site-packages so the dashboard imports work with either interpreter.
    import sysconfig
    site_packages = sysconfig.get_paths()["purelib"]
    safe_env["PYTHONPATH"] = os.pathsep.join(
        [site_packages, *filter(None, [safe_env.get("PYTHONPATH")])]
    )
    try:
        result = subprocess.run(command, env=safe_env, capture_output=True, text=True, timeout=15)
        if result.returncode:
            raise RuntimeError(result.stderr.strip() or f"terminal exited with code {result.returncode}")
    except (OSError, subprocess.TimeoutExpired, RuntimeError) as error:
        print(f"Could not open the dashboard window: {error}\nStart it manually:\n{manual}", flush=True)
        return False
    print(f"Opened the live dashboard for {batch_tag}.", flush=True)
    return True


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()
    config = load_config(ROOT / ".env.experiment", os.environ)
    tag = config.get("RUN_TAG", "comparison-" + time.strftime("%Y%m%d-%H%M%S"))
    if not re.fullmatch(r"[A-Za-z0-9._-]+", tag):
        raise ValueError("RUN_TAG must be a filesystem-safe name")
    workers = int(config.get("EXPERIMENT_WORKERS", "2"))
    walks = int(config.get("RANDOM_WALK_COUNT", "20"))
    walk_workers = int(config.get("RANDOM_WALK_BATCH_SIZE", "2"))
    if workers < 1 or walks < 2 or walks % 2 or walk_workers < 1:
        raise ValueError("Workers and walk batch size must be positive; walk count must be positive and even")
    plan = jobs(config, tag)
    for _, domain, seed, method, _, _ in plan:
        print(f"{domain} {method} seed={seed}")
    print(f"Prepared {len(plan)} runs, {workers} workers, {walks} walks, tag {tag}", flush=True)
    if args.dry_run:
        return
    for key in ("OPENAI_API_KEY", "LLM_INPUT_TPM", "LLM_REQUESTS_PER_MINUTE"):
        if not config.get(key):
            raise ValueError(f"{key} is required; configure .env.experiment")
    if int(config["LLM_INPUT_TPM"]) < 1 or int(config["LLM_REQUESTS_PER_MINUTE"]) < 1:
        raise ValueError("Rate limits must be positive")
    limiter_dir = Path(tempfile.gettempdir()) / f"pddl-rate-limit-{os.getuid()}"
    limiter_dir.mkdir(mode=0o700, exist_ok=True)
    with (limiter_dir / "runner.lock").open("a") as lock:
        try:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError as error:
            raise RuntimeError("Another comparison runner is active for this user") from error
        for job in plan:
            job[5]["LLM_RATE_LIMIT_DB"] = str(limiter_dir / "requests.sqlite")
        chart_setting = config.get("OPEN_LIVE_CHART", "true").lower()
        if chart_setting not in ("true", "false", "1", "0"):
            raise ValueError("OPEN_LIVE_CHART must be true or false")
        if chart_setting in ("true", "1"):
            open_dashboard(plan[0][5]["RUN_TAG"])
        for phase in ("ood_domains", "connectR_Project"):
            run_phase([job for job in plan if job[0] == phase], workers)
        command = [config.get("PYTHON_BIN", sys.executable),
                   str(ROOT / "llm_pddl_planning/src/rw_analysis/plot_continual.py")]
        for job in plan:
            command.extend(["--run-dir", str(job[4])])
        command.extend(["--output-dir", str(ROOT / "llm_pddl_planning/experiments/paper_table_2" /
                                            f"reports-{tag}")])
        subprocess.run(command, cwd=ROOT, env=config, check=True)


if __name__ == "__main__":
    def terminate(_signal, _frame):
        raise KeyboardInterrupt

    signal.signal(signal.SIGTERM, terminate)
    main()
