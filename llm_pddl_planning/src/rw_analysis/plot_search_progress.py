#!/usr/bin/env python3
"""Plot random-walk scores over search iterations, averaged equally by domain."""

import argparse
import csv
import json
import math
import re
import statistics
from collections import defaultdict
from pathlib import Path

import matplotlib.pyplot as plt
from matplotlib.ticker import MaxNLocator


METHODS = {
    "greedy": "Greedy",
    "evolve": "Evolution",
}
COLORS = {
    "greedy": "#2563eb",
    "evolve": "#dc2626",
}
TURN_RE = re.compile(r"turn (\d+)/(\d+) · rating (-?\d+(?:\.\d+)?)")
GREEDY_TURN_RE = re.compile(r"\[greedy_search\] Turn (\d+) rating: (-?\d+(?:\.\d+)?)")
PROBLEM_CANDIDATE_RE = re.compile(r"Evaluating candidate (\d+)/\d+")
EVOLUTION_CANDIDATE_RE = re.compile(r"evolution_candidate_(\d+)\.jsonl$")


def random_walk_score(value):
    """Map solution ratings to their underlying walk score; omit non-scores."""
    if isinstance(value, bool) or not isinstance(value, (int, float)):
        return None
    if value == 2:
        return 1.0
    if 0 <= value <= 1:
        return float(value)
    return None


def _as_bool(value):
    if isinstance(value, str):
        return value.strip().lower() in {"1", "true", "yes", "on"}
    return bool(value)


def _record_series(series_by_candidate, run_id, domain, candidate, iteration, total, score):
    key = (run_id, candidate)
    series = series_by_candidate.setdefault(
        key,
        {
            "run_id": run_id,
            "domain": domain,
            "max_iteration": 0,
            "scores": {},
        },
    )
    series["max_iteration"] = max(series["max_iteration"], total, iteration)
    series["scores"][iteration] = score


def _read_greedy_log(run_dir, domain, configured_turns):
    log_path = run_dir / "run.log"
    if not log_path.is_file():
        return []

    series_by_candidate = {}
    seen_iterations = set()
    candidate = 1
    with log_path.open(encoding="utf-8") as log_file:
        for line in log_file:
            candidate_match = PROBLEM_CANDIDATE_RE.search(line)
            if candidate_match:
                candidate = int(candidate_match.group(1))
                continue
            match = TURN_RE.search(line)
            if match:
                iteration, total = int(match.group(1)), int(match.group(2))
                raw_score = float(match.group(3))
            else:
                match = GREEDY_TURN_RE.search(line)
                if not match:
                    continue
                iteration = int(match.group(1))
                total = configured_turns or iteration
                raw_score = float(match.group(2))
            key = (candidate, iteration)
            if key in seen_iterations:
                continue
            seen_iterations.add(key)
            score = random_walk_score(raw_score)
            _record_series(
                series_by_candidate,
                str(run_dir),
                domain,
                candidate,
                iteration,
                total,
                score,
            )
    return list(series_by_candidate.values())


def _read_evolution_traces(run_dir, domain):
    series_by_candidate = {}
    progress_dir = run_dir / "search_progress"
    if not progress_dir.is_dir():
        return []

    for trace_path in sorted(progress_dir.glob("evolution_candidate_*.jsonl")):
        candidate_match = EVOLUTION_CANDIDATE_RE.search(trace_path.name)
        if not candidate_match:
            continue
        candidate = int(candidate_match.group(1))
        with trace_path.open(encoding="utf-8") as trace_file:
            for line_number, line in enumerate(trace_file, start=1):
                if not line.strip():
                    continue
                try:
                    trace = json.loads(line)
                except json.JSONDecodeError as error:
                    raise ValueError(
                        f"Invalid evolution trace at {trace_path}:{line_number}: {error}"
                    ) from error
                iteration = int(trace["iteration"])
                metrics = trace.get("child_metrics") or {}
                score = random_walk_score(metrics.get("combined_score"))
                _record_series(
                    series_by_candidate,
                    str(run_dir),
                    domain,
                    candidate,
                    iteration,
                    iteration,
                    score,
                )
    return list(series_by_candidate.values())


def _read_candidate_log(run_dir, domain, search):
    """Read search_progress/candidates.jsonl: one row per evaluated LLM candidate.

    The x-axis is the candidate number (1 = first LLM candidate), counted the
    same way for every method. Returns None when the run predates this log.
    """
    log_path = run_dir / "search_progress" / "candidates.jsonl"
    if not log_path.is_file():
        return None
    rows = []
    with log_path.open(encoding="utf-8") as log_file:
        for line_number, line in enumerate(log_file, start=1):
            if not line.strip():
                continue
            try:
                rows.append(json.loads(line))
            except json.JSONDecodeError as error:
                raise ValueError(f"Invalid candidate log at {log_path}:{line_number}: {error}") from error
    rows.sort(key=lambda row: row["time"])
    series_by_candidate = {}
    counters = defaultdict(int)
    for row in rows:
        if row.get("search") != search:
            continue
        problem_candidate = int(row.get("problem_candidate", 1))
        counters[problem_candidate] += 1
        index = counters[problem_candidate]
        _record_series(
            series_by_candidate,
            str(run_dir),
            domain,
            problem_candidate,
            index,
            index,
            random_walk_score(row.get("rating")),
        )
    return list(series_by_candidate.values())


