#!/usr/bin/env python3
"""Report continual search results without mixing them with standard runs."""

import argparse
import csv
import json
import statistics
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt


METRICS = ("rw_score", "rw_t_to_gen_frac", "rw_gen_to_t_frac")
METHODS = ("greedy", "evolve")


def collect_tasks(run_dirs):
    rows = []
    for run_dir in run_dirs:
        run_dir = Path(run_dir)
        summary_path = run_dir / "continual_summary.json"
        with summary_path.open(encoding="utf-8") as file:
            summary = json.load(file)
        if summary.get("status", "completed") != "completed":
            raise ValueError(f"Incomplete continual run: {summary_path}")
        method = summary["search"]
        if method not in METHODS:
            raise ValueError(f"Unknown search method {method!r} in {summary_path}")
        domain = run_dir.parent.parent.name
        for task in summary["tasks"]:
            with (run_dir / task["trace_file"]).open(encoding="utf-8") as file:
                details = json.load(file)
            walk = task["random_walk_evaluation"]
            scores = [candidate["score"] for candidate in details["candidates"]
                      if candidate.get("score") is not None]
            selected = next((candidate for candidate in details["candidates"]
                             if candidate.get("id") == details.get("best_candidate_id")), None)
            goal = next((candidate for candidate in details["candidates"]
                         if candidate.get("status") == "goal_reached"), None)
            completed_goals = details.get("goals_completed", [])
            goal_iteration = (completed_goals[-1]["iteration"]
                              if task["goal_reached"] and completed_goals else
                              goal.get("iteration") if goal else None)
            row = {
                "domain": domain, "method": method, "seed": run_dir.name,
                "input_mode": summary.get("input_mode", "template"),
                "feedback_mode": summary.get("feedback_mode", "trace"),
                "infer_predicates": summary.get("infer_predicates", False),
                "score_mode": summary.get("score_mode", "legacy"),
                "walk_strategy": summary.get("walk_strategy", "initial"),
                "sequential_goals": summary.get("sequential_goals", False),
                "task_index": task["task_index"], "status": task["status"],
                "goal_reached": task["goal_reached"], "attempts": len(details["candidates"]),
                "iterations_used": max((c.get("iteration", 0) for c in details["candidates"]), default=0),
                "iteration_to_goal": goal_iteration,
                "best_iteration": selected.get("iteration") if selected else None,
                "selected_score": selected.get("score") if selected else None,
                "goals_completed": len(completed_goals),
                "heldout_correspondence": details.get("heldout_correspondence", {}).get("score"),
                "unique_candidates": details.get("population_metrics", {}).get("unique_texts"),
                "unique_candidate_fraction": details.get("population_metrics", {}).get("unique_fraction"),
                "best_trace_score": max(scores) if scores and summary.get("score_mode", "legacy") == "legacy" else None,
                "best_search_score": max(scores) if scores else None,
                "search_seconds": task["elapsed_seconds"],
                "search_time_incomplete": task.get("elapsed_time_incomplete", False),
                "walk_status": walk["status"],
                "walk_count": walk.get("walk_count"),
                "walk_seconds": walk.get("elapsed_seconds"),
                **{metric: walk[metric] if walk["status"] == "completed" else None
                   for metric in METRICS},
                "run_dir": str(run_dir), "trace_file": task["trace_file"],
            }
            rows.append(row)
    if not rows:
        raise ValueError("No completed continual task results supplied")
    return rows


def aggregate_domains(rows):
    groups = {}
    for row in rows:
        key = (row["domain"], row["method"], row["input_mode"], row["feedback_mode"],
               row["infer_predicates"], row["score_mode"], row["walk_strategy"], row["sequential_goals"])
        groups.setdefault(key, []).append(row)
    metrics = ("goal_reached", "rw_score", "rw_t_to_gen_frac", "rw_gen_to_t_frac",
               "iterations_used", "iteration_to_goal", "best_iteration",
               "selected_score", "heldout_correspondence", "goals_completed", "attempts", "search_seconds",
               "unique_candidates", "unique_candidate_fraction")
    results = []
    for (domain, method, input_mode, feedback_mode, infer_predicates, score_mode,
         walk_strategy, sequential_goals), group in sorted(groups.items()):
        item = {"domain": domain, "method": method, "input_mode": input_mode,
                "feedback_mode": feedback_mode, "infer_predicates": infer_predicates,
                "score_mode": score_mode, "walk_strategy": walk_strategy,
                "sequential_goals": sequential_goals,
                "tasks": len(group), "seeds": len({row["seed"] for row in group})}
        for metric in metrics:
            values = [float(row[metric]) for row in group if row[metric] is not None]
            item[f"{metric}_mean"] = statistics.mean(values) if values else None
            item[f"{metric}_n"] = len(values)
        results.append(item)
    return results


