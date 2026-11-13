import json
import os
import sys
import unittest
from unittest.mock import MagicMock, patch


HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "..", "src")
if SRC not in sys.path:
    sys.path.insert(0, SRC)

try:
    import fast_downward  # noqa: F401
    FAST_DOWNWARD_AVAILABLE = True
except Exception:
    FAST_DOWNWARD_AVAILABLE = False

from continual_execution import (
    _fact_differences, _replay_model, add_state_differences, execute_plan_trace,
)


DOMAIN = """(define (domain trace-test)
  (:requirements :strips :typing)
  (:types location)
  (:predicates (at ?place - location))
  (:action move
    :parameters (?from - location ?to - location)
    :precondition (at ?from)
    :effect (and (not (at ?from)) (at ?to)))
)"""

PROBLEM = """(define (problem trace-problem)
  (:domain trace-test)
  (:objects a b - location)
  (:init (at a))
  (:goal (at b))
)"""


class TestFactDifferences(unittest.TestCase):
    def test_exact_facts_order_and_negation(self):
        a = {"predicate": "p", "arguments": ["a"], "negated": False}
        not_a = {"predicate": "p", "arguments": ["a"], "negated": True}
        b = {"predicate": "p", "arguments": ["b"], "negated": False}
        self.assertEqual(_fact_differences([b, a, a], [b, not_a]), {
            "expected_only": [a], "observed_only": [not_a],
        })

    def test_legacy_trace_is_enriched_without_altering_error_records(self):
        a = {"predicate": "p", "arguments": ["a"], "negated": False}
        trace = {"steps": [{
            "expected": {"pre_state": [], "post_state": [a]},
            "observed": {"pre_state": [], "post_state": []},
        }]}
        add_state_differences(trace)
        self.assertEqual(trace["steps"][0]["state_differences"]["post_state"], {
            "expected_only": [a], "observed_only": [],
        })
        error = {"error": "invalid"}
        add_state_differences(error)
        self.assertEqual(error, {"error": "invalid"})

    def test_true_execution_stops_at_first_different_post_state(self):
        atom = {"predicate": "p", "arguments": [], "negated": False}
        observed = {"applicable": True, "post_state": [atom]}
        expected = [{"applicable": True, "post_state": []}] * 2
        with patch("continual_execution._initialize_model") as initialize, \
             patch("continual_execution._trace_model_action", return_value=observed) as apply, \
             patch("continual_execution.fast_downward.close_lib"):
            lib = MagicMock()
            initialize.return_value = (lib, set(), [])
            lib.check_goal.return_value = False
            steps, reached = _replay_model(
                "domain", "problem", ["first", "second"], "true", expected
            )
        self.assertEqual(len(steps), 1)
        self.assertEqual(apply.call_count, 1)
        self.assertFalse(reached)


