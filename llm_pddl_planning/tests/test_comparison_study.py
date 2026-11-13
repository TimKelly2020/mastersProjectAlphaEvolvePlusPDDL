import json
import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "llm_pddl_planning" / "src"))
sys.path.insert(0, str(ROOT / "openevolve"))

from continual_learning import run_task
from live_plot_terminal import bar, collect_batch
from rw_analysis.plot_continual import aggregate_domains, collect_tasks, write_report


TEMPLATE = """(define (domain tiny) (:requirements :strips) (:predicates)
 (:action finish :parameters () :precondition () :effect ()))"""
TRUE = """(define (domain tiny) (:requirements :strips) (:predicates (ready) (done))
 (:action finish :parameters () :precondition (ready) :effect (done)))"""
PROBLEM = "(define (problem p) (:domain tiny) (:init (ready)) (:goal (done)))"


class Client:
    def __init__(self):
        self.prompts = []
        self.system = None

    def make_new_chat(self, system_message):
        self.system = system_message
        return "chat", None

    def complete_one_chat(self, conversation, prompt, temp):
        self.prompts.append(prompt)
        return "chat", f"```pddl\n{TRUE}\n```", {}


class Env:
    def __init__(self):
        self.validations = 0

    def search_plan(self, domain, problem):
        return "(finish)", True, "ok"

    def validate_plan(self, domain, problem, plan):
        self.validations += 1
        return self.validations == 3, ""


