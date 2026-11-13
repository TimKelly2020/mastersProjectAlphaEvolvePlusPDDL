"""Compare correspondence replay and validation-only search on selected domains."""

import argparse
import fcntl
import os
from pathlib import Path
import signal
import subprocess
import sys
import tempfile
import time

from comparison_runner import ROOT, jobs, load_config, open_dashboard, run_phase


DOMAINS = [
    ("ood_domains", "keyed_vault"),
    ("ood_domains", "crate_corridor"),
    ("ood_domains", "logistics00"),
    ("ood_domains", "depot"),
    ("ood_domains", "mprime"),
]
SEQUENTIAL_DOMAINS = [
    ("ood_domains", f"synthetic_protocol_{index:02}") for index in range(1, 13)
]


def build_plan(config, tag, domains=None):
    domains = DOMAINS if domains is None else domains
    replay = jobs(dict(config, COMPARISON_FEEDBACK="trace",
                       CONTINUAL_SCORE="correspondence"), tag, domains)
    baseline = jobs(dict(config, COMPARISON_FEEDBACK="validation",
                         CONTINUAL_SCORE="paired_validation"), tag, domains)
    return [job for pair in zip(replay, baseline) for job in pair], replay, baseline


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", action="store_true")
    parser.add_argument("--tag", default=None)
    parser.add_argument("--sequential", action="store_true")
    parser.add_argument("--domain", action="append", choices=[name for _, name in SEQUENTIAL_DOMAINS])
    args = parser.parse_args()
    if args.domain and not args.sequential:
        parser.error("--domain requires --sequential")
    tag = args.tag or "domain-pilot-" + time.strftime("%Y%m%d-%H%M%S")
    import re
    if not re.fullmatch(r"[A-Za-z0-9._-]+", tag):
        raise ValueError("Tag must be a filesystem-safe name")
    config = load_config(ROOT / ".env.experiment", os.environ)
    config.setdefault("SEEDS", "42,43,44,45,46" if args.sequential else "42,43")
    if args.sequential:
        config["SEQUENTIAL_GOALS"] = "True"
        config.setdefault("CONTINUAL_INFER_PREDICATES", "False")
        config.setdefault("CONTINUAL_INCLUDE_DESCRIPTION", "True")
        config.setdefault("CONTINUAL_WALK_COUNT", "4")
        config.setdefault("CONTINUAL_WALK_LENGTH", "8")
    config.setdefault("BEST_OF_N", "3")
    config.setdefault("SEARCH_TURNS", "5")
    config.setdefault("RANDOM_WALK_COUNT", "20")
    config.setdefault("RANDOM_WALK_BATCH_SIZE", "2")
    config.setdefault("EXPERIMENT_WORKERS", "2")
    config.setdefault("COMPARISON_INPUT", "template")
    config.setdefault("CONTINUAL_WALK_STRATEGY", "failure_prefix")
    workers = int(config["EXPERIMENT_WORKERS"])
    walks = int(config["RANDOM_WALK_COUNT"])
    if workers < 1 or walks < 2 or walks % 2 or int(config["RANDOM_WALK_BATCH_SIZE"]) < 1:
        raise ValueError("Workers and walk batch size must be positive; walk count must be positive and even")
    domains = ([item for item in SEQUENTIAL_DOMAINS if not args.domain or item[1] in args.domain]
               if args.sequential else None)
    plan, replay, baseline = build_plan(config, tag, domains)
    print(f"Pilot {tag}: {len(plan)} runs, {workers} workers", flush=True)
    for _, domain, seed, method, _, env in plan:
        print(f"{domain} {method} seed={seed} {env['RUN_TAG']}", flush=True)
    if args.dry_run:
        return
    for key in ("OPENAI_API_KEY", "LLM_INPUT_TPM", "LLM_REQUESTS_PER_MINUTE"):
        if not config.get(key):
            raise ValueError(f"{key} must be configured")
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
        if config.get("OPEN_LIVE_CHART", "true").lower() in ("true", "1"):
            for batch in (replay[0][5]["RUN_TAG"], baseline[0][5]["RUN_TAG"]):
                open_dashboard(batch)
        run_phase(plan, workers)
        command = [config.get("PYTHON_BIN", sys.executable),
                   str(ROOT / "llm_pddl_planning/src/rw_analysis/plot_continual.py")]
        for job in plan:
            command.extend(["--run-dir", str(job[4])])
        report = ROOT / "llm_pddl_planning/experiments/paper_table_2" / f"reports-{tag}"
        command.extend(["--output-dir", str(report)])
        subprocess.run(command, cwd=ROOT, env=config, check=True)
        print(f"Completed pilot; report: {report}", flush=True)


if __name__ == "__main__":
    def terminate(_signal, _frame):
        raise KeyboardInterrupt

    signal.signal(signal.SIGTERM, terminate)
    main()
