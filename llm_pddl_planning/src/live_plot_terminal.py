"""Live terminal dashboard of a continual experiment batch (needs `plotext`).

Top: charts for the run currently being written (score per iteration, goals reached).
Bottom: random-walk score (rw_score) of every domain in the same batch, greedy vs evolve.
A batch is identified by its run timestamp. The chart keeps conditions separate
and averages completed seeds within each domain and method.

Usage: python live_plot_terminal.py [seed_dir] [--batch-tag TAG] [--interval 5]
Defaults to the most recently modified continual run under experiments/ and follows
newer tasks in that batch. Pass a seed directory to pin it. Ctrl-C to quit.
"""
import argparse
import glob
import json
import os
import re
import time

import plotext as plt

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
EXP = os.path.join(ROOT, "experiments")
BAR_WIDTH = 40
GREEN, RED, YELLOW, GREY, CYAN, MAGENTA, RESET = (
    "\033[32m", "\033[31m", "\033[33m", "\033[90m", "\033[36m", "\033[35m", "\033[0m")


def latest_seed_dir():
    files = glob.glob(os.path.join(EXP, "**", "continual_task_*.json"), recursive=True)
    if not files:
        raise SystemExit("No continual_task_*.json found")
    return os.path.dirname(max(files, key=os.path.getmtime))


def latest_seed_in_batch(seed_dir):
    run_dir = os.path.dirname(seed_dir)
    match = re.search(r"(\d{8}-\d{6})(?:-(?:template|description)-(?:trace|validation))?$",
                      os.path.basename(run_dir))
    if not match:
        return seed_dir
    pattern = os.path.join(os.path.dirname(os.path.dirname(run_dir)), "*",
                           f"*{match.group(1)}*", "seed_*", "continual_task_*.json")
    files = glob.glob(pattern)
    return os.path.dirname(max(files, key=os.path.getmtime)) if files else seed_dir


def latest_seed_for_tag(batch_tag):
    pattern = os.path.join(EXP, "paper_table_2", "*", f"*-{glob.escape(batch_tag)}",
                           "seed_*", "continual_task_*.json")
    files = glob.glob(pattern)
    return os.path.dirname(max(files, key=os.path.getmtime)) if files else None


def load(path):
    try:
        with open(path) as f:
            return json.load(f)
    except (json.JSONDecodeError, OSError):
        return None


def draw_current(seed_dir, height):
    plt.clf()
    plt.theme("dark")
    plt.plot_size(plt.terminal_size()[0], height * 2)
    plt.subplots(2, 1)
    lines = []
    for f in sorted(glob.glob(os.path.join(seed_dir, "continual_task_*.json"))):
        d = load(f)
        if not d:
            continue
        name = os.path.basename(f)[len("continual_"):-len(".json")]
        cands = d.get("candidates", [])
        if d.get("score_mode") in ("correspondence", "sequential_correspondence"):
            metric = ("correspondence (current evidence)" if d.get("evidence")
                      else "goal validation (no evidence)")
        elif d.get("score_mode") in ("paired_validation", "sequential_validation"):
            metric = "goal validation"
        else:
            metric = "trace score"
        scored = [c for c in cands if c.get("score") is not None]
        its = [c["iteration"] for c in scored]
        scores = [c["score"] for c in scored]
        best = [max(scores[: i + 1]) for i in range(len(scores))]
        sequential = d.get("score_mode", "").startswith("sequential_")
        goals = d.get("goals_completed", [])
        if sequential:
            solved = [sum(goal["candidate_id"] == c.get("id") for goal in goals) for c in cands]
        else:
            solved = [1 if c.get("status") == "goal_reached" else 0 for c in cands]
        cum = [sum(solved[: i + 1]) for i in range(len(solved))]
        if scored:
            plt.subplot(1, 1)
            plt.scatter(its, scores, label=f"{name} {metric}", marker="dot")
            plt.plot(its, best, label=f"{name} best so far")
        if sequential and goals:
            plt.subplot(2, 1)
            xs = [g["goal_index"] + 1 for g in goals]
            plt.plot(xs, [g["correspondence"] for g in goals],
                     label=f"{name} held-out correspondence per goal", marker="dot")
            plt.plot(xs, [g["applicability"] for g in goals],
                     label=f"{name} held-out applicability per goal", marker="dot")
        elif cands:
            plt.subplot(2, 1)
            plt.plot(list(range(1, len(cum) + 1)), cum, label=f"{name} cumulative goals", marker="dot")
        evidence_rounds = len(d.get("evidence_rounds", []))
        transitions = len(d.get("evidence", []))
        invalid = sum(c.get("status") == "invalid_domain" for c in cands)
        lines.append(
            f"{name}: {d.get('status')} | {len(cands)} cand | "
            f"best={f'{max(scores):.3f}' if scores else 'unscored'} "
            f"| solved {sum(solved)}/{len(d['identity']['goals']) if sequential else len(solved)} "
            f"| {d.get('elapsed_seconds', 0) / 60:.1f} min"
            + (f" | last goal held-out={goals[-1]['correspondence']:.3f}" if goals else "")
            + (f" | evidence {evidence_rounds} rev/{transitions} trans"
               if d.get("score_mode") == "sequential_correspondence" else "")
            + (f" | invalid {invalid}" if invalid else "")
            + (" | correspondence" if d.get("score_mode") in ("correspondence", "sequential_correspondence") else "")
        )
    plt.subplot(1, 1)
    plt.title(" || ".join(lines))
    plt.subplot(2, 1)
    plt.xlabel("iteration / trace #")
    plt.show()


