import json
import sys
import tempfile
import unittest
from pathlib import Path

SRC = Path(__file__).resolve().parents[1] / "src"
if str(SRC) not in sys.path:
    sys.path.insert(0, str(SRC))

from rw_analysis.plot_search_progress import (  # noqa: E402
    aggregate_curve,
    collect_runs,
    random_walk_score,
    write_model_summary,
)


class TestSearchProgressPlot(unittest.TestCase):
    def test_domain_means_are_equally_weighted(self):
        series = [
            {
                "domain": "domain-a",
                "run_id": "run-a",
                "max_iteration": 1,
                "scores": {1: 0.2},
            },
            {
                "domain": "domain-a",
                "run_id": "run-a",
                "max_iteration": 1,
                "scores": {1: 0.4},
            },
            {
                "domain": "domain-b",
                "run_id": "run-b",
                "max_iteration": 1,
                "scores": {1: 0.8},
            },
        ]

        curve = aggregate_curve(series)

        self.assertAlmostEqual(curve[1][0], 0.55)
        self.assertEqual(curve[1][2], 2)

    def test_best_so_far_carries_last_valid_score(self):
        series = [
            {
                "domain": "domain-a",
                "run_id": "run-a",
                "max_iteration": 2,
                "scores": {1: 0.3, 2: None},
            },
            {
                "domain": "domain-b",
                "run_id": "run-b",
                "max_iteration": 2,
                "scores": {1: 0.7, 2: 0.2},
            },
        ]

        curve = aggregate_curve(series, best_so_far=True)

        self.assertAlmostEqual(curve[2][0], 0.5)

    def test_run_collection_reads_greedy_and_evolution_progress(self):
        with tempfile.TemporaryDirectory() as temp_dir:
            root = Path(temp_dir)
            for variant in ("greedy", "evolve"):
                run_dir = root / variant
                run_dir.mkdir()
                summary = {
                    "status": "completed",
                    "cfg": {
                        "gpt_args": {"model_name": "test-model"},
                        "target_domain_name": "test-domain",
                        "search_args": {"search_procedure": variant},
                        "planning_strategy_args": {"turns": 2},
                        "exp_flags": {},
                    },
                }
                (run_dir / "summary_logs.json").write_text(
                    json.dumps(summary), encoding="utf-8"
                )
                if variant == "greedy":
                    (run_dir / "run.log").write_text(
                        "Evaluating candidate 1/1\n"
                        "[greedy_search] Turn 1 rating: 0.400\n"
                        "turn 1/2 · rating 0.400 · best 0.400\n"
                        "[greedy_search] Turn 2 rating: -4.000\n"
                        "turn 2/2 · rating -4.000 · best 0.400\n",
                        encoding="utf-8",
                    )
                else:
                    progress_dir = run_dir / "search_progress"
                    progress_dir.mkdir()
                    trace = {
                        "iteration": 1,
                        "child_metrics": {"combined_score": 0.6},
                    }
                    (progress_dir / "evolution_candidate_1.jsonl").write_text(
                        json.dumps(trace) + "\n", encoding="utf-8"
                    )

            legacy_dir = root / "legacy"
            legacy_dir.mkdir()
            (legacy_dir / "summary_logs.json").write_text(
                json.dumps({
                    "status": "completed",
                    "cfg": {
                        "gpt_args": {"model_name": "test-model"},
                        "target_domain_name": "test-domain",
                        "search_args": {"search_procedure": "greedy"},
                        "exp_flags": {"use_trace_eval": True},
                    },
                }),
                encoding="utf-8",
            )

            runs, summaries, missing_traces = collect_runs(root)

        self.assertEqual(missing_traces, [])
        self.assertEqual(len(runs), 2)
        self.assertEqual(len(summaries), 2)
        self.assertEqual({run["search"] for run in runs}, {"greedy", "evolve"})
        self.assertEqual(
            {score for run in runs for score in run["scores"].values()},
            {0.4, 0.6, None},
        )

    def test_summary_averages_final_scores_equally_by_domain(self):
        summaries = [
            {
                "model": "test-model",
                "domain": "domain-a",
                "search": "greedy",
                "summary_metrics": {"rw_score": 0.2},
            },
            {
                "model": "test-model",
                "domain": "domain-a",
                "search": "greedy",
                "summary_metrics": {"rw_score": 0.4},
            },
            {
                "model": "test-model",
                "domain": "domain-b",
                "search": "greedy",
                "summary_metrics": {"rw_score": 0.8},
            },
            {
                "model": "test-model",
                "domain": "domain-a",
                "search": "evolve",
                "summary_metrics": {"rw_score": 0.7},
            },
        ]
        with tempfile.TemporaryDirectory() as temp_dir:
            output_dir = Path(temp_dir)
            write_model_summary([], summaries, "test-model", output_dir)
            report = json.loads(
                (output_dir / "experiment_summary.json").read_text(encoding="utf-8")
            )
            self.assertTrue((output_dir / "method_performance.png").is_file())
            self.assertTrue((output_dir / "method_performance.pdf").is_file())

        greedy_summary = next(
            arm for arm in report["arms"] if arm["search"] == "greedy"
        )
        self.assertAlmostEqual(
            greedy_summary["final_metrics"]["rw_score"]["mean_across_domains"],
            0.55,
        )
        self.assertEqual(
            greedy_summary["final_metrics"]["rw_score"]["domain_count"],
            2,
        )
        self.assertAlmostEqual(
            greedy_summary["final_metrics"]["rw_score"]["sem_across_domains"],
            0.25,
        )
        self.assertEqual({arm["search"] for arm in report["arms"]}, {"greedy", "evolve"})
        self.assertNotIn("trace_replay", report["arms"][0])

    def test_only_random_walk_scores_are_plotted(self):
        self.assertEqual(random_walk_score(2.0), 1.0)
        self.assertIsNone(random_walk_score(-1.0))
        self.assertIsNone(random_walk_score(-4.0))
        self.assertIsNone(random_walk_score(None))


if __name__ == "__main__":
    unittest.main()
