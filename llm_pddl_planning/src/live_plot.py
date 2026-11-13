"""Live chart of a continual experiment's progress.

Polls continual_task_*.json and rewrites live_progress.png + live_progress.html
(auto-refreshing) next to it. Usage:
    python live_plot.py [seed_dir] [--interval 15]
Defaults to the most recently modified continual run under experiments/.
"""
import argparse
import glob
import json
import os
import time

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))


def latest_seed_dir():
    files = glob.glob(os.path.join(ROOT, "experiments", "**", "continual_task_*.json"), recursive=True)
    if not files:
        raise SystemExit("No continual_task_*.json found")
    return os.path.dirname(max(files, key=os.path.getmtime))


def load(path):
    for _ in range(3):
        try:
            with open(path) as f:
                return json.load(f)
        except (json.JSONDecodeError, OSError):
            time.sleep(0.5)
    return None


def render(seed_dir, out_png):
    files = sorted(glob.glob(os.path.join(seed_dir, "continual_task_*.json")))
    fig, axes = plt.subplots(2, 1, figsize=(11, 7), sharex=False)
    title = []
    for f in files:
        d = load(f)
        if not d:
            continue
        name = os.path.basename(f).replace("continual_task_", "task ").replace(".json", "")
        cands = d.get("candidates", [])
        its = [c["iteration"] for c in cands]
        scores = [c.get("score") or 0.0 for c in cands]
        best, run = [], float("-inf")
        for s in scores:
            run = max(run, s)
            best.append(run)
        ok = [i for i, t in zip(its, [c.get("status") for c in cands]) if t == "executed"]
        axes[0].scatter(its, scores, s=18, alpha=0.6, label=f"{name} score")
        axes[0].plot(its, best, drawstyle="steps-post", label=f"{name} best-so-far")
        traces = d.get("traces", [])
        solved = [1 if t.get("goal_reached") else 0 for t in traces]
        cum = [sum(solved[: i + 1]) for i in range(len(solved))]
        axes[1].plot(range(1, len(cum) + 1), cum, marker="o", label=f"{name} cumulative goals reached")
        title.append(
            f"{name}: {d.get('status')}, {len(cands)} candidates, "
            f"best={max(scores, default=0):.3f}, solved={sum(solved)}/{len(solved)}, "
            f"{d.get('elapsed_seconds', 0) / 60:.1f} min"
        )
    axes[0].set_ylabel("candidate score")
    axes[0].set_xlabel("iteration")
    axes[1].set_ylabel("cumulative goal reached")
    axes[1].set_xlabel("trace #")
    for a in axes:
        a.grid(alpha=0.3)
        a.legend(loc="upper left", fontsize=8)
    fig.suptitle("\n".join(title) + f"\nupdated {time.strftime('%H:%M:%S')}", fontsize=9)
    fig.tight_layout(rect=(0, 0, 1, 0.92))
    tmp = out_png + ".tmp.png"
    fig.savefig(tmp, dpi=110)
    plt.close(fig)
    os.replace(tmp, out_png)


def main():
    p = argparse.ArgumentParser()
    p.add_argument("seed_dir", nargs="?")
    p.add_argument("--interval", type=float, default=15)
    a = p.parse_args()
    seed_dir = a.seed_dir or latest_seed_dir()
    out_png = os.path.join(seed_dir, "live_progress.png")
    html = os.path.join(seed_dir, "live_progress.html")
    with open(html, "w") as f:
        f.write(
            f'<html><head><meta http-equiv="refresh" content="{int(a.interval)}"></head>'
            '<body style="margin:0"><img src="live_progress.png" style="width:100%"></body></html>'
        )
    print(f"Watching {seed_dir}\nChart: {out_png}\nHTML:  {html}", flush=True)
    while True:
        try:
            render(seed_dir, out_png)
        except Exception as e:
            print("render failed:", e, flush=True)
        time.sleep(a.interval)


if __name__ == "__main__":
    main()