def aggregate(rows):
    result = {}
    for method in METHODS:
        method_rows = [row for row in rows if row["method"] == method]
        domains = sorted({row["domain"] for row in method_rows})
        result[method] = {"tasks": len(method_rows), "domains": len(domains)}
        for metric in ("goal_reached", *METRICS):
            domain_means = []
            for domain in domains:
                values = [float(row[metric]) for row in method_rows
                          if row["domain"] == domain and row[metric] is not None]
                if values:
                    domain_means.append(statistics.mean(values))
            result[method][metric] = statistics.mean(domain_means) if domain_means else None
            result[method][f"{metric}_domains"] = len(domain_means)
    return result


def write_report(run_dirs, output_dir):
    rows = collect_tasks(run_dirs)
    output_dir = Path(output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)
    with (output_dir / "continual_tasks.csv").open("w", newline="", encoding="utf-8") as file:
        writer = csv.DictWriter(file, fieldnames=rows[0].keys())
        writer.writeheader()
        writer.writerows(rows)
    goal_rows = []
    for row in rows:
        with (Path(row["run_dir"]) / row["trace_file"]).open(encoding="utf-8") as file:
            details = json.load(file)
        for goal in details.get("goals_completed", []):
            goal_rows.append({key: row[key] for key in ("domain", "method", "seed", "feedback_mode",
                                                        "score_mode", "walk_strategy", "run_dir")}
                             | {key: goal[key] for key in ("goal_index", "iteration", "sample",
                                                           "correspondence", "applicability",
                                                           "heldout_transition_count")})
    if goal_rows:
        with (output_dir / "sequential_goals.csv").open("w", newline="", encoding="utf-8") as file:
            writer = csv.DictWriter(file, fieldnames=goal_rows[0].keys())
            writer.writeheader()
            writer.writerows(goal_rows)
    domain_rows = aggregate_domains(rows)
    with (output_dir / "continual_domain_means.csv").open("w", newline="", encoding="utf-8") as file:
        writer = csv.DictWriter(file, fieldnames=domain_rows[0].keys())
        writer.writeheader()
        writer.writerows(domain_rows)
    conditions = {(row["input_mode"], row["feedback_mode"], row["infer_predicates"],
                   row["score_mode"], row["walk_strategy"], row["sequential_goals"])
                  for row in rows}
    if len(conditions) > 1:
        condition_summaries = {}
        for input_mode, feedback_mode, infer, score_mode, walk_strategy, sequential in sorted(conditions):
            name = f"{input_mode}-{feedback_mode}-infer-{str(infer).lower()}-{score_mode}-{walk_strategy}-sequential-{str(sequential).lower()}"
            selected_runs = sorted({row["run_dir"] for row in rows
                                    if (row["input_mode"], row["feedback_mode"],
                                        row["infer_predicates"], row["score_mode"], row["walk_strategy"],
                                        row["sequential_goals"])
                                    == (input_mode, feedback_mode, infer, score_mode, walk_strategy, sequential)})
            write_report(selected_runs, output_dir / "conditions" / name)
            condition_summaries[name] = aggregate([row for row in rows
                                                   if row["run_dir"] in selected_runs])
        with (output_dir / "continual_summary.json").open("w", encoding="utf-8") as file:
            json.dump({"conditions": condition_summaries, "domains": domain_rows, "tasks": rows},
                      file, indent=2, allow_nan=False)
        return
    summary = aggregate(rows)
    with (output_dir / "continual_summary.json").open("w", encoding="utf-8") as file:
        json.dump({"aggregation": "mean across tasks within each domain, then across domains",
                   "methods": summary, "tasks": rows}, file, indent=2, allow_nan=False)

    metrics = ("goal_reached", *METRICS)
    labels = ("Goal reached", "Random-walk score", "True → generated", "Generated → true")
    fig, ax = plt.subplots(figsize=(10, 5))
    for offset, method in enumerate(METHODS):
        for index, metric in enumerate(metrics):
            value = summary[method][metric]
            if value is not None:
                ax.bar(index + (offset - 0.5) * 0.35, value, width=0.35,
                       color=("#2563eb", "#dc2626")[offset],
                       label=method if index == 0 else None)
    ax.set_xticks(range(len(labels)), labels)
    ax.set_ylim(0, 1)
    ax.set_ylabel("Fraction (equal weight per domain)")
    ax.set_title("Continual search: task success and final random walks")
    ax.legend()
    fig.tight_layout()
    for suffix in ("png", "pdf"):
        fig.savefig(output_dir / f"continual_comparison.{suffix}", dpi=150)
    plt.close(fig)
    for domain in sorted({row["domain"] for row in rows}):
        fig, (progress, walks, goals) = plt.subplots(1, 3, figsize=(16, 4))
        domain_rows = [row for row in rows if row["domain"] == domain]
        for row in domain_rows:
            path = Path(row["run_dir"]) / row["trace_file"]
            with path.open(encoding="utf-8") as file:
                candidates = json.load(file)["candidates"]
            if candidates:
                progress.plot(range(1, len(candidates) + 1),
                              [candidate.get("score_at_evaluation", candidate.get("score"))
                               for candidate in candidates],
                              marker=".", label=f"{row['method']} task {row['task_index'] + 1}")
        is_correspondence = domain_rows[0]["score_mode"] == "correspondence"
        is_paired_validation = domain_rows[0]["score_mode"] == "paired_validation"
        progress.set_title("Correspondence at evaluation" if is_correspondence else
                           "Goal validation at evaluation" if is_paired_validation else
                           "Trace score by attempt (2 = goal)")
        progress.set_xlabel("Candidate attempt")
        progress.set_ylabel("Correspondence" if is_correspondence else
                            "Goal validation" if is_paired_validation else "Trace score")
        if progress.lines:
            progress.legend(fontsize="small")
        for offset, method in enumerate(METHODS):
            method_rows = [row for row in domain_rows if row["method"] == method]
            for index, metric in enumerate(METRICS):
                values = [row[metric] for row in method_rows if row[metric] is not None]
                if values:
                    walks.bar(index + (offset - 0.5) * 0.35, statistics.mean(values),
                              width=0.35, color=("#2563eb", "#dc2626")[offset],
                              label=method if index == 0 else None)
        walks.set_xticks(range(3), ("Score", "True → gen", "Gen → true"))
        walks.set_ylim(0, 1)
        walks.set_title("Final random-walk scores")
        if walks.patches:
            walks.legend(fontsize="small")
        for offset, method in enumerate(METHODS):
            method_rows = [row for row in domain_rows if row["method"] == method]
            iterations = [row["iteration_to_goal"] for row in method_rows
                          if row["iteration_to_goal"] is not None]
            if iterations:
                goals.bar(offset, statistics.mean(iterations),
                          color=("#2563eb", "#dc2626")[offset])
            goals.text(offset, statistics.mean(iterations) if iterations else 0,
                       f"{len(iterations)}/{len(method_rows)}", ha="center", va="bottom")
        goals.set_xticks(range(len(METHODS)), METHODS)
        goals.set_ylabel("Mean turn (successful runs only)")
        goals.set_title("Turns to goal (successes / runs)")
        fig.suptitle(domain)
        fig.tight_layout()
        domain_dir = output_dir / "domains" / domain
        domain_dir.mkdir(parents=True, exist_ok=True)
        for suffix in ("png", "pdf"):
            fig.savefig(domain_dir / f"continual_progress.{suffix}", dpi=150)
        plt.close(fig)
    print(f"Continual report: {output_dir} ({len(rows)} tasks)")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--run-dir", action="append", required=True,
                        help="Completed seed directory; repeat for each run")
    parser.add_argument("--output-dir", required=True)
    args = parser.parse_args()
    write_report(args.run_dir, args.output_dir)


if __name__ == "__main__":
    main()
