import json
import copy
import logging
import os
import tempfile
import unittest
from unittest.mock import patch

from domains import PDDLEnv
from continual_execution import _parse_plan
import main as experiment_main
from sequential_search import _unseen_heldout, replace_goal, run_sequential_task
from test_continual_execution import DOMAIN, PROBLEM
from test_continual_learning import Client, TRUE, TEMPLATE, PROBLEM as TINY_PROBLEM


def disjoint_walks(transition):
    calls = 0

    def collect(*_args):
        nonlocal calls
        calls += 1
        return [dict(transition, action="heldout-only") if calls == 1 else transition]

    return collect


class SequentialSearchTests(unittest.TestCase):
    def test_heldout_excludes_training_and_observed_trace_transitions(self):
        atom_a = {"predicate": "at", "arguments": ["a"], "negated": False}
        atom_b = {"predicate": "at", "arguments": ["b"], "negated": False}
        train = {"action": "move a b", "pre_state": [atom_a], "post_state": [atom_b]}
        traced = {"action": "move b a", "pre_state": [atom_b], "post_state": [atom_a]}
        unseen = {"action": "other", "pre_state": [atom_a], "post_state": [atom_a]}
        heldout = [{"problem": PROBLEM, "transitions": [train, traced, unseen]}]
        traces = [{"steps": [{"action": traced["action"], "observed": {
            "applicable": True, "pre_state": traced["pre_state"], "post_state": traced["post_state"],
        }}]}]
        self.assertEqual(_unseen_heldout(heldout, [train], traces), [(PROBLEM, [unseen])])

    def test_final_heldout_score_excludes_training_overlap(self):
        atom = {"predicate": "at", "arguments": ["a"], "negated": False}
        train = {"action": "move a b", "pre_state": [atom], "post_state": [atom]}
        unseen = dict(train, action="heldout-only")
        scoring = {"score": 0.5, "applicability": 1.0,
                   "transitions": [{"action": "heldout-only", "score": 0.5, "applicable": True}]}
        failure = {"plan": None, "valid": True, "message": "no plan", "trace": None}
        with tempfile.TemporaryDirectory() as directory, \
             patch("sequential_search.collect_walks", side_effect=[[train, unseen], [train]]), \
             patch("sequential_search.score_transitions", return_value=scoring) as score, \
             patch("sequential_search._goal_attempt", return_value=failure):
            client = Client([DOMAIN])
            result = run_sequential_task(
                true_domain=DOMAIN, template=DOMAIN, problem=PROBLEM, goals=["(at b)"],
                client=client, env=object(), search="greedy", turns=1, best_of_n=1,
                time_limit_seconds=120, output_path=os.path.join(directory, "task.json"), seed=42,
                infer_predicates=False)
        self.assertEqual(result["heldout_correspondence"]["excluded_observed_count"], 1)
        self.assertEqual(score.call_args_list[-1].args[2], [unseen])
        self.assertNotIn("heldout-only", client.prompts[0])

    def test_description_and_template_are_supplied_to_both_arms(self):
        transition = {"action": "move a b", "pre_state": [], "post_state": []}
        scoring = {"score": 0.0, "applicability": 0.0,
                   "transitions": [{"action": "move a b", "score": 0.0, "applicable": False}]}

        class NoPlan:
            def search_plan(self, domain, problem):
                return None, True, "no plan"

        for feedback in ("trace", "validation"):
            with self.subTest(feedback=feedback), tempfile.TemporaryDirectory() as directory, \
                 patch("sequential_search.collect_walks", side_effect=disjoint_walks(transition)), \
                 patch("sequential_search.score_transitions", return_value=scoring):
                client = Client([DOMAIN])
                run_sequential_task(
                    true_domain=DOMAIN, template=DOMAIN, problem=PROBLEM, goals=["(at b)"],
                    client=client, env=NoPlan(), search="greedy", turns=1, best_of_n=1,
                    time_limit_seconds=120, output_path=os.path.join(directory, "task.json"),
                    seed=42, infer_predicates=False, feedback_mode=feedback,
                    description="A location-changing protocol.")
                self.assertIn("A location-changing protocol.", client.prompts[0])
                self.assertIn("(:predicates (at ?place - location))", client.prompts[0])

    def test_trace_replans_only_after_full_evidence_correspondence(self):
        atom = {"predicate": "at", "arguments": ["a"], "negated": False}
        transition = {"action": "move a b", "pre_state": [atom], "post_state": [atom]}
        improved = DOMAIN.replace(":precondition (at ?from)", ":precondition (and (at ?from))")

        def score(domain, _problem, _transitions):
            value = 1.0 if ":precondition (and (at ?from))" in domain else 0.5
            return {"score": value, "applicability": 1.0,
                    "transitions": [{"action": "move a b", "score": value, "applicable": True}]}

        failure = {"plan": None, "valid": True, "message": "no plan", "trace": None}
        with tempfile.TemporaryDirectory() as directory, \
             patch("sequential_search._goal_attempt", return_value=failure) as attempt, \
             patch("sequential_search.collect_walks", side_effect=disjoint_walks(transition)), \
             patch("sequential_search.score_transitions", side_effect=score):
            result = run_sequential_task(
                true_domain=DOMAIN, template=DOMAIN, problem=PROBLEM, goals=["(at b)"],
                client=Client([DOMAIN, DOMAIN, improved]), env=object(), search="greedy", turns=3, best_of_n=1,
                time_limit_seconds=120, output_path=os.path.join(directory, "task.json"), seed=42,
                infer_predicates=False)
        self.assertEqual(attempt.call_count, 2)
        self.assertEqual(len(result["candidates"]), 3)
        self.assertEqual(result["candidates"][1]["score"], 0.5)
        self.assertEqual(len(result["evidence_rounds"]), 2)

    def test_planner_rejection_is_recorded_without_scoring_invalid_domain(self):
        atom = {"predicate": "at", "arguments": ["a"], "negated": False}
        transition = {"action": "move a b", "pre_state": [atom], "post_state": [atom]}
        rejection = {"plan": None, "valid": False, "message": "planner rejected",
                     "trace": None}
        with tempfile.TemporaryDirectory() as directory, \
             patch("sequential_search._goal_attempt", return_value=rejection), \
             patch("sequential_search.collect_walks", return_value=[transition]), \
             patch("sequential_search.score_transitions",
                   side_effect=AssertionError("invalid candidate must not be scored")):
            result = run_sequential_task(
                true_domain=DOMAIN, template=DOMAIN, problem=PROBLEM, goals=["(at b)"],
                client=Client([DOMAIN]), env=object(), search="greedy", turns=1, best_of_n=1,
                time_limit_seconds=120, output_path=os.path.join(directory, "task.json"), seed=42,
                infer_predicates=False)
        self.assertEqual(result["candidates"][0]["status"], "invalid_domain")
        self.assertEqual(result["candidates"][0]["error"], "planner rejected")
        self.assertEqual(result["evidence_rounds"][0]["reason"], "planner_rejected")
        self.assertIsNone(result["best_candidate_id"])

    def test_trace_walk_uses_failure_prefix_from_current_goal_state(self):
        atom_a = {"predicate": "at", "arguments": ["a"], "negated": False}
        atom_b = {"predicate": "at", "arguments": ["b"], "negated": False}
        success = {"plan": "(move a b)", "valid": True, "message": "ok",
                   "trace": {"goal_reached": True, "steps": [{
                       "action": "move a b",
                       "observed": {"applicable": True, "pre_state": [atom_a], "post_state": [atom_b]},
                   }]}}
        failure = {"plan": "(move b a)", "valid": True, "message": "ok",
                   "trace": {"goal_reached": False, "steps": [{
                       "action": "move b a",
                       "observed": {"applicable": True, "pre_state": [atom_b], "post_state": [atom_a]},
                   }]}}
        transition = {"action": "move b a", "pre_state": [atom_b], "post_state": [atom_a]}
        scoring = {"score": 0.6, "applicability": 1.0,
                   "transitions": [{"action": "move b a", "score": 0.6, "applicable": True}]}
        with tempfile.TemporaryDirectory() as directory, \
             patch("sequential_search._goal_attempt", side_effect=[success, failure]), \
             patch("sequential_search.collect_walks", side_effect=disjoint_walks(transition)) as walks, \
             patch("sequential_search.score_transitions", return_value=scoring):
            result = run_sequential_task(
                true_domain=DOMAIN, template=DOMAIN, problem=PROBLEM, goals=["(at b)", "(at a)"],
                client=Client([DOMAIN]), env=object(), search="greedy", turns=1, best_of_n=1,
                time_limit_seconds=120, output_path=os.path.join(directory, "task.json"), seed=42,
                infer_predicates=False)
        training_call = walks.call_args_list[-1].args
        self.assertIn("(at b)", training_call[1].split("(:goal")[0])
        self.assertEqual(training_call[2], ["move b a"])
        self.assertEqual(result["evidence_rounds"][0]["goal_index"], 1)
        self.assertEqual(len(result["goals_completed"]), 1)

    def test_validation_rescores_on_goal_change_and_resumes_after_success(self):
        atom_b = {"predicate": "at", "arguments": ["b"], "negated": False}
        atom_a = {"predicate": "at", "arguments": ["a"], "negated": False}
        second = DOMAIN.replace(":precondition (at ?from)", ":precondition (and (at ?from))")

        class FakeEnv:
            def search_plan(self, domain, problem):
                is_second = ":precondition (and (at ?from))" in domain
                first_goal = "(:goal (at b))" in problem
                if is_second == first_goal:
                    return "(move a b)" if first_goal else "(move b a)", True, "ok"
                return None, True, "no plan"

        def replay(_domain, problem, _actions, _model):
            fact = atom_b if "(:goal (at b))" in problem else atom_a
            return [{"post_state": [fact]}], True

        comparison = {"action": "move a b", "score": 0.75, "applicable": True}
        with tempfile.TemporaryDirectory() as directory:
            path = os.path.join(directory, "task.json")
            args = dict(true_domain=DOMAIN, template=DOMAIN, problem=PROBLEM,
                        goals=["(at b)", "(at a)"], env=FakeEnv(), search="greedy",
                        turns=3, best_of_n=1, time_limit_seconds=120, output_path=path,
                        seed=42, feedback_mode="validation", infer_predicates=False)
            with patch("sequential_search.collect_walks", return_value=[{
                    "action": "move a b", "pre_state": [], "post_state": []}]), \
                 patch("sequential_search.score_transitions", return_value={"transitions": [comparison]}), \
                 patch("sequential_search._run_isolated_replay", side_effect=replay):
                with self.assertRaises(StopIteration):
                    run_sequential_task(client=Client([DOMAIN, second]), **args)
                with open(path, encoding="utf-8") as file:
                    checkpoint = json.load(file)
                self.assertEqual(len(checkpoint["goals_completed"]), 1)
                self.assertEqual(checkpoint["candidates"][0]["score"], 1.0)
                self.assertEqual(checkpoint["best_candidate_id"], checkpoint["candidates"][0]["id"])
                self.assertIn("(at b)", checkpoint["current_problem"].split("(:goal")[0])
                result = run_sequential_task(client=Client([DOMAIN]), resume=True, **args)
            self.assertTrue(result["goal_reached"])
            self.assertEqual([goal["goal_index"] for goal in result["goals_completed"]], [0, 1])
            self.assertEqual(len(result["candidates"]), 3)
            self.assertEqual(result["evidence"], [])

    def test_interruption_resumes_evidence_and_does_not_leak_heldout(self):
        atom = {"predicate": "at", "arguments": ["a"], "negated": False}
        transition = {"action": "move a b", "pre_state": [atom], "post_state": [atom]}
        scoring = {"score": 0.5, "applicability": 1.0,
                   "transitions": [{"action": "move a b", "score": 0.5, "applicable": True}]}
        attempt = {"plan": None, "valid": True, "message": "no plan", "trace": None}
        with tempfile.TemporaryDirectory() as directory:
            path = os.path.join(directory, "task.json")
            args = dict(true_domain=DOMAIN, template=DOMAIN, problem=PROBLEM, goals=["(at b)"],
                        env=object(), search="greedy", turns=2, best_of_n=1,
                        time_limit_seconds=120, output_path=path, seed=42, infer_predicates=False)
            with patch("sequential_search.collect_walks", side_effect=disjoint_walks(transition)), \
                 patch("sequential_search.score_transitions", return_value=scoring), \
                 patch("sequential_search._goal_attempt", return_value=attempt):
                with self.assertRaises(StopIteration):
                    run_sequential_task(client=Client([DOMAIN]), **args)
                with open(path, encoding="utf-8") as file:
                    before = json.load(file)
                client = Client([DOMAIN])
                result = run_sequential_task(client=client, resume=True, **args)
            self.assertEqual(len(result["candidates"]), 2)
            self.assertEqual(result["candidates"][0]["id"], before["candidates"][0]["id"])
            self.assertEqual(result["goal_index"], 0)
            self.assertGreaterEqual(len(result["evidence"]), 1)
            self.assertNotIn("heldout_sets", client.prompts[0])
            self.assertTrue(result["elapsed_time_incomplete"])
            with self.assertRaisesRegex(ValueError, "configuration mismatch"):
                run_sequential_task(client=Client([]), resume=True, **dict(args, seed=43))

    def test_empty_predicates_candidate_is_evaluated_and_errors_are_fed_back(self):
        broken = DOMAIN.replace("(:predicates (at ?place - location))", "(:predicates)")

        class RejectingEnv:
            def search_plan(self, domain, problem):
                if "(at ?place - location)" in domain:
                    return None, True, "no plan found"
                return None, False, "goal references undeclared predicate"

        transition = {"action": "move a b", "pre_state": [], "post_state": []}
        comparison = {"action": "move a b", "score": 0.0, "applicable": False}
        with tempfile.TemporaryDirectory() as directory, \
             patch("sequential_search.collect_walks", side_effect=disjoint_walks(transition)), \
             patch("sequential_search.score_transitions",
                   return_value={"transitions": [comparison], "score": 0.0,
                                 "applicability": 0.0}):
            client = Client([broken, "not pddl at all", DOMAIN])
            result = run_sequential_task(
                true_domain=DOMAIN, template=broken, problem=PROBLEM, goals=["(at b)"],
                client=client, env=RejectingEnv(), search="greedy", turns=3, best_of_n=1,
                time_limit_seconds=120, output_path=os.path.join(directory, "task.json"),
                seed=42, infer_predicates=True)
        self.assertEqual(result["candidates"][0]["status"], "invalid_domain")
        self.assertIn("undeclared predicate", result["candidates"][0]["error"])
        self.assertEqual(result["candidates"][1]["status"], "invalid_domain")
        self.assertIn("rejected with these errors", client.prompts[1])
        self.assertIn("undeclared predicate", client.prompts[1])
        self.assertEqual(result["candidates"][2]["status"], "evaluated")

    def test_goal_replacement_is_balanced(self):
        problem = replace_goal(PROBLEM, "(and (at a) (at b))")
        problem = replace_goal(problem, "(at b)")
        self.assertIn("(:goal (at b))", problem)
        self.assertNotIn("(and (at a) (at b))", problem)
        with self.assertRaises(ValueError):
            replace_goal("(define (problem x))", "(at a)")

    def test_real_state_carry_goal_scores_and_fixed_budget(self):
        root = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
        env = PDDLEnv(os.path.join(root, "llm_pddl_planning/src/downward-release-22.06.1/fast-downward.py"),
                      "", 20)
        atom = {"predicate": "at", "arguments": ["a"], "negated": False}
        transition = {"action": "move a b", "pre_state": [atom], "post_state": [atom]}
        scoring = {"score": 0.75, "applicability": 1.0,
                   "transitions": [{"action": "move a b", "score": 0.75, "applicable": True}]}
        for feedback in ("trace", "validation"):
            for search in ("greedy", "evolve"):
                with self.subTest(feedback=feedback, search=search), \
                     tempfile.TemporaryDirectory() as directory, \
                     patch("sequential_search.collect_walks", return_value=[transition]), \
                     patch("sequential_search.score_transitions", return_value=scoring):
                    result = run_sequential_task(
                        true_domain=DOMAIN, template=DOMAIN, problem=PROBLEM, goals=["(at b)", "(at a)"],
                        client=Client([DOMAIN, DOMAIN]), env=env, search=search, turns=1, best_of_n=2,
                        time_limit_seconds=120, output_path=os.path.join(directory, "task.json"), seed=42,
                        feedback_mode=feedback, infer_predicates=False)
                    self.assertEqual(len(result["candidates"]), 2)
                    self.assertTrue(result["goal_reached"])
                    self.assertEqual(len(result["goals_completed"]), 2)
                    self.assertEqual([x["correspondence"] for x in result["goals_completed"]], [0.75, 0.75])
                    self.assertIn("(at b)", result["last_goal_problem"].split("(:goal")[0])
                    self.assertIn("(at a)", result["current_problem"].split("(:goal")[0])
                    self.assertEqual(result["status"], "iteration_limit")
                    self.assertEqual(result["heldout_correspondence"]["score"], 0.75)
                    self.assertEqual(result["population_metrics"]["unique_texts"], 1)
                    self.assertEqual(result["population_metrics"]["candidate_count"], 2)
                    with open(os.path.join(directory, "task.json"), encoding="utf-8") as file:
                        self.assertEqual(json.load(file)["goal_index"], 2)

    def test_main_sequential_with_zero_step_goal_and_two_heldout_problems(self):
        root = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
        planner = os.path.join(root, "llm_pddl_planning/src/downward-release-22.06.1/fast-downward.py")
        transition = {"action": "finish", "pre_state": [], "post_state": []}
        comparison = {"action": "finish", "score": 0.75, "applicable": True}
        with tempfile.TemporaryDirectory() as directory:
            domain_dir = os.path.join(directory, "data", "ood_domains", "tiny")
            os.makedirs(domain_dir)
            for name, content in (
                ("domain.pddl", TRUE), ("domain_template.pddl", TEMPLATE),
                ("p01.pddl", TINY_PROBLEM), ("goals.json", json.dumps(["(done)", "(done)"])),
                ("heldout_problems.json", json.dumps(["h1.pddl", "h2.pddl"])),
                ("h1.pddl", TINY_PROBLEM), ("h2.pddl", TINY_PROBLEM),
            ):
                with open(os.path.join(domain_dir, name), "w", encoding="utf-8") as file:
                    file.write(content)
            cfg = copy.deepcopy(experiment_main._CONFIG.default)
            cfg.data_path = os.path.join(directory, "data")
            cfg.exp_path = os.path.join(directory, "results")
            cfg.log_prefix = "sequential"
            cfg.experiment_mode = "continual"
            cfg.target_domain_name = "tiny"
            cfg.max_tasks = 1
            cfg.continual_feedback = "validation"
            cfg.continual_score = "paired_validation"
            cfg.continual_sequential_goals = True
            cfg.search_args.time_limit_seconds = 120
            cfg.planning_strategy_args.turns = 1
            cfg.planning_strategy_args.best_of_n = 1
            cfg.env_args.fd_py_path = planner
            cfg.env_args.fd_search_time_limit = 20
            handlers = logging.getLogger().handlers[:]
            try:
                with patch.object(experiment_main, "GPTClient", return_value=Client([TRUE])), \
                     patch("sequential_search.collect_walks", return_value=[transition]) as walks, \
                     patch("sequential_search.score_transitions", return_value={"transitions": [comparison]}), \
                     patch("continual_learning.evaluate_final_random_walks",
                           return_value={"status": "skipped"}):
                    experiment_main.run(cfg)
            finally:
                logger = logging.getLogger()
                for handler in logger.handlers[:]:
                    logger.removeHandler(handler)
                    handler.close()
                logger.handlers.extend(handlers)
            path = os.path.join(directory, "results", "sequential", "seed_42")
            with open(os.path.join(path, "continual_task_0.json"), encoding="utf-8") as file:
                result = json.load(file)
            with open(os.path.join(path, "continual_summary.json"), encoding="utf-8") as file:
                summary = json.load(file)
            self.assertTrue(summary["sequential_goals"])
            self.assertEqual(len(result["goals_completed"]), 2)
            self.assertEqual(_parse_plan(result["goals_completed"][1]["plan"]), [])
            self.assertEqual(result["heldout_correspondence"]["problem_count"], 2)
            self.assertEqual(result["heldout_correspondence"]["transition_count"], 2)
            self.assertEqual(result["heldout_correspondence"]["per_action"]["finish"]["count"], 2)
            self.assertEqual(walks.call_count, 2)


if __name__ == "__main__":
    unittest.main()
