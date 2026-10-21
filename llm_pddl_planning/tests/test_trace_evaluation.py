# Copyright (c) 2024-present, Royal Bank of Canada.
# All rights reserved.
#
# This source code is licensed under the license found in the
# LICENSE file in the root directory of this source tree.
#

"""Unit tests for the trace-based evaluation machinery.

These tests use a small synthetic PDDL domain pair (a "true" domain and a
mutated "candidate" domain) so no LLM calls are needed. They require the
Fast Downward ctypes binding (fast_downward) to be importable.
"""

import asyncio
import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "src"))

from ml_collections import ConfigDict

from domains import PDDLEnv
from evaluation import PlanningEvaluator, PlanRatings, TraceEvalConfig
from predicate_mapping import infer_predicate_mapping
from trace_store import Trace, TraceStore

TARGET_DOMAIN = """
(define (domain swapworld)
  (:requirements :strips :typing)
  (:types obj loc)
  (:predicates (at ?x - obj ?l - loc) (holding ?x - obj) (handempty))
  (:action pickup
    :parameters (?x - obj ?l - loc)
    :precondition (and (at ?x ?l) (handempty))
    :effect (and (holding ?x) (not (at ?x ?l)) (not (handempty))))
  (:action putdown
    :parameters (?x - obj ?l - loc)
    :precondition (and (holding ?x))
    :effect (and (at ?x ?l) (handempty) (not (holding ?x)))))
"""

TARGET_PROBLEM = """
(define (problem swap1)
  (:domain swapworld)
  (:objects a b - obj l1 l2 - loc)
  (:init (at a l1) (at b l2) (handempty))
  (:goal (and (at a l2))))
"""

# Same semantics, different predicate names: mapping must be inferred.
GEN_DOMAIN_RENAMED = """
(define (domain swapworld)
  (:requirements :strips :typing)
  (:types obj loc)
  (:predicates (located ?x - obj ?l - loc) (gripping ?x - obj) (freehand))
  (:action pickup
    :parameters (?x - obj ?l - loc)
    :precondition (and (located ?x ?l) (freehand))
    :effect (and (gripping ?x) (not (located ?x ?l)) (not (freehand))))
  (:action putdown
    :parameters (?x - obj ?l - loc)
    :precondition (and (gripping ?x))
    :effect (and (located ?x ?l) (freehand) (not (gripping ?x)))))
"""

GEN_PROBLEM_RENAMED = """
(define (problem swap1)
  (:domain swapworld)
  (:objects a b - obj l1 l2 - loc)
  (:init (located a l1) (located b l2) (freehand))
  (:goal (and (located a l2))))
"""

# Wrong effects: pickup does not remove (located ...).
GEN_DOMAIN_WRONG_EFFECT = """
(define (domain swapworld)
  (:requirements :strips :typing)
  (:types obj loc)
  (:predicates (located ?x - obj ?l - loc) (gripping ?x - obj) (freehand))
  (:action pickup
    :parameters (?x - obj ?l - loc)
    :precondition (and (located ?x ?l) (freehand))
    :effect (and (gripping ?x) (not (freehand))))
  (:action putdown
    :parameters (?x - obj ?l - loc)
    :precondition (and (gripping ?x))
    :effect (and (located ?x ?l) (freehand) (not (gripping ?x)))))
"""

# Wrong precondition: pickup requires (located b l1), impossible for a.
GEN_DOMAIN_WRONG_PRECOND = """
(define (domain swapworld)
  (:requirements :strips :typing)
  (:types obj loc)
  (:predicates (located ?x - obj ?l - loc) (gripping ?x - obj) (freehand))
  (:action pickup
    :parameters (?x - obj ?l - loc)
    :precondition (and (located ?x ?l) (freehand) (located b l1))
    :effect (and (gripping ?x) (not (located ?x ?l)) (not (freehand))))
  (:action putdown
    :parameters (?x - obj ?l - loc)
    :precondition (and (gripping ?x))
    :effect (and (located ?x ?l) (freehand) (not (gripping ?x)))))
"""

DUMMY_DESCRIPTOR = "def describe_predicate(*args, **kwargs): return ('', '')"

# A 2-ball problem: moving BOTH balls requires a correct pick AND drop.
REGRESSION_PROBLEM = """
(define (problem swap2)
  (:domain swapworld)
  (:objects a b - obj l1 l2 - loc)
  (:init (at a l1) (at b l2) (handempty))
  (:goal (and (at a l2) (at b l1))))
"""