@unittest.skipUnless(FAST_DOWNWARD_AVAILABLE, "fast_downward bindings not available")
class TestContinualExecution(unittest.TestCase):
    def test_repeated_noop_actions_are_applicable_and_marker_is_hidden(self):
        candidate = DOMAIN[:-1] + """
  (:action wait :parameters (?place - location)
    :precondition (at ?place) :effect (and))
)"""
        steps, reached = _replay_model(candidate, PROBLEM, ["wait a", "wait a", "move a b"], "candidate")
        self.assertTrue(reached)
        self.assertEqual(len(steps), 3)
        for step in steps[:2]:
            self.assertTrue(step["applicable"])
            self.assertEqual(step["pre_state"], step["post_state"])
            self.assertTrue(all(fact["predicate"] != "pddl-replay-internal-marker"
                                for fact in step["post_state"]))

    def test_deviation_stops_before_later_applicable_actions(self):
        candidate = DOMAIN.replace(
            "(and (not (at ?from)) (at ?to))", "(at ?to)"
        )
        problem = PROBLEM.replace("a b - location", "a b c - location").replace(
            "(:goal (at b))", "(:goal (at c))"
        )
        trace = execute_plan_trace(
            DOMAIN, candidate, problem, "(move a b)\n(move b c)", stop_on_deviation=True
        )
        self.assertEqual(len(trace["steps"]), 1)
        self.assertTrue(trace["steps"][0]["observed_applicable"])
        self.assertFalse(trace["goal_reached"])

    def test_candidate_expected_true_observed_and_stop_on_true_failure(self):
        candidate = DOMAIN.replace(
            "(and (not (at ?from)) (at ?to))", "(at ?to)"
        )
        trace = execute_plan_trace(
            DOMAIN, candidate, PROBLEM.replace("a b - location", "a b c - location").replace(
                "(:goal (at b))", "(:goal (at c))"
            ),
            "(move a b)\n(move a b)\n(move b a)",
        )
        self.assertEqual(len(trace["steps"]), 2)
        first, failed = trace["steps"]
        fact_a = {"predicate": "at", "arguments": ["a"], "negated": False}
        self.assertIn(fact_a, first["expected"]["post_state"])
        self.assertNotIn(fact_a, first["observed"]["post_state"])
        self.assertIn(fact_a, first["state_differences"]["post_state"]["expected_only"])
        self.assertEqual(first["state_differences"]["pre_state"], {
            "expected_only": [], "observed_only": [],
        })
        self.assertTrue(first["observed_applicable"])
        self.assertFalse(failed["observed_applicable"])
        self.assertTrue(failed["expected"]["applicable"])
        self.assertEqual(failed["observed"]["pre_state"], failed["observed"]["post_state"])
        self.assertFalse(trace["goal_reached"])

    def test_records_grounded_expected_and_observed_states(self):
        candidate = DOMAIN.replace(
            "(and (not (at ?from)) (at ?to))", "(at ?to)"
        )
        trace = execute_plan_trace(
            DOMAIN, candidate, PROBLEM, "0: (move a b) [1]"
        )

        self.assertEqual(len(trace["steps"]), 1)
        first = trace["steps"][0]
        self.assertEqual(first["action"], "move a b")
        self.assertTrue(first["expected"]["applicable"])
        self.assertTrue(first["observed"]["applicable"])
        self.assertIn(
            {"predicate": "at", "arguments": ["b"], "negated": False},
            first["expected"]["post_state"],
        )
        self.assertIn(
            {"predicate": "at", "arguments": ["a"], "negated": False},
            first["expected"]["post_state"],
        )
        self.assertTrue(trace["goal_reached"])
        json.dumps(trace)
        self.assertNotIn(DOMAIN, json.dumps(trace))

    def test_handles_initial_goal_and_absent_predicted_action(self):
        empty_plan = execute_plan_trace(DOMAIN, DOMAIN, PROBLEM.replace(
            "(:init (at a))", "(:init (at b))"
        ), "")
        self.assertEqual(empty_plan["steps"], [])
        self.assertTrue(empty_plan["goal_reached"])

        candidate_without_move = DOMAIN.replace(
            "  (:action move\n"
            "    :parameters (?from - location ?to - location)\n"
            "    :precondition (at ?from)\n"
            "    :effect (and (not (at ?from)) (at ?to)))\n",
            "",
        )
        trace = execute_plan_trace(DOMAIN, candidate_without_move, PROBLEM, "(move a b)")
        step = trace["steps"][0]
        self.assertTrue(step["observed"]["applicable"])
        self.assertFalse(step["observed"]["missing_action"])
        self.assertFalse(step["expected"]["applicable"])
        self.assertTrue(step["expected"]["missing_action"])
        self.assertEqual(step["expected"]["pre_state"], step["expected"]["post_state"])

        candidate_with_travel = DOMAIN.replace("move", "travel")
        trace = execute_plan_trace(
            DOMAIN, candidate_with_travel, PROBLEM, "(travel a b)"
        )
        step = trace["steps"][0]
        self.assertTrue(step["observed"]["missing_action"])
        self.assertFalse(step["observed"]["applicable"])
        self.assertFalse(step["expected"]["missing_action"])
        self.assertTrue(step["expected"]["applicable"])

    def test_failed_first_action_prevents_later_goal(self):
        trace = execute_plan_trace(
            DOMAIN, DOMAIN, PROBLEM, "(move b a)\n(move a b)"
        )
        self.assertEqual(len(trace["steps"]), 1)
        step = trace["steps"][0]
        self.assertFalse(step["observed_applicable"])
        self.assertFalse(step["observed"]["missing_action"])
        self.assertEqual(step["observed"]["pre_state"], step["observed"]["post_state"])
        self.assertFalse(trace["goal_reached"])

    def test_execution_stops_at_goal(self):
        trace = execute_plan_trace(DOMAIN, DOMAIN, PROBLEM, "(move a b)\n(move b a)")
        self.assertEqual(len(trace["steps"]), 1)
        self.assertTrue(trace["goal_reached"])

    def test_malformed_plan_is_rejected(self):
        with self.assertRaisesRegex(ValueError, "Unrecognized plan line"):
            execute_plan_trace(DOMAIN, DOMAIN, PROBLEM, "move a b")


if __name__ == "__main__":
    unittest.main()