class ComparisonStudyTests(unittest.TestCase):
    def test_launcher_matrix_and_predicate_free_inputs(self):
        output = subprocess.run(
            ["bash", "run_comparison.sh", "--dry-run"], cwd=ROOT, check=True,
            capture_output=True, text=True,
        ).stdout.splitlines()
        self.assertIn("Prepared 40 runs, 2 workers, 20 walks", output[-1])
        targets = list(dict.fromkeys(line.split()[0] for line in output[:-1]))
        self.assertEqual(len(targets), 10)
        self.assertEqual(targets[-2:], ["canonical", "canonical_countable"])
        for name in targets:
            data_dir = "connectR_Project" if name in targets[-2:] else "ood_domains"
            directory = ROOT / "llm_pddl_planning" / "data" / data_dir / name
            template = (directory / "domain_template.pddl").read_text()
            self.assertRegex(template, r"\(:predicates\s*\)")
            self.assertTrue((directory / "domain.nl").is_file())
            self.assertTrue((directory / "p01.pddl").is_file())

    def test_terminal_batch_means_seeds_without_mixing_conditions(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            for seed, score, condition in [(42, 0.4, "trace"), (43, 0.8, "trace"),
                                           (42, 0.0, "validation")]:
                run = root / "domain" / f"model-greedy-continual-study-20261111-101000-template-{condition}" / f"seed_{seed}"
                run.mkdir(parents=True)
                (run / "continual_task_0.json").write_text(json.dumps({
                    "best_candidate_id": "best",
                    "candidates": [{"id": "best", "iteration": 2, "status": "goal_reached"}],
                }))
                (run / "continual_summary.json").write_text(json.dumps({"tasks": [{
                    "goal_reached": True, "elapsed_seconds": 10,
                    "random_walk_evaluation": {"status": "completed", "rw_score": score},
                }]}))
                if condition == "trace":
                    selected = run
            batch = collect_batch(str(selected))
            infos = batch["domain"]["greedy"]
            self.assertEqual(len(infos), 2)
            label = bar(infos, "")
            self.assertIn("0.600 (n=2)", label)
            self.assertIn("goal turn 2.0 (n=2)", label)

    def test_trace_arm_uses_replay_with_the_same_predicate_free_template(self):
        client = Client()
        with tempfile.TemporaryDirectory() as directory:
            with patch("continual_learning.execute_plan_trace", return_value={
                "steps": [], "goal_reached": True,
            }) as replay:
                result = run_task(
                    true_domain=TRUE, template=TEMPLATE, problem=PROBLEM, client=client,
                    env=Env(), search="greedy", turns=1, best_of_n=3,
                    time_limit_seconds=120, output_path=os.path.join(directory, "task.json"),
                    seed=42, infer_predicates=True, feedback_mode="trace",
                )
        replay.assert_called_once_with(TRUE, TRUE, PROBLEM, "(finish)")
        self.assertEqual(result["status"], "goal_reached")
        self.assertIn("Execution traces from prior attempts", client.prompts[0])
        self.assertNotIn("Domain description:", client.prompts[0])
        self.assertIn("(:predicates)", client.prompts[0])

    def test_validation_arm_infers_predicates_and_never_replays_traces(self):
        client, env = Client(), Env()
        with tempfile.TemporaryDirectory() as directory:
            with patch("continual_learning.execute_plan_trace",
                       side_effect=AssertionError("unexpected trace replay")):
                result = run_task(
                    true_domain=TRUE, template=TEMPLATE, problem=PROBLEM, client=client,
                    env=env, search="greedy", turns=2, best_of_n=3,
                    time_limit_seconds=120, output_path=os.path.join(directory, "task.json"),
                    seed=42, infer_predicates=True, feedback_mode="validation",
                    description="Finish the task.",
                )
        self.assertEqual(result["status"], "goal_reached")
        self.assertEqual([c["sample"] for c in result["candidates"]], [1, 2, 3])
        self.assertEqual([c["iteration"] for c in result["candidates"]], [1, 1, 1])
        self.assertEqual(result["traces"], [])
        self.assertIn("Finish the task.", client.prompts[0])
        self.assertNotIn("Execution traces from prior attempts", client.prompts[0])
        self.assertIn("Infer and declare the predicates", client.system)

    def test_per_domain_means_do_not_conflate_conditions_or_failures(self):
        with tempfile.TemporaryDirectory() as directory:
            runs = []
            for seed, goal, score, feedback in [
                (42, True, 0.4, "trace"), (43, False, None, "trace"),
                (42, True, 0.8, "validation"),
            ]:
                run = Path(directory) / "domain" / feedback / f"seed_{seed}"
                run.mkdir(parents=True)
                candidates = [
                    {"id": "a", "iteration": 1, "score": 0.5, "status": "executed"},
                    {"id": "b", "iteration": 3, "score": 2.0 if goal else 0.7,
                     "status": "goal_reached" if goal else "executed"},
                ]
                (run / "task.json").write_text(json.dumps({
                    "candidates": candidates, "best_candidate_id": "b",
                }))
                (run / "continual_summary.json").write_text(json.dumps({
                    "status": "completed", "search": "greedy", "input_mode": "template",
                    "feedback_mode": feedback, "infer_predicates": True, "tasks": [{
                        "task_index": 0, "status": "goal_reached" if goal else "iteration_limit",
                        "goal_reached": goal, "elapsed_seconds": 5, "trace_file": "task.json",
                        "random_walk_evaluation": (
                            {"status": "completed", "rw_score": score,
                             "rw_t_to_gen_frac": score, "rw_gen_to_t_frac": score}
                            if score is not None else {"status": "failed"}
                        ),
                    }],
                }))
                runs.append(run)
            groups = {r["feedback_mode"]: r for r in aggregate_domains(collect_tasks(runs))}
            report = Path(directory) / "report"
            write_report(runs, report)
            output = json.loads((report / "continual_summary.json").read_text())
            self.assertEqual(len(output["conditions"]), 2)
            self.assertTrue((report / "continual_domain_means.csv").exists())
        trace = groups["trace"]
        self.assertEqual(trace["seeds"], 2)
        self.assertEqual(trace["goal_reached_mean"], 0.5)
        self.assertEqual(trace["rw_score_mean"], 0.4)
        self.assertEqual(trace["rw_score_n"], 1)
        self.assertEqual(trace["iteration_to_goal_mean"], 3)
        self.assertEqual(trace["iteration_to_goal_n"], 1)
        self.assertEqual(groups["validation"]["rw_score_mean"], 0.8)


if __name__ == "__main__":
    unittest.main()