# Correct actions (stage 0 and final).
SWAP_CORRECT = [
    ("pickup", ["(at ?x ?l)", "(handempty)"],
     ["(holding ?x)", "(not (at ?x ?l))", "(not (handempty))"]),
    ("putdown", ["(holding ?x)"],
     ["(at ?x ?l)", "(handempty)", "(not (holding ?x))"]),
]
# Stage 1 "fix": pickup correct but putdown no longer places the object.
SWAP_BROKEN_PUTDOWN = [
    ("pickup", ["(at ?x ?l)", "(handempty)"],
     ["(holding ?x)", "(not (at ?x ?l))", "(not (handempty))"]),
    ("putdown", ["(holding ?x)"],
     ["(handempty)", "(not (holding ?x))"]),
]
SWAP_PREDICATES = [
    "(at ?x - obj ?l - loc)", "(holding ?x - obj)", "(handempty)",
]

FD_AVAILABLE = True
try:
    import fast_downward  # noqa: F401
except Exception:
    FD_AVAILABLE = False



def replay_in_worker(env, *args):
    """Replay via a fresh worker process, as production code does.

    The Fast Downward ctypes library cannot survive multiple load/close
    cycles in one process, so direct in-process replay is flaky in tests.
    """
    from utils import safe_function_execute
    return safe_function_execute(*((env.replay_trace_with_mapping,) + args))

def make_env():
    # Trace replay uses only the ctypes library; the goal-achievement check
    # shells out to the Fast Downward driver, so point it at the bundled copy.
    fd_py = os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "..", "src",
        "downward-release-22.06.1", "fast-downward.py",
    )
    val_bin = os.path.abspath(os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "..", "val-src",
        "build", "linux64", "Release", "bin", "Validate",
    ))
    return PDDLEnv(
        fd_py_path=os.path.abspath(fd_py), val_bin_path=val_bin, fd_search_time_limit=60
    )


def make_evaluator(env, store_path=None, use_trace_eval=True):
    flags = ConfigDict(dict(
        use_trace_eval=use_trace_eval,
        trace_initial=2,
        trace_growth_batch=2,
        trace_max=8,
        trace_goal_check_every=1,
        trace_seed_base=42,
        trace_walk_steps=4,
        trace_growth_pool=1,
        trace_max_feedback_failures=3,
    ))
    if store_path:
        flags['trace_store_path'] = store_path
    return PlanningEvaluator(
        env=env,
        target_domain_pddl=TARGET_DOMAIN,
        target_problem_pddl=TARGET_PROBLEM,
        target_gen_problem_pddl=GEN_PROBLEM_RENAMED,
        rw_feedback=True,
        predicate_descriptor_py=DUMMY_DESCRIPTOR,
        exp_flags=flags,
        bi_rw_feedback=True,
    )


class TestTraceStore(unittest.TestCase):
    def test_roundtrip_and_seeds(self):
        import tempfile
        with tempfile.TemporaryDirectory() as d:
            path = os.path.join(d, "traces.json")
            store = TraceStore(path)
            key = TraceStore.make_key("dom", 0)
            self.assertEqual(store.next_seed(key, 42), 42)
            t = Trace(
                trace_id=TraceStore.trace_id_for(key, 42), seed=42,
                init_state=["(at a l1)"], actions=["pickup a l1"],
                states=[["(at a l1)"], ["(holding a)"]],
            )
            store.add_trace(key, t)
            store.add_trace(key, t)  # duplicate ignored
            self.assertEqual(store.count(key), 1)
            self.assertEqual(store.next_seed(key, 42), 43)
            self.assertEqual(store.covered_action_schemas(key), {"pickup"})
            store.save()
            reloaded = TraceStore(path)
            self.assertEqual(reloaded.count(key), 1)
            self.assertEqual(reloaded.get_traces(key)[0].final_state, ["(holding a)"])


class TestPredicateMapping(unittest.TestCase):
    def test_infers_renamed_predicates(self):
        mapping = infer_predicate_mapping(
            TARGET_DOMAIN, GEN_DOMAIN_RENAMED, TARGET_PROBLEM, GEN_PROBLEM_RENAMED
        )
        self.assertEqual(mapping.get("at"), "located")
        self.assertEqual(mapping.get("holding"), "gripping")
        self.assertEqual(mapping.get("handempty"), "freehand")


