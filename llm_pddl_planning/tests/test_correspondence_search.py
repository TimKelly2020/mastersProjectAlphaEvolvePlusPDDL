import json
import os
import tempfile
import unittest
from unittest.mock import patch

from test_continual_execution import DOMAIN, PROBLEM
from test_continual_learning import Client, Env, PROBLEM as SMALL_PROBLEM, TEMPLATE, TRUE
from continual_learning import build_template, strip_pddl_comments
from domains import PDDLEnv
from correspondence_search import _failure_prefix, run_correspondence_task
from comparison_runner import jobs
from transition_learning import (
    _score_cached, _walk, candidate_goal_problem, collect_walks, problem_from_state,
    score_transitions, similarity,
)


class TransitionTests(unittest.TestCase):
    def test_scoring_reuses_identical_transitions_without_sharing_mutable_results(self):
        transition = {"action": "a", "pre_state": [], "post_state": []}
        comparison = {"action": "a", "applicable": True, "score": 1.0, "details": []}
        _score_cached.cache_clear()
        try:
            with patch("transition_learning._isolated", return_value=comparison) as isolated:
                first = score_transitions("domain", "problem", [transition, transition])
                first["transitions"][0]["details"].append("changed")
                second = score_transitions("domain", "problem", [transition])
            self.assertEqual(isolated.call_count, 1)
            self.assertEqual(second["transitions"][0]["details"], [])
        finally:
            _score_cached.cache_clear()

    def test_walk_prefers_less_sampled_available_actions(self):
        counts = {"a": 4}
        step = {"pre_state": [], "post_state": [], "applicable": True}
        with patch("transition_learning._initialize_model", return_value=(object(), set(), [])), \
             patch("transition_learning.PDDLEnv._get_applicable_actions", return_value={"a": 1, "b": 2}), \
             patch("transition_learning._trace_model_action", return_value=step), \
             patch("transition_learning.fast_downward.close_lib"):
            transitions = _walk("domain", PROBLEM, [], 1, 42, counts)
        self.assertEqual(transitions[0]["action"], "b")

    def test_noop_action_remains_applicable_during_transition_scoring(self):
        atom_a = {"predicate": "at", "arguments": ["a"], "negated": False}
        atom_b = {"predicate": "at", "arguments": ["b"], "negated": False}
        flag = {"predicate": "flag", "arguments": [], "negated": False}
        candidate = DOMAIN.replace("(at ?place - location))", "(at ?place - location) (flag))").replace(
            "(and (not (at ?from)) (at ?to))", "(and)")
        problem = PROBLEM.replace("(:init (at a))", "(:init (at a) (flag))")
        transitions = [
            {"action": "move a b", "pre_state": [atom_a, flag], "post_state": [atom_b, flag]},
            {"action": "move b a", "pre_state": [atom_a, flag], "post_state": [atom_b, flag]},
        ]
        result = score_transitions(candidate, problem, transitions)
        applicable, blocked = result["transitions"]
        self.assertTrue(applicable["applicable"])
        self.assertAlmostEqual(applicable["score"], 1 / 3)
        self.assertIn(atom_a, applicable["state_differences"]["expected_only"])
        self.assertIn(atom_b, applicable["state_differences"]["observed_only"])
        self.assertFalse(blocked["applicable"])

    def test_experiment_domain_with_action_costs(self):
        root = os.path.join(os.path.dirname(__file__), "..", "data", "ood_domains", "aviary_perches")
        with open(os.path.join(root, "domain.pddl"), encoding="utf-8") as file:
            domain = file.read()
        with open(os.path.join(root, "p01.pddl"), encoding="utf-8") as file:
            problem = strip_pddl_comments(file.read())
        transitions = collect_walks(domain, problem, [], 1, 1, 42)
        self.assertTrue(transitions)
        self.assertEqual(score_transitions(domain, problem, transitions)["score"], 1)

    def test_jaccard_and_numeric_initial_value(self):
        atom = {"predicate": "p", "arguments": ["a"], "negated": False}
        other = {"predicate": "p", "arguments": ["b"], "negated": False}
        self.assertEqual(similarity([], []), 1)
        self.assertEqual(similarity([atom, other], [atom]), 0.5)
        problem = "(define (problem p) (:init (= (total-cost) 0) (old)) (:goal (p a)))"
        result = problem_from_state(problem, [atom])
        self.assertIn("(= (total-cost) 0)", result)
        self.assertIn("(p a)", result)
        self.assertNotIn("(old)", result)

    def test_real_walk_scoring_and_prefix(self):
        transitions = collect_walks(DOMAIN, PROBLEM, ["move a b"], 1, 1, 42)
        self.assertEqual(transitions[0]["action"], "move b a")
        self.assertEqual(score_transitions(DOMAIN, PROBLEM, transitions)["score"], 1)
        candidate = DOMAIN.replace("(and (not (at ?from)) (at ?to))", "(at ?to)")
        self.assertLess(score_transitions(candidate, PROBLEM, transitions)["score"], 1)
        blocked = DOMAIN.replace(":precondition (at ?from)", ":precondition (and (at ?from) (at ?to))")
        self.assertEqual(score_transitions(blocked, PROBLEM, transitions)["score"], 0)

    def test_action_cost_numeric_init_is_preserved(self):
        domain = DOMAIN.replace(":strips :typing", ":strips :typing :action-costs").replace(
            "  (:action move", "  (:functions (total-cost) - number)\n  (:action move"
        ).replace("(at ?to)))", "(at ?to) (increase (total-cost) 1)))")
        problem = PROBLEM.replace("(:init (at a))", "(:init (= (total-cost) 0) (at a))").replace(
            "(:goal (at b))", "(:goal (at b)) (:metric minimize (total-cost))")
        transitions = collect_walks(domain, problem, [], 1, 1, 2)
        self.assertEqual(score_transitions(domain, problem, transitions)["score"], 1)
        self.assertEqual(score_transitions(DOMAIN, problem, transitions)["score"], 1)
        candidate_problem = candidate_goal_problem(DOMAIN, problem)
        self.assertNotIn("total-cost", candidate_problem)
        self.assertIn("(at a)", candidate_problem)

    def test_missing_predicate_is_counted_in_true_state(self):
        domain = DOMAIN.replace("(at ?place - location))", "(at ?place - location) (marker))")
        problem = PROBLEM.replace("(:init (at a))", "(:init (at a) (marker))")
        self.assertNotIn("(marker)", candidate_goal_problem(DOMAIN, problem))
        transitions = collect_walks(domain, problem, [], 1, 1, 3)
        comparison = score_transitions(DOMAIN, problem, transitions)
        self.assertLess(comparison["score"], 1)
        self.assertIn({"predicate": "marker", "arguments": [], "negated": False},
                      comparison["transitions"][0]["state_differences"]["observed_only"])

    def test_prefix_includes_applicable_divergent_action(self):
        attempt = {"trace": {"steps": [{"action": "a", "observed": {"applicable": True}},
                                        {"action": "b", "observed": {"applicable": True}}]}}
        self.assertEqual(_failure_prefix(attempt), (["a", "b"], "failure"))
        attempt["trace"]["steps"][-1]["observed"]["applicable"] = False
        self.assertEqual(_failure_prefix(attempt), (["a"], "failure"))
        self.assertEqual(_failure_prefix({"trace": None}), ([], "no_plan"))