def collect_runs(experiments_dir):
    """Load per-iteration run series using the run config as metadata."""
    runs = []
    summaries = []
    missing_evolution_traces = []
    for summary_path in sorted(experiments_dir.rglob("summary_logs.json")):
        with summary_path.open(encoding="utf-8") as summary_file:
            summary = json.load(summary_file)
        if summary.get("status", "completed") != "completed":
            continue

        config = summary.get("cfg", {})
        model = config.get("gpt_args", {}).get("model_name")
        domain = config.get("target_domain_name")
        search = config.get("search_args", {}).get("search_procedure")
        if not model or not domain or search not in {"greedy", "evolve"}:
            continue
        if _as_bool(config.get("exp_flags", {}).get("use_trace_eval", False)):
            continue
        run_dir = summary_path.parent
        run_summary = {
            "model": model,
            "domain": domain,
            "search": search,
            "seed": config.get("seed"),
            "run_dir": str(run_dir),
            "summary_metrics": summary.get("summary_metrics", {}),
            "candidates_evaluated": summary.get("aux", {}).get("candidates_evaluated"),
            "solved_at_candidate": summary.get("aux", {}).get("solved_at_candidate"),
        }
        summaries.append(run_summary)
        series = _read_candidate_log(run_dir, domain, search)
        if series is not None:
            pass
        elif search == "greedy":
            turns = config.get("planning_strategy_args", {}).get("turns", 0)
            series = _read_greedy_log(run_dir, domain, int(turns or 0))
        else:
            series = _read_evolution_traces(run_dir, domain)
            if not series:
                missing_evolution_traces.append(str(run_dir))
        for item in series:
            item.update(
                {
                    "model": model,
                    "search": search,
                }
            )
        runs.extend(series)
    return runs, summaries, missing_evolution_traces


def aggregate_curve(series, best_so_far=False):
    """Average candidates within runs, runs within domains, then domains equally."""
    run_scores = defaultdict(lambda: defaultdict(list))
    for item in series:
        best = None
        for iteration in range(1, item["max_iteration"] + 1):
            score = item["scores"].get(iteration)
            if best_so_far:
                if score is not None:
                    best = score if best is None else max(best, score)
                score = best
            if score is not None:
                run_scores[(item["domain"], item["run_id"])][iteration].append(score)

    domain_scores = defaultdict(lambda: defaultdict(list))
    for (domain, _run_id), scores_by_iteration in run_scores.items():
        for iteration, scores in scores_by_iteration.items():
            domain_scores[iteration][domain].append(statistics.mean(scores))

    curve = {}
    for iteration, scores_by_domain in domain_scores.items():
        domain_means = [
            statistics.mean(run_scores_for_domain)
            for run_scores_for_domain in scores_by_domain.values()
        ]
        mean_score = statistics.mean(domain_means)
        standard_error = (
            statistics.stdev(domain_means) / math.sqrt(len(domain_means))
            if len(domain_means) > 1
            else 0.0
        )
        curve[iteration] = (mean_score, standard_error, len(domain_means))
    return curve


def _plot_curve(ax, series, title, best_so_far):
    plotted = False
    for method, label in METHODS.items():
        selected = [
            item
            for item in series
            if item["search"] == method
        ]
        if not selected:
            continue
        curve = aggregate_curve(selected, best_so_far=best_so_far)
        if not curve:
            continue
        iterations = sorted(curve)
        means = [curve[iteration][0] for iteration in iterations]
        errors = [curve[iteration][1] for iteration in iterations]
        domain_counts = {curve[iteration][2] for iteration in iterations}
        if len(domain_counts) == 1:
            count = domain_counts.pop()
            label = f"{label} (n={count} domain{'s' if count != 1 else ''})"
        else:
            label = (
                f"{label} (n={min(domain_counts)}-{max(domain_counts)} domains)"
            )
        color = COLORS[method]
        ax.plot(iterations, means, marker="o", linewidth=2, label=label, color=color)
        if any(errors):
            ax.fill_between(
                iterations,
                [max(0.0, mean - error) for mean, error in zip(means, errors)],
                [min(1.0, mean + error) for mean, error in zip(means, errors)],
                color=color,
                alpha=0.15,
            )
        plotted = True

    if not plotted:
        return False
    ax.set_title(title)
    ax.set_xlabel("Search iteration")
    ax.set_ylabel("Random-walk score")
    ax.set_ylim(0, 1)
    ax.xaxis.set_major_locator(MaxNLocator(integer=True, nbins=10))
    ax.grid(True, linestyle="--", alpha=0.35)
    ax.legend()
    return True


