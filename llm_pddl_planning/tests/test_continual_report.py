import csv
import json
import sys
import tempfile
import unittest
from pathlib import Path

SRC = Path(__file__).resolve().parents[1] / "src"
sys.path.insert(0, str(SRC))

from rw_analysis.plot_continual import aggregate, write_report


class TestContinualReport(unittest.TestCase):
    def test_sequential_goal_scores_and_completion_turn(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            run = root / "domain-a" / "model-greedy" / "seed_42"
            run.mkdir(parents=True)
            goals = [
                {"goal_index": 0, "iteration": 1, "sample": 1, "correspondence": 0.4,
                 "applicability": 0.5, "heldout_transition_count": 4},
                {"goal_index": 1, "iteration": 3, "sample": 1, "correspondence": 0.8,
                 "applicability": 1.0, "heldout_transition_count": 4},
            ]
            (run / "continual_task_0.json").write_text(json.dumps({
                "candidates": [{"score": 0.9, "score_at_evaluation": 0.4, "iteration": 1}],
                "goals_completed": goals, "heldout_correspondence": {"score": 0.8},
                "population_metrics": {"unique_texts": 1, "unique_fraction": 1.0},
            }))
            (run / "continual_summary.json").write_text(json.dumps({
                "status": "completed", "search": "greedy", "score_mode": "correspondence",
                "sequential_goals": True, "tasks": [{
                    "task_index": 0, "status": "iteration_limit", "goal_reached": True,
                    "elapsed_seconds": 10, "trace_file": "continual_task_0.json",
                    "random_walk_evaluation": {"status": "skipped"},
                }],
            }))
            out = root / "report"
            write_report([run], out)
            with (out / "sequential_goals.csv").open(newline="") as file:
                rows = list(csv.DictReader(file))
            self.assertEqual([row["correspondence"] for row in rows], ["0.4", "0.8"])
            with (out / "continual_tasks.csv").open(newline="") as file:
                row = next(csv.DictReader(file))
            self.assertEqual(row["iteration_to_goal"], "3")
            self.assertEqual(row["goals_completed"], "2")
            self.assertEqual(row["unique_candidate_fraction"], "1.0")

    def test_domain_weighting_and_missing_walk_scores(self):
        rows = [
            {"domain": "a", "method": "greedy", "goal_reached": True,
             "rw_score": 1.0, "rw_t_to_gen_frac": 1.0, "rw_gen_to_t_frac": 1.0},
            {"domain": "a", "method": "greedy", "goal_reached": False,
             "rw_score": None, "rw_t_to_gen_frac": None, "rw_gen_to_t_frac": None},
            {"domain": "b", "method": "greedy", "goal_reached": True,
             "rw_score": 0.0, "rw_t_to_gen_frac": 0.0, "rw_gen_to_t_frac": 0.0},
        ]
        result = aggregate(rows)["greedy"]
        self.assertEqual(result["goal_reached"], 0.75)
        self.assertEqual(result["rw_score"], 0.5)
        self.assertEqual(result["rw_score_domains"], 2)

    def test_report_outputs_and_marks_partial_time(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            runs = []
            for method in ("greedy", "evolve"):
                run = root / "domain-a" / f"model-{method}" / "seed_42"
                run.mkdir(parents=True)
                task = {"candidates": [{"score": 0.5}, {"score": 0.7}]}
                (run / "continual_task_0.json").write_text(json.dumps(task))
                summary = {"status": "completed", "search": method, "tasks": [{
                    "task_index": 0, "status": "iteration_limit", "goal_reached": False,
                    "elapsed_seconds": 10, "elapsed_time_incomplete": True,
                    "trace_file": "continual_task_0.json",
                    "random_walk_evaluation": {"status": "completed", "rw_score": 0.5,
                                               "rw_t_to_gen_frac": 0.4,
                                               "rw_gen_to_t_frac": 0.6, "elapsed_seconds": 5},
                }]}
                (run / "continual_summary.json").write_text(json.dumps(summary))
                runs.append(run)
            out = root / "report"
            write_report(runs, out)
            result = json.loads((out / "continual_summary.json").read_text())
            self.assertEqual(result["methods"]["evolve"]["rw_score"], 0.5)
            with (out / "continual_tasks.csv").open(newline="") as file:
                rows = list(csv.DictReader(file))
            self.assertEqual(len(rows), 2)
            self.assertEqual(rows[0]["search_time_incomplete"], "True")
            for name in ("continual_comparison.png", "continual_comparison.pdf"):
                self.assertGreater((out / name).stat().st_size, 0)
            for name in ("continual_progress.png", "continual_progress.pdf"):
                self.assertGreater((out / "domains" / "domain-a" / name).stat().st_size, 0)


if __name__ == "__main__":
    unittest.main()