class SearchTests(unittest.TestCase):
    def test_end_to_end_with_fast_downward_planner(self):
        root = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
        planner = os.path.join(root, "llm_pddl_planning", "src", "downward-release-22.06.1",
                               "fast-downward.py")
        problem = PROBLEM.replace("a b - location", "a b c - location").replace(
            "(:goal (at b))", "(:goal (at c))")
        candidate = DOMAIN.replace("(and (not (at ?from)) (at ?to))", "(at ?to)")
        with tempfile.TemporaryDirectory() as directory:
            result = run_correspondence_task(
                true_domain=DOMAIN, template=DOMAIN, problem=problem,
                client=Client([candidate]), env=PDDLEnv(planner, "", 10),
                search="greedy", turns=1, best_of_n=1, time_limit_seconds=120,
                output_path=os.path.join(directory, "task.json"), seed=42,
                walk_strategy="failure_prefix", walk_count=1, walk_length=1,
                heldout_walk_count=1)
        self.assertEqual(len(result["traces"][0]["steps"]), 1)
        self.assertEqual(len(result["evidence_rounds"][0]["prefix"]), 1)
        self.assertLess(result["candidates"][0]["score"], 1)
        self.assertFalse(result["goal_reached"])

    def test_end_to_end_with_real_models(self):
        class Plan:
            def search_plan(self, domain, problem):
                return "(move a b)\n(move b c)", True, "Solution found."

        problem = PROBLEM.replace("a b - location", "a b c - location").replace(
            "(:goal (at b))", "(:goal (at c))")
        candidate = DOMAIN.replace("(and (not (at ?from)) (at ?to))", "(at ?to)")
        with tempfile.TemporaryDirectory() as directory:
            result = run_correspondence_task(
                true_domain=DOMAIN, template=DOMAIN, problem=problem,
                client=Client([candidate]), env=Plan(), search="greedy", turns=1,
                best_of_n=1, time_limit_seconds=120, output_path=os.path.join(directory, "task.json"),
                seed=42, walk_strategy="failure_prefix", walk_count=1,
                walk_length=1, heldout_walk_count=1)
        self.assertEqual(len(result["traces"][0]["steps"]), 1)
        self.assertEqual(result["evidence_rounds"][0]["prefix"], ["move a b"])
        self.assertLess(result["candidates"][0]["score"], 1)
        self.assertFalse(result["goal_reached"])
        self.assertIn("score", result["heldout_correspondence"])

    def test_launcher_wires_mode_and_keeps_run_tags_separate(self):
        config = {"SEEDS": "42", "CONTINUAL_SCORE": "correspondence",
                  "CONTINUAL_WALK_STRATEGY": "failure_prefix"}
        job = jobs(config, "study")[0]
        self.assertIn("study-template-trace-correspondence-failure_prefix", str(job[4]))
        self.assertIn("--cfg.continual_score=correspondence", job[5]["EXTRA_MAIN_ARGS"])
        self.assertIn("--cfg.continual_walk_strategy=failure_prefix", job[5]["EXTRA_MAIN_ARGS"])

    def test_no_plan_falls_back_to_initial_state(self):
        class NoPlan:
            def search_plan(self, domain, problem):
                return None, True, "No plan"

        atom = {"predicate": "ready", "arguments": [], "negated": False}
        transition = {"action": "finish", "pre_state": [atom], "post_state": [atom]}
        with tempfile.TemporaryDirectory() as directory, \
             patch("correspondence_search.collect_walks", return_value=[transition]) as collect, \
             patch("correspondence_search.score_transitions", return_value={
                 "score": 0.5, "applicability": 1.0, "transitions": []}):
            result = run_correspondence_task(
                true_domain=TRUE, template=build_template(TRUE, TEMPLATE), problem=SMALL_PROBLEM,
                client=Client([TRUE]), env=NoPlan(), search="greedy", turns=1, best_of_n=1,
                time_limit_seconds=120, output_path=os.path.join(directory, "task.json"), seed=42,
                walk_strategy="failure_prefix")
        self.assertEqual(collect.call_args_list[0].args[2], [])
        self.assertEqual(result["evidence_rounds"][0]["start_reason"], "no_plan")
        self.assertEqual(result["traces"][0]["error"], "No plan")

    def test_goal_before_evidence_and_interrupted_final_assessment(self):
        atom = {"predicate": "ready", "arguments": [], "negated": False}
        transition = {"action": "finish", "pre_state": [atom], "post_state": [atom]}
        trace = {"steps": [], "goal_reached": True}
        with tempfile.TemporaryDirectory() as directory:
            path = os.path.join(directory, "task.json")
            args = dict(true_domain=TRUE, template=build_template(TRUE, TEMPLATE),
                        problem=SMALL_PROBLEM, env=Env(), search="greedy", turns=1,
                        best_of_n=1, time_limit_seconds=120, seed=42, output_path=path)
            with patch("correspondence_search.execute_plan_trace", return_value=trace), \
                 patch("correspondence_search.collect_walks", side_effect=RuntimeError("interrupted")):
                with self.assertRaisesRegex(RuntimeError, "interrupted"):
                    run_correspondence_task(client=Client([TRUE]), **args)
            with open(path, encoding="utf-8") as file:
                checkpoint = json.load(file)
            self.assertEqual(checkpoint["status"], "finalizing")
            self.assertIsNone(checkpoint["candidates"][0]["score"])
            with patch("correspondence_search.collect_walks", return_value=[transition]), \
                 patch("correspondence_search.score_transitions", return_value={
                     "score": 0.75, "applicability": 1.0, "transitions": []}):
                result = run_correspondence_task(client=Client([]), resume=True, **args)
            self.assertEqual(result["status"], "goal_reached")
            self.assertEqual(result["heldout_correspondence"]["score"], 0.75)
            self.assertEqual(result["evidence"], [])

    def test_search_rescores_and_resumes_both_methods(self):
        fact = {"predicate": "ready", "arguments": [], "negated": False}
        transition = {"action": "finish", "pre_state": [fact], "post_state": [fact]}
        step = {"index": 0, "action": "finish",
                "observed": {"applicable": True, "missing_action": False, **transition},
                "expected": {"applicable": True, "missing_action": False},
                "observed_applicable": True, "state_differences": {"pre_state": {}, "post_state": {}}}
        trace = {"steps": [step], "goal_reached": False}
        for search in ("greedy", "evolve"):
            with self.subTest(search=search), tempfile.TemporaryDirectory() as directory:
                args = dict(true_domain=TRUE, template=build_template(TRUE, TEMPLATE),
                            problem=SMALL_PROBLEM, env=Env(), search=search, turns=2,
                            best_of_n=1, time_limit_seconds=120, seed=42,
                            output_path=os.path.join(directory, "task.json"), walk_strategy="failure_prefix")
                client = Client([TRUE])
                with patch("correspondence_search.execute_plan_trace", return_value=trace), \
                     patch("correspondence_search.collect_walks", side_effect=lambda *args: [transition]), \
                     patch("correspondence_search.score_transitions", return_value={
                         "score": 0.5, "applicability": 1.0, "transitions": []}):
                    with self.assertRaises(StopIteration):
                        run_correspondence_task(client=client, **args)
                    result = run_correspondence_task(client=Client([TRUE]), resume=True, **args)
                self.assertEqual(result["status"], "iteration_limit")
                self.assertEqual(len(result["candidates"]), 2)
                self.assertEqual(result["evidence_rounds"][0]["prefix"], ["finish"])
                self.assertEqual(result["heldout_correspondence"]["score"], 0.5)
                with open(args["output_path"], encoding="utf-8") as file:
                    self.assertEqual(json.load(file)["status"], "iteration_limit")

    def test_perfect_score_failure_extends_and_rescores_population(self):
        fact = {"predicate": "ready", "arguments": [], "negated": False}
        transition = {"action": "finish", "pre_state": [fact], "post_state": [fact]}
        step = {"index": 0, "action": "finish",
                "observed": {"applicable": True, "missing_action": False,
                             "pre_state": [fact], "post_state": [fact]},
                "expected": {"applicable": True, "missing_action": False,
                             "pre_state": [fact], "post_state": []},
                "observed_applicable": True,
                "state_differences": {"pre_state": {}, "post_state": {}}}
        trace = {"steps": [step], "goal_reached": False}
        scoring_lengths = []

        def score(domain, problem, evidence):
            scoring_lengths.append(len(evidence))
            return {"score": 1.0, "applicability": 1.0, "transitions": []}

        with tempfile.TemporaryDirectory() as directory, \
             patch("correspondence_search.execute_plan_trace", return_value=trace), \
             patch("correspondence_search.collect_walks", side_effect=lambda *args: [transition]), \
             patch("correspondence_search.score_transitions", side_effect=score):
            result = run_correspondence_task(
                true_domain=TRUE, template=build_template(TRUE, TEMPLATE), problem=SMALL_PROBLEM,
                client=Client([TRUE]), env=Env(), search="evolve", turns=1, best_of_n=1,
                time_limit_seconds=120, output_path=os.path.join(directory, "task.json"), seed=42)
        self.assertEqual(len(result["evidence_rounds"]), 2)
        self.assertEqual(result["candidates"][0]["evidence_revision"], 2)
        self.assertIn(4, scoring_lengths)


if __name__ == "__main__":
    unittest.main()