def plot_model(series, model, output_dir):
    model_series = [item for item in series if item["model"] == model]
    if not model_series:
        return []

    available_methods = {}
    for method in METHODS:
        selected = [
            item
            for item in model_series
            if item["search"] == method
        ]
        if aggregate_curve(selected):
            available_methods[method] = selected
    if not available_methods:
        return []
    domain_sets = [
        {
            item["domain"]
            for item in items
            if any(score is not None for score in item["scores"].values())
        }
        for items in available_methods.values()
    ]
    common_domains = set.intersection(*domain_sets)
    if not common_domains:
        raise ValueError(
            f"{model} has no domains with valid scores in common across its available search methods"
        )
    all_domains = set.union(*domain_sets)
    if common_domains != all_domains:
        print(
            f"{model}: averaging over shared domains only; excluding "
            f"{', '.join(sorted(all_domains - common_domains))} from unbalanced comparisons."
        )
    model_series = [item for item in model_series if item["domain"] in common_domains]

    output_dir.mkdir(parents=True, exist_ok=True)
    outputs = []
    for best_so_far, suffix, title in (
        (False, "per_iteration", "Random-walk score per iteration"),
        (True, "best_so_far", "Best random-walk score so far"),
    ):
        figure, ax = plt.subplots(figsize=(8, 5))
        has_data = _plot_curve(ax, model_series, title, best_so_far)
        if not has_data:
            plt.close(figure)
            continue
        figure.suptitle(f"{model} - mean across domains", y=1.02)
        figure.text(
            0.5,
            -0.01,
            "Each domain is equally weighted; shading is +/- 1 SEM across domains. "
            "Invalid evaluations are omitted; solution-found ratings count as 1.0.",
            ha="center",
            fontsize=8,
        )
        figure.tight_layout()
        for extension in ("png", "pdf"):
            output_path = output_dir / f"random_walk_{suffix}.{extension}"
            figure.savefig(output_path, bbox_inches="tight", dpi=180)
            outputs.append(output_path)
        plt.close(figure)
    return outputs


def _metric_stats_by_domain(summaries, metric):
    domain_runs = defaultdict(list)
    for run in summaries:
        value = run["summary_metrics"].get(metric)
        if isinstance(value, bool) or not isinstance(value, (int, float)):
            continue
        domain_runs[run["domain"]].append(float(value))
    domain_means = {
        domain: statistics.mean(values)
        for domain, values in domain_runs.items()
    }
    if not domain_means:
        return None, 0.0, 0
    values = list(domain_means.values())
    sem = statistics.stdev(values) / math.sqrt(len(values)) if len(values) > 1 else 0.0
    return statistics.mean(values), sem, len(values)


PERFORMANCE_METRICS = (
    ("correct_tasks_score", "Task success"),
    ("rw_score", "Random-walk score"),
    ("rw_t_to_gen_frac", "Target → generated"),
    ("rw_gen_to_t_frac", "Generated → target"),
)


def plot_method_performance(arms, model, output_dir):
    available = [
        (metric, label)
        for metric, label in PERFORMANCE_METRICS
        if any(metric in arm["final_metrics"] for arm in arms)
    ]
    if not available:
        return []

    figure, ax = plt.subplots(figsize=(9, 5))
    x_positions = list(range(len(available)))
    width = 0.34
    for method_index, method in enumerate(METHODS):
        arm = next((item for item in arms if item["search"] == method), None)
        if arm is None:
            continue
        values = [arm["final_metrics"].get(metric) for metric, _ in available]
        means = [value["mean_across_domains"] if value else 0.0 for value in values]
        errors = [value["sem_across_domains"] if value else 0.0 for value in values]
        positions = [
            x + (method_index - (len(METHODS) - 1) / 2) * width
            for x in x_positions
        ]
        bars = ax.bar(
            positions,
            means,
            width,
            yerr=errors,
            capsize=3,
            color=COLORS[method],
            label=METHODS[method],
        )
        for bar, value, error in zip(bars, values, errors):
            if value is not None:
                ax.annotate(
                    f"{value['mean_across_domains']:.2f}",
                    (bar.get_x() + bar.get_width() / 2, min(1.02, bar.get_height() + error + 0.02)),
                    ha="center",
                    va="bottom",
                    fontsize=8,
                )

    ax.set_title(f"{model} - final performance by search method")
    ax.set_ylabel("Mean score / success rate")
    ax.set_xticks(x_positions, [label for _, label in available])
    ax.set_ylim(0, 1.08)
    ax.grid(axis="y", linestyle="--", alpha=0.35)
    ax.legend()
    figure.text(
        0.5,
        0.01,
        "Runs/seeds are averaged within each domain, then domains are equally weighted; "
        "error bars show ±1 SEM across domains.",
        ha="center",
        fontsize=8,
    )
    figure.tight_layout(rect=(0, 0.05, 1, 1))
    outputs = []
    for extension in ("png", "pdf"):
        output_path = output_dir / f"method_performance.{extension}"
        figure.savefig(output_path, bbox_inches="tight", dpi=180)
        outputs.append(output_path)
    plt.close(figure)
    return outputs