def best_turn(task):
    """Iteration of the selected candidate, and highest iteration reached."""
    cands = task.get("candidates", [])
    if not cands:
        return None, 0
    selected = next((c for c in cands if c.get("id") == task.get("best_candidate_id")), None)
    return (selected.get("iteration") if selected else None,
            max(c["iteration"] for c in cands))


def turn_label(info):
    return f" | best@{info['turn']}/{info['turns']}" if info.get("turn") else ""


def collect_batch(seed_dir, batch_tag=None):
    """Return {domain: {search: info}} for every run sharing the current run's timestamp."""
    run_dir = os.path.dirname(seed_dir)
    m = re.search(r"(\d{8}-\d{6})(-(?:template|description)-(?:trace|validation)"
                  r"(?:-correspondence-(?:initial|failure_prefix))?)?$",
                  os.path.basename(run_dir))
    if not m and batch_tag is None:
        return {}
    out = {}
    suffix = batch_tag if batch_tag is not None else m.group(1) + (m.group(2) or "")
    pattern = os.path.join(os.path.dirname(os.path.dirname(run_dir)), "*", f"*-{glob.escape(suffix)}")
    for run in glob.glob(pattern):
        domain = os.path.basename(os.path.dirname(run))
        search = "evolve" if "-evolve-" in run else "greedy" if "-greedy-" in run else "?"
        for sd in glob.glob(os.path.join(run, "seed_*")):
            info = {"state": "pending"}
            summary = load(os.path.join(sd, "continual_summary.json"))
            if summary and summary.get("tasks"):
                t = summary["tasks"][0]
                rw = t.get("random_walk_evaluation") or {}
                info = {
                    "state": "done",
                    "goal": t.get("goal_reached"),
                    "rw": rw.get("rw_score") if rw.get("status") == "completed" else None,
                    "rw_status": rw.get("status"),
                    "secs": t.get("elapsed_seconds", 0),
                }
            task = load(os.path.join(sd, "continual_task_0.json"))
            if task:
                if info["state"] == "pending":
                    info = {"state": "running", "secs": task.get("elapsed_seconds", 0)}
                info["turn"], info["turns"] = best_turn(task)
                goal = next((c for c in task.get("candidates", [])
                             if c.get("status") == "goal_reached"), None)
                goals = task.get("goals_completed", [])
                info["goal_turn"] = (goals[-1]["iteration"] if task.get("goal_reached") and goals
                                     else goal.get("iteration") if goal else None)
                total_goals = len(task.get("identity", {}).get("goals", []))
                if total_goals:
                    info["sequential"] = True
                    info["goals_done"] = len(goals)
                    info["total_goals"] = total_goals
                    info["heldout"] = goals[-1]["correspondence"] if goals else None
                    info["heldout_mean"] = (sum(g["correspondence"] for g in goals) / len(goals)
                                            if goals else None)
                    info["evidence_revisions"] = len(task.get("evidence_rounds", []))
                    info["candidates"] = len(task.get("candidates", []))
            out.setdefault(domain, {}).setdefault(search, []).append(info)
    return out