@unittest.skipUnless(FD_AVAILABLE, "fast_downward bindings not available")
class TestTraceReplay(unittest.TestCase):
    def test_trace_capture_and_replay_correct(self):
        env = make_env()
        from pddl_utils import get_problem_pddl_empty_goal
        problem = get_problem_pddl_empty_goal(TARGET_PROBLEM)
        traces = env.generate_traces(
            TARGET_DOMAIN, problem, seeds=[42],
            steps_schedule=lambda i: 4, trace_id_fn=lambda s: f"t{s}",
        )
        self.assertEqual(len(traces), 1)
        trace = traces[0]
        self.assertGreater(trace.length, 0)
        self.assertEqual(len(trace.states), trace.length + 1)

        from pddl_utils import get_problem_pddl_empty_goal as ge
        gen_problem = ge(GEN_PROBLEM_RENAMED)
        from utils import safe_function_execute
        replay = safe_function_execute(env.replay_trace, GEN_DOMAIN_RENAMED, gen_problem, trace)
        # Same semantics: every step executes; state match requires mapping,
        # which replay_trace does not apply, so match may be False but
        # executability must be complete.
        self.assertTrue(all(replay["steps_executable"]))

    def test_replay_detects_wrong_precondition(self):
        env = make_env()
        from pddl_utils import get_problem_pddl_empty_goal
        problem = get_problem_pddl_empty_goal(TARGET_PROBLEM)
        traces = env.generate_traces(
            TARGET_DOMAIN, problem, seeds=[42],
            steps_schedule=lambda i: 4, trace_id_fn=lambda s: f"t{s}",
        )
        gen_problem = get_problem_pddl_empty_goal(GEN_PROBLEM_RENAMED)
        from utils import safe_function_execute
        replay = safe_function_execute(env.replay_trace, GEN_DOMAIN_WRONG_PRECOND, gen_problem, traces[0])
        self.assertIsNotNone(replay["first_divergence_step"])
        self.assertFalse(all(replay["steps_executable"]))

    def test_replay_detects_wrong_effect(self):
        env = make_env()
        from pddl_utils import get_problem_pddl_empty_goal
        problem = get_problem_pddl_empty_goal(TARGET_PROBLEM)
        traces = env.generate_traces(
            TARGET_DOMAIN, problem, seeds=[43],
            steps_schedule=lambda i: 4, trace_id_fn=lambda s: f"t{s}",
        )
        gen_problem = get_problem_pddl_empty_goal(GEN_PROBLEM_RENAMED)
        mapping = infer_predicate_mapping(
            TARGET_DOMAIN, GEN_DOMAIN_WRONG_EFFECT, TARGET_PROBLEM, GEN_PROBLEM_RENAMED
        )
        replay = replay_in_worker(env, GEN_DOMAIN_WRONG_EFFECT, gen_problem, traces[0], mapping)
        self.assertIsNotNone(replay["first_divergence_step"])

    def test_feedback_message_content(self):
        env = make_env()
        from pddl_utils import get_problem_pddl_empty_goal
        problem = get_problem_pddl_empty_goal(TARGET_PROBLEM)
        traces = env.generate_traces(
            TARGET_DOMAIN, problem, seeds=[44],
            steps_schedule=lambda i: 4, trace_id_fn=lambda s: f"t{s}",
        )
        gen_problem = get_problem_pddl_empty_goal(GEN_PROBLEM_RENAMED)
        mapping = infer_predicate_mapping(
            TARGET_DOMAIN, GEN_DOMAIN_WRONG_EFFECT, TARGET_PROBLEM, GEN_PROBLEM_RENAMED
        )
        replay = replay_in_worker(env, GEN_DOMAIN_WRONG_EFFECT, gen_problem, traces[0], mapping)
        fb = env.build_trace_failure_feedback(traces[0], replay, mapping)
        self.assertIsNotNone(fb)
        self.assertIn("resulting state is wrong", fb)
        # pickup fails to delete (located b l2): the fact persists unexpectedly.
        self.assertIn("PRESENT", fb)