def write_model_summary(series, summaries, model, output_dir):
    output_dir.mkdir(parents=True, exist_ok=True)
    model_summaries = [item for item in summaries if item["model"] == model]
    arms = []
    curve_rows = []
    for search, label in METHODS.items():
        arm_summaries = [
            item
            for item in model_summaries
            if item["search"] == search
        ]
        if not arm_summaries:
            continue

        arm_series = [
            item
            for item in series
            if item["model"] == model
            and item["search"] == search
        ]
        curve = aggregate_curve(arm_series)
        for iteration, (mean_score, sem, domain_count) in sorted(curve.items()):
            curve_rows.append(
                {
                    "search": search,
                    "iteration": iteration,
                    "mean_random_walk_score": mean_score,
                    "sem_across_domains": sem,
                    "domain_count": domain_count,
                }
            )

        final_metrics = {}
        for metric, _label in PERFORMANCE_METRICS:
            mean_value, sem, domain_count = _metric_stats_by_domain(arm_summaries, metric)
            if mean_value is not None:
                final_metrics[metric] = {
                    "mean_across_domains": mean_value,
                    "sem_across_domains": sem,
                    "domain_count": domain_count,
                }
        arms.append(
            {
                "search": search,
                "label": label,
                "run_count": len(arm_summaries),
                "domains": sorted({item["domain"] for item in arm_summaries}),
                "final_metrics": final_metrics,
            }
        )

    report = {
        "model": model,
        "aggregation": (
            "Average runs/seeds within each domain, then average domain means "
            "with equal weight."
        ),
        "evaluation": (
            "Random-walk evaluation only. Archived runs using the retired "
            "trace evaluator are excluded."
        ),
        "arms": arms,
        "runs": model_summaries,
        "iteration_curves": curve_rows,
    }
    with (output_dir / "experiment_summary.json").open("w", encoding="utf-8") as report_file:
        json.dump(report, report_file, indent=2)

    chart_paths = plot_method_performance(arms, model, output_dir)
    if curve_rows:
        with (output_dir / "iteration_curves.csv").open(
            "w", encoding="utf-8", newline=""
        ) as csv_file:
            writer = csv.DictWriter(csv_file, fieldnames=curve_rows[0].keys())
            writer.writeheader()
            writer.writerows(curve_rows)
    return chart_paths


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--experiments-dir",
        type=Path,
        default=Path("llm_pddl_planning/experiments"),
        help="Root directory containing completed run folders.",
    )
    parser.add_argument(
        "--output-dir",
        type=Path,
        help="Where to save the report (defaults to <experiments-dir>/reports).",
    )
    parser.add_argument(
        "--model",
        help="Plot only this model; by default, produce separate charts for each model.",
    )
    args = parser.parse_args()
    experiments_dir = args.experiments_dir
    if not experiments_dir.is_dir():
        parser.error(f"experiments directory does not exist: {experiments_dir}")

    series, summaries, missing_evolution_traces = collect_runs(experiments_dir)
    if missing_evolution_traces:
        print(
            "Skipping historical evolution runs without per-iteration traces "
            f"({len(missing_evolution_traces)} run(s)); rerun them to record progress."
        )
    models = sorted({item["model"] for item in summaries})
    if args.model:
        models = [model for model in models if model == args.model]
        if not models:
            parser.error(f"no per-iteration run data found for model: {args.model}")
    if not models:
        parser.error(f"no completed experiment runs found under {experiments_dir}")

    output_dir = args.output_dir or experiments_dir / "reports"
    outputs = []
    for model in models:
        model_output_dir = output_dir / re.sub(
            r"[^A-Za-z0-9._-]+", "_", model
        ).strip("_")
        outputs.extend(plot_model(series, model, model_output_dir))
        outputs.extend(write_model_summary(series, summaries, model, model_output_dir))
        outputs.append(model_output_dir / "experiment_summary.json")
        curves_path = model_output_dir / "iteration_curves.csv"
        if curves_path.is_file():
            outputs.append(curves_path)
    for output_path in outputs:
        print(output_path)


if __name__ == "__main__":
    main()