def bar(infos, color):
    if not infos:
        return f"{GREY}{'·' * BAR_WIDTH} pending{RESET}"
    sequential = any(info.get("sequential") for info in infos)
    if sequential:
        active = [info for info in infos if info.get("state") in ("running", "done")]
        if not active:
            return f"{YELLOW}{'░' * BAR_WIDTH} pending{RESET}"
        mean = lambda values: sum(values) / len(values)
        fractions = [info["goals_done"] / info["total_goals"] for info in active
                     if info.get("total_goals")]
        fraction = mean(fractions) if fractions else 0.0
        n = round(fraction * BAR_WIDTH)
        done = [info for info in active if info["state"] == "done"]
        solved_all = [info for info in active if info.get("goals_done") == info.get("total_goals")]
        heldout = [info["heldout_mean"] for info in active if info.get("heldout_mean") is not None]
        evidence = [info["evidence_revisions"] for info in active
                    if info.get("evidence_revisions") is not None]
        candidates = [info.get("candidates", 0) for info in active]
        label = (f" | goals {sum(i.get('goals_done', 0) for i in active)}"
                 f"/{sum(i.get('total_goals', 0) for i in active)}"
                 f" | all-goals {len(solved_all)}/{len(active)}"
                 + (f" | held-out {mean(heldout):.3f} (n={len(heldout)})" if heldout else "")
                 + (f" | evidence rev {mean(evidence):.1f}" if any(evidence) else "")
                 + f" | cand {mean(candidates):.1f} | runs done {len(done)}/{len(infos)}")
        return (f"{color}{'█' * n}{GREY}{'░' * (BAR_WIDTH - n)}{RESET}"
                f" {fraction:.3f} goal progress{label}")
    done = [info for info in infos if info["state"] == "done"]
    if not done:
        return f"{YELLOW}{'░' * BAR_WIDTH} running/pending{RESET}"
    scores = [info["rw"] for info in done if info["rw"] is not None]
    wins = [info for info in done if info["goal"]]
    turns = [info["goal_turn"] for info in wins if info.get("goal_turn") is not None]
    best = [info["turn"] for info in done if info.get("turn") is not None]
    mean = lambda values: sum(values) / len(values)
    label = (f" | goal {len(wins)}/{len(done)}"
             + (f" | goal turn {mean(turns):.1f} (n={len(turns)})" if turns else "")
             + (f" | best turn {mean(best):.1f}" if best else ""))
    if not scores:
        return f"{GREY}{'·' * BAR_WIDTH} rw unavailable (n=0){RESET}{label}"
    score = mean(scores)
    n = round(score * BAR_WIDTH)
    return (f"{color}{'█' * n}{GREY}{'░' * (BAR_WIDTH - n)}{RESET}"
            f" {score:.3f} (n={len(scores)}){label}")


def draw_batch(seed_dir, batch_tag=None):
    batch = collect_batch(seed_dir, batch_tag)
    if not batch:
        return
    all_infos = [i for d in batch.values() for runs in d.values() for i in runs]
    sequential = any(i.get("sequential") for i in all_infos)
    done = [i for i in all_infos if i["state"] == "done"]
    running = [i for i in all_infos if i["state"] == "running"]
    if sequential:
        goals_done = sum(i.get("goals_done", 0) for i in all_infos)
        goals_total = sum(i.get("total_goals", 0) for i in all_infos)
        header = (f"{CYAN}Sequential goal progress by domain "
                  f"(running runs included){RESET}  {len(done)}/{len(all_infos)} runs done, "
                  f"{len(running)} running, {goals_done}/{goals_total} goals completed")
    else:
        scored = [i["rw"] for i in done if i["rw"] is not None]
        mean = f"mean rw_score {sum(scored) / len(scored):.3f}" if scored else "no rw scores yet"
        header = (f"{CYAN}Random-walk score by domain (current input/feedback condition){RESET}"
                  f"  {len(done)} runs done, {mean}")
    print(f"\n{header}")
    width = max(len(d) for d in batch)
    for domain in sorted(batch):
        for search, color in (("greedy", CYAN), ("evolve", MAGENTA)):
            label = domain if search == "greedy" else ""
            print(f"{label.ljust(width)} {search} {bar(batch[domain].get(search), color)}")


def main():
    p = argparse.ArgumentParser()
    p.add_argument("seed_dir", nargs="?")
    p.add_argument("--batch-tag", help="Follow this exact comparison batch and condition")
    p.add_argument("--interval", type=float, default=5)
    p.add_argument("--chart-height", type=int, default=9, help="rows per current-run chart")
    a = p.parse_args()
    if a.interval <= 0:
        p.error("--interval must be positive")
    if a.seed_dir and a.batch_tag:
        p.error("Use either seed_dir or --batch-tag, not both")
    seed_dir = a.seed_dir or (None if a.batch_tag else latest_seed_dir())
    try:
        while True:
            if a.batch_tag:
                seed_dir = latest_seed_for_tag(a.batch_tag)
            elif not a.seed_dir:
                seed_dir = latest_seed_in_batch(seed_dir)
            print("\033[2J\033[H", end="")
            if seed_dir is None:
                print(f"Waiting for experiment batch {a.batch_tag} (Ctrl-C to quit)", flush=True)
                time.sleep(a.interval)
                continue
            draw_current(seed_dir, a.chart_height)
            draw_batch(seed_dir, a.batch_tag)
            print(f"{GREY}Watching {seed_dir}  updated {time.strftime('%H:%M:%S')} (Ctrl-C to quit){RESET}", flush=True)
            time.sleep(a.interval)
    except KeyboardInterrupt:
        pass


if __name__ == "__main__":
    main()
