import contextlib
import io
import json
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))
import live_plot_terminal


class TestLivePlotTerminal(unittest.TestCase):
    def test_sequential_goal_progress_counts_multiple_goals_per_candidate(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "continual_task_0.json"
            path.write_text(json.dumps({
                "status": "in_progress", "score_mode": "sequential_correspondence",
                "identity": {"goals": ["a", "b", "c"]},
                "candidates": [{"id": "candidate", "iteration": 1, "score": 0.7,
                                "status": "evaluated"}],
                "goals_completed": [{"candidate_id": "candidate", "correspondence": 0.4,
                                     "applicability": 0.5, "goal_index": 0},
                                    {"candidate_id": "candidate", "correspondence": 0.8,
                                     "applicability": 1.0, "goal_index": 1}],
                "evidence_rounds": [{"count": 4}, {"count": 6}],
                "evidence": [{}] * 10,
            }))
            with patch.object(live_plot_terminal.plt, "terminal_size", return_value=(140, 24)), \
                    patch.object(live_plot_terminal.plt, "title") as title, \
                    contextlib.redirect_stdout(io.StringIO()):
                live_plot_terminal.draw_current(directory, 9)
            self.assertIn("solved 2/3", title.call_args.args[0])
            self.assertIn("last goal held-out=0.800", title.call_args.args[0])
            self.assertIn("evidence 2 rev/10 trans", title.call_args.args[0])

    def test_sequential_batch_bar_includes_running_goal_progress(self):
        infos = [
            {"state": "done", "sequential": True, "goals_done": 3, "total_goals": 3,
             "heldout_mean": 0.6, "evidence_revisions": 2, "candidates": 15},
            {"state": "running", "sequential": True, "goals_done": 1, "total_goals": 3,
             "heldout_mean": 0.2, "evidence_revisions": 1, "candidates": 4},
            {"state": "pending"},
        ]
        label = live_plot_terminal.bar(infos, "")
        self.assertIn("0.667 goal progress", label)
        self.assertIn("goals 4/6", label)
        self.assertIn("all-goals 1/2", label)
        self.assertIn("held-out 0.400 (n=2)", label)
        self.assertIn("evidence rev 1.5", label)
        self.assertIn("runs done 1/3", label)

    def test_legacy_batch_bar_unchanged(self):
        infos = [{"state": "done", "goal": True, "rw": 0.5, "turn": 2, "goal_turn": 1}]
        label = live_plot_terminal.bar(infos, "")
        self.assertIn("0.500 (n=1)", label)
        self.assertIn("goal 1/1", label)

    def test_draws_initial_checkpoint_with_no_candidates(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "continual_task_0.json"
            path.write_text(json.dumps({"status": "in_progress", "candidates": [],
                                        "traces": [], "elapsed_seconds": 0}))
            with patch.object(live_plot_terminal.plt, "terminal_size", return_value=(80, 24)), \
                    contextlib.redirect_stdout(io.StringIO()) as output:
                live_plot_terminal.draw_current(directory, 9)
            self.assertIn("0 cand", output.getvalue())

    def test_draws_after_first_candidate_arrives(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "continual_task_0.json"
            path.write_text(json.dumps({"status": "in_progress", "candidates": [
                {"iteration": 1, "score": -0.5, "status": "no_plan"}],
                "elapsed_seconds": 1}))
            with patch.object(live_plot_terminal.plt, "terminal_size", return_value=(80, 24)), \
                    contextlib.redirect_stdout(io.StringIO()) as output:
                live_plot_terminal.draw_current(directory, 9)
            self.assertIn("1 cand", output.getvalue())
            self.assertIn("best=-0.500", output.getvalue())


if __name__ == "__main__":
    unittest.main()
