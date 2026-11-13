import unittest
import tempfile
from unittest.mock import patch

from comparison_runner import ROOT
from continual_execution import execute_plan_trace
from continual_learning import _signature, build_template, strip_pddl_comments
from correspondence_search import run_correspondence_task
from domains import Domain, PDDLEnv
from pddl.parser.domain import DomainParser
from pilot_comparison import DOMAINS, SEQUENTIAL_DOMAINS, build_plan
from pddl_utils import PDDLObj
from transition_learning import collect_walks, score_transitions
from test_continual_learning import Client, TRUE, TEMPLATE, PROBLEM


class PilotComparisonTests(unittest.TestCase):
    def test_sequential_matrix_uses_synthetic_domains_and_paired_arms(self):
        config = {"SEEDS": "42", "MODEL_NAME": "test-model", "SEQUENTIAL_GOALS": "True",
                  "CONTINUAL_INFER_PREDICATES": "False", "CONTINUAL_INCLUDE_DESCRIPTION": "True"}
        plan, replay, baseline = build_plan(config, "synthetic", SEQUENTIAL_DOMAINS)
        self.assertEqual(len(plan), 48)
        self.assertEqual(len({job[1] for job in plan}), 12)
        for trace, control in zip(replay, baseline):
            self.assertEqual(trace[:4], control[:4])
            self.assertIn("--cfg.continual_sequential_goals=True", trace[5]["EXTRA_MAIN_ARGS"])
            self.assertIn("--cfg.continual_infer_predicates=False", trace[5]["EXTRA_MAIN_ARGS"])
            self.assertIn("--cfg.continual_include_description=True", trace[5]["EXTRA_MAIN_ARGS"])
            self.assertIn("--cfg.continual_include_description=True", control[5]["EXTRA_MAIN_ARGS"])
            self.assertIn("--cfg.continual_feedback=validation", control[5]["EXTRA_MAIN_ARGS"])
            self.assertIn("-sequential-givenpred-described", trace[5]["RUN_TAG"])

    def test_matrix_has_paired_arms(self):
        config = {"SEEDS": "42,43", "MODEL_NAME": "test-model",
                  "CONTINUAL_WALK_STRATEGY": "failure_prefix"}
        plan, replay, baseline = build_plan(config, "pilot")
        self.assertEqual(len(plan), 40)
        self.assertEqual(len(replay), len(baseline))
        for trace, control in zip(replay, baseline):
            self.assertEqual(trace[:4], control[:4])
            self.assertIn("--cfg.continual_score=correspondence", trace[5]["EXTRA_MAIN_ARGS"])
            self.assertIn("--cfg.continual_feedback=validation", control[5]["EXTRA_MAIN_ARGS"])
            self.assertIn("--cfg.continual_score=paired_validation", control[5]["EXTRA_MAIN_ARGS"])

    def test_paired_validation_uses_same_search_without_training_traces(self):
        class FakeEnv:
            def search_plan(self, domain, problem):
                return "(finish)", True, "Solution found."

            def validate_plan(self, domain, problem, plan):
                return False, "not valid"

        fact = {"predicate": "ready", "arguments": [], "negated": False}
        transition = {"action": "finish", "pre_state": [fact], "post_state": [fact]}
        for search in ("greedy", "evolve"):
            client = Client([TRUE, TRUE])
            with self.subTest(search=search), tempfile.TemporaryDirectory() as directory, \
                 patch("correspondence_search.execute_plan_trace",
                       side_effect=AssertionError("validation must not replay plans")), \
                 patch("correspondence_search.collect_walks", return_value=[transition]) as walks, \
                 patch("correspondence_search.score_transitions", return_value={
                     "score": 0.5, "applicability": 1.0, "transitions": []}):
                result = run_correspondence_task(
                    true_domain=TRUE, template=build_template(TRUE, TEMPLATE), problem=PROBLEM,
                    env=FakeEnv(), client=client, search=search, turns=1, best_of_n=2,
                    time_limit_seconds=120, output_path=f"{directory}/task.json", seed=42,
                    feedback_mode="validation")
            self.assertEqual(len(result["candidates"]), 2)
            self.assertEqual(result["evidence"], [])
            self.assertEqual(result["traces"], [])
            self.assertEqual(walks.call_count, 1)
            self.assertTrue(all("True transitions" not in prompt for prompt in client.prompts))

    def test_selected_domains_plan_and_replay(self):
        env = PDDLEnv(
            str(ROOT / "llm_pddl_planning/src/downward-release-22.06.1/fast-downward.py"),
            str(ROOT / "llm_pddl_planning/val-src/build/linux64/Release/bin/Validate"), 30,
        )
        for data_dir, name in DOMAINS:
            with self.subTest(domain=name):
                domain = Domain(str(ROOT / "llm_pddl_planning/data" / data_dir), name)
                truth = domain.get_domain_pddl()
                template = domain.get_domain_template_pddl()
                truth_signature = _signature(DomainParser()(truth))
                template_signature = _signature(PDDLObj(template, template).domain_pddl)
                self.assertEqual(truth_signature[:1] + truth_signature[2:],
                                 template_signature[:1] + template_signature[2:])
                self.assertTrue(domain.get_domain_nl().strip())
                with open(domain.get_task_file(0), encoding="utf-8") as file:
                    problem = strip_pddl_comments(file.read())
                plan, valid, message = env.search_plan(truth, problem)
                self.assertTrue(valid, message)
                self.assertIsNotNone(plan, message)
                self.assertTrue(env.validate_plan(truth, problem, plan)[0])
                self.assertTrue(execute_plan_trace(
                    truth, truth, problem, plan, stop_on_deviation=True)["goal_reached"])
                transitions = collect_walks(truth, problem, [], 1, 1, 42)
                self.assertTrue(transitions)
                self.assertEqual(score_transitions(truth, problem, transitions)["score"], 1.0)


if __name__ == "__main__":
    unittest.main()