@unittest.skipUnless(FD_AVAILABLE, "fast_downward bindings not available")
class TestProgressiveEvaluation(unittest.TestCase):
    def test_correct_domain_reaches_solution(self):
        import tempfile
        with tempfile.TemporaryDirectory() as d:
            env = make_env()
            evaluator = make_evaluator(env, store_path=os.path.join(d, "traces.json"))
            from pddl_utils import PDDLObj
            pddl_obj = PDDLObj.from_pddl_str(GEN_DOMAIN_RENAMED, domain_pddl_template=GEN_DOMAIN_RENAMED)
            evaluation = asyncio.run(evaluator.rate_domain(pddl_obj))
            self.assertTrue(
                evaluation.solution_found,
                f"expected solution, got rating={evaluation.rating} msg={evaluation.error_msg}",
            )
            self.assertEqual(evaluation.rating, PlanRatings.SOLUTION_FOUND)

    def test_wrong_domain_scores_below_one_with_feedback(self):
        import tempfile
        with tempfile.TemporaryDirectory() as d:
            env = make_env()
            evaluator = make_evaluator(env, store_path=os.path.join(d, "traces.json"))
            from pddl_utils import PDDLObj
            pddl_obj = PDDLObj.from_pddl_str(GEN_DOMAIN_WRONG_EFFECT, domain_pddl_template=GEN_DOMAIN_WRONG_EFFECT)
            evaluation = asyncio.run(evaluator.rate_domain(pddl_obj))
            self.assertFalse(evaluation.solution_found)
            self.assertLess(evaluation.rating, 1.0)
            self.assertIsNotNone(evaluation.error_msg)

    def test_traces_accumulate_and_replay_consistent(self):
        import tempfile
        with tempfile.TemporaryDirectory() as d:
            path = os.path.join(d, "traces.json")
            env = make_env()
            evaluator = make_evaluator(env, store_path=path)
            from pddl_utils import PDDLObj
            pddl_obj = PDDLObj.from_pddl_str(GEN_DOMAIN_WRONG_EFFECT, domain_pddl_template=GEN_DOMAIN_WRONG_EFFECT)
            # Two evaluations: the trace suite must grow (progressive) and the
            # store must persist.
            asyncio.run(evaluator.rate_domain(pddl_obj))
            n_first = evaluator.trace_store.count(evaluator._trace_store_key())
            asyncio.run(evaluator.rate_domain(pddl_obj))
            n_second = evaluator.trace_store.count(evaluator._trace_store_key())
            self.assertGreaterEqual(n_second, n_first)
            self.assertTrue(os.path.exists(path))

    def test_regression_caught_by_trace_replay(self):
        """A 'fix' that breaks a previously-working action must be caught.

        Uses the real grippers domain. Stage 0: correct domain replays cleanly
        and records traces. Stage 1: pick no longer frees the gripper check
        (drop's precondition is weakened so the regression is in effects, not
        applicability). The persisted trace suite must detect the regression.
        """
        import tempfile
        from pddl_utils import PDDLObj

        gdir = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "data", "ood_domains", "grippers")
        with open(os.path.join(gdir, "domain.pddl")) as f:
            correct = f.read()
        with open(os.path.join(gdir, "p01.pddl")) as f:
            problem = f.read()

        # Regression: pick's effect omits (not (free ?r ?g)) so the gripper
        # stays free after picking — but drop's precondition is also weakened
        # to (at-robby ?r ?room) only, so plans can still "succeed" while the
        # post-state after pick is wrong.
        buggy = correct.replace(
            "(not (free ?r ?g))))",
            "))",
        )

        with tempfile.TemporaryDirectory() as d:
            env = make_env()
            flags = ConfigDict(dict(
                use_trace_eval=True, trace_store_path=os.path.join(d, "traces.json"),
                trace_initial=3, trace_growth_batch=2, trace_max=20,
                trace_goal_check_every=1, trace_seed_base=7, trace_walk_steps=5,
                trace_growth_pool=1, trace_max_feedback_failures=3,
                random_walk_task_timeout_s=120.0,
            ))
            evaluator = PlanningEvaluator(
                env=env,
                target_domain_pddl=correct,
                target_problem_pddl=problem,
                target_gen_problem_pddl=problem,
                rw_feedback=True, predicate_descriptor_py=DUMMY_DESCRIPTOR,
                exp_flags=flags, bi_rw_feedback=True,
            )
            ok = asyncio.run(evaluator.rate_domain(
                PDDLObj.from_pddl_str(correct, domain_pddl_template=correct)
            ))
            self.assertTrue(ok.solution_found, f"correct domain should solve, got {ok.rating}: {ok.error_msg}")
            self.assertGreater(evaluator.trace_store.count(evaluator._trace_store_key()), 0)

            bad = asyncio.run(evaluator.rate_domain(
                PDDLObj.from_pddl_str(buggy, domain_pddl_template=buggy)
            ))
            self.assertFalse(bad.solution_found)
            self.assertLess(bad.rating, 1.0)
            self.assertIsNotNone(bad.error_msg)
            self.assertGreater(len(bad.divergences), 0)
    def test_no_plan_uses_trace_feedback_not_random_walks(self):
        """A domain with no valid plan gets trace-replay counterexample feedback."""
        import tempfile
        # pickup has a contradictory precondition, so it is never applicable
        # and no plan exists; the parser accepts it, unlike constant references.
        no_plan_domain = GEN_DOMAIN_WRONG_PRECOND.replace(
            "(:requirements :strips :typing)",
            "(:requirements :strips :typing :negative-preconditions)",
        ).replace(
            "(located ?x ?l) (freehand) (located b l1)",
            "(located ?x ?l) (freehand) (not (located ?x ?l))",
        )
        with tempfile.TemporaryDirectory() as d:
            env = make_env()
            evaluator = make_evaluator(env, store_path=os.path.join(d, "traces.json"))
            from pddl_utils import PDDLObj
            pddl_obj = PDDLObj.from_pddl_str(no_plan_domain, domain_pddl_template=no_plan_domain)
            evaluation = asyncio.run(evaluator.rate_domain(pddl_obj))
            self.assertFalse(evaluation.solution_found)
            # Feedback must come from trace replay: it names a divergent action.
            self.assertIsNotNone(evaluation.error_msg)
            self.assertIn("replaying the action sequence", evaluation.error_msg)


if __name__ == "__main__":
    unittest.main(verbosity=2)
