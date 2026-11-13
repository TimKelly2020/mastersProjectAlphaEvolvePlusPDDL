import asyncio
import multiprocessing
import os
import sys
import tempfile
import time
import unittest
from pathlib import Path
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "llm_pddl_planning" / "src"))
sys.path.insert(0, str(ROOT / "openevolve"))

import comparison_runner
import live_plot_terminal
from evaluation import PlanningEvaluator
from openevolve.llm import rate_limit


def reserve(path, queue):
    rate_limit.WINDOW_SECONDS = 0.6
    rate_limit.SharedRateLimiter(path, 100, 1).acquire(10)
    queue.put(time.time())


class ParallelComparisonTests(unittest.TestCase):
    def test_launcher_opens_dashboard_for_run_before_starting_phases(self):
        config = {"OPENAI_API_KEY": "test-key", "LLM_INPUT_TPM": "1000",
                  "LLM_REQUESTS_PER_MINUTE": "5", "RUN_TAG": "custom",
                  "COMPARISON_INPUT": "description", "COMPARISON_FEEDBACK": "trace"}
        events = []
        with tempfile.TemporaryDirectory() as directory, \
                patch("comparison_runner.load_config", return_value=config), \
                patch("comparison_runner.tempfile.gettempdir", return_value=directory), \
                patch("comparison_runner.open_dashboard", side_effect=lambda tag: events.append(("chart", tag))), \
                patch("comparison_runner.run_phase", side_effect=lambda jobs, workers: events.append(("phase", jobs[0][0]))), \
                patch("comparison_runner.subprocess.run"), \
                patch.object(sys, "argv", ["comparison_runner.py"]):
            comparison_runner.main()
        self.assertEqual(events, [("chart", "custom-description-trace"),
                                  ("phase", "ood_domains"), ("phase", "connectR_Project")])

    def test_dashboard_opens_separate_windows_terminal_for_exact_batch(self):
        executable = {"wt.exe": "/windows/wt.exe", "wsl.exe": "/windows/wsl.exe"}
        with patch.dict(os.environ, {"WSL_DISTRO_NAME": "Ubuntu", "OPENAI_API_KEY": "secret"}), \
                patch("comparison_runner.shutil.which", side_effect=executable.get), \
                patch("comparison_runner.subprocess.run") as run:
            run.return_value.returncode = 0
            self.assertTrue(comparison_runner.open_dashboard("custom-template-trace"))
        args = run.call_args.args[0]
        self.assertEqual(args[:5], ["/windows/wt.exe", "-w", "new", "new-tab", "--title"])
        self.assertIn("wsl.exe", args)
        self.assertEqual(args[-2:], ["--batch-tag", "custom-template-trace"])
        self.assertNotIn("OPENAI_API_KEY", run.call_args.kwargs["env"])

    def test_dashboard_failure_prints_manual_command(self):
        with patch.dict(os.environ, {"WSL_DISTRO_NAME": "Ubuntu"}), \
                patch("comparison_runner.shutil.which", return_value="/windows/tool"), \
                patch("comparison_runner.subprocess.run", side_effect=OSError("no window")), \
                patch("builtins.print") as output:
            self.assertFalse(comparison_runner.open_dashboard("batch-template-trace"))
        self.assertIn("--batch-tag batch-template-trace", output.call_args.args[0])

    def test_dashboard_waits_for_exact_tag_and_supports_custom_tag(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            exp = root / "experiments"
            target = exp / "paper_table_2" / "domain" / "model-greedy-continual-custom-template-trace" / "seed_42"
            other = exp / "paper_table_2" / "domain" / "model-greedy-continual-other-template-trace" / "seed_42"
            with patch.object(live_plot_terminal, "EXP", str(exp)):
                self.assertIsNone(live_plot_terminal.latest_seed_for_tag("custom-template-trace"))
                for seed in (target, other):
                    seed.mkdir(parents=True)
                    (seed / "continual_task_0.json").write_text('{"candidates": []}')
                self.assertEqual(live_plot_terminal.latest_seed_for_tag("custom-template-trace"), str(target))
                batch = live_plot_terminal.collect_batch(str(target), "custom-template-trace")
                self.assertEqual(len(batch["domain"]["greedy"]), 1)

    def test_short_study_jobs_forward_budgets_and_seeds(self):
        config = {"SEEDS": "42,43", "MODEL_NAME": "test-model"}
        plan = comparison_runner.jobs(config, "test-20261111-104000")
        self.assertEqual(len(plan), 40)
        self.assertEqual([job[1] for job in plan[-8::4]], ["canonical", "canonical_countable"])
        for _, _, _, _, _, env in plan:
            self.assertEqual(env["BEST_OF_N"], "3")
            self.assertEqual(env["SEARCH_TURNS"], "5")
            self.assertEqual(env["RESUME_CONTINUAL"], "True")
            self.assertIn("--cfg.exp_flags.random_walk_count=20", env["EXTRA_MAIN_ARGS"])
            self.assertIn("--cfg.exp_flags.random_walk_batch_size=2", env["EXTRA_MAIN_ARGS"])

    def test_rate_limit_is_shared_between_processes(self):
        context = multiprocessing.get_context("spawn")
        with tempfile.TemporaryDirectory() as directory:
            path = str(Path(directory) / "limiter.sqlite")
            rate_limit.SharedRateLimiter(path, 100, 1)
            queue = context.Queue()
            processes = [context.Process(target=reserve, args=(path, queue)) for _ in range(2)]
            for process in processes:
                process.start()
            times = [queue.get(timeout=15), queue.get(timeout=15)]
            for process in processes:
                process.join(timeout=15)
                self.assertEqual(process.exitcode, 0)
            self.assertGreaterEqual(abs(times[1] - times[0]), 0.55)

    def test_twenty_walks_are_balanced_and_batched(self):
        class Env:
            def search_plan(self, *args):
                return "plan", True, ""

        evaluator = PlanningEvaluator(
            env=Env(), target_domain_pddl="true", target_problem_pddl="problem",
            target_gen_problem_pddl="problem", rw_feedback=True,
            predicate_descriptor_py="", exp_flags={"random_walk_count": 20,
                                                   "random_walk_batch_size": 2},
            bi_rw_feedback=True,
        )
        calls = []

        async def walk(domain, i):
            calls.append(i)
            return ("t_to_gen" if i % 2 == 0 else "gen_to_t", True, False)

        evaluator._evaluate_single_random_walk_async = walk
        result = asyncio.run(evaluator.evaluate_generated_domain_with_random_walks("generated", require_complete=True))
        self.assertEqual(result, (1.0, 1.0, 1.0))
        self.assertEqual(calls, list(range(20)))

    def test_config_parser_does_not_execute_shell_expressions(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / ".env.experiment"
            path.write_text("OPENAI_API_KEY='$(touch ignored)'\nMODEL_NAME=example\n")
            config = comparison_runner.load_config(path, {"MODEL_NAME": "override"})
            self.assertEqual(config["OPENAI_API_KEY"], "$(touch ignored)")
            self.assertEqual(config["MODEL_NAME"], "override")
            self.assertFalse((Path(directory) / "ignored").exists())

    def test_scheduler_uses_two_workers_and_waits_for_completion(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "reproduce.sh").write_text("sleep 1\n")
            env = dict(os.environ)
            jobs = [("ood_domains", str(i), "42", "greedy", root / str(i), env)
                    for i in range(4)]
            start = time.monotonic()
            with patch.object(comparison_runner, "ROOT", root):
                comparison_runner.run_phase(jobs, 2)
            elapsed = time.monotonic() - start
            self.assertGreaterEqual(elapsed, 2)
            self.assertLess(elapsed, 5)
            self.assertTrue(all((job[4] / "launcher.log").exists() for job in jobs))

    def test_scheduler_surfaces_worker_failure(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "reproduce.sh").write_text("exit 7\n")
            job = ("ood_domains", "domain", "42", "greedy", root / "run", dict(os.environ))
            with patch.object(comparison_runner, "ROOT", root):
                with self.assertRaisesRegex(RuntimeError, "Run failed"):
                    comparison_runner.run_phase([job], 2)


if __name__ == "__main__":
    unittest.main()
