"""Scripted-LLM integration test: measure iterations-to-solution under the
legacy random-walk evaluation vs. the new progressive trace evaluation.

A ScriptedGPTClient replaces the LLM. For each scenario it emits a fixed
sequence of PDDL modifications (in the repo's three-function interface),
simulating a "repair trajectory" that starts buggy and ends at the ground
truth domain. Both evaluation paths are fed the *same* trajectory, so any
difference in iterations-to-solution is attributable to the evaluator.

No external API calls are made.

Run:
    PYTHONPATH=src .venv/bin/python tests/integration_scripted_llm.py
"""

import asyncio
import copy
import logging
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "..", "src")
sys.path.insert(0, SRC)

from ml_collections import ConfigDict

from domains import Domain, PDDLEnv
from evaluation import PlanningEvaluator, PlanRatings
from pddl_utils import PDDLObj
from planning import PlanningStrategy, greedy_search
from utils import wrap_code

logging.basicConfig(level=logging.WARNING)
logging.getLogger().setLevel(logging.WARNING)

DATA = os.path.join(HERE, "..", "data")
FD_PY = os.path.abspath(os.path.join(SRC, "downward-release-22.06.1", "fast-downward.py"))
VAL_BIN = os.path.abspath(os.path.join(HERE, "..", "val-src", "build", "linux64", "Release", "bin", "Validate"))

# Grippers: predicates and full effects for a correct repair.
GRIPPER_PREDICATES = [
    "(at-robby ?r - robot ?x - room)",
    "(at ?o - obj ?x - room)",
    "(free ?r - robot ?g - gripper)",
    "(carry ?r - robot ?o - obj ?g - gripper)",
]

# Correct modify_action calls (parameter names match the template exactly).
GRIPPER_CORRECT = [
    ("move", ["(at-robby ?r ?from)"],
     ["(at-robby ?r ?to)", "(not (at-robby ?r ?from))"]),
    ("pick", ["(at ?o ?room)", "(at-robby ?r ?room)", "(free ?r ?g)"],
     ["(carry ?r ?o ?g)", "(not (at ?o ?room))", "(not (free ?r ?g))"]),
    ("drop", ["(carry ?r ?o ?g)", "(at-robby ?r ?room)"],
     ["(at ?o ?room)", "(free ?r ?g)", "(not (carry ?r ?o ?g))"]),
]

# Stage 0 (buggy): pick does not delete (free ?r ?g) -> gripper stays free.
GRIPPER_BUGGY = [
    ("move", ["(at-robby ?r ?from)"],
     ["(at-robby ?r ?to)", "(not (at-robby ?r ?from))"]),
    ("pick", ["(at ?o ?room)", "(at-robby ?r ?room)", "(free ?r ?g)"],
     ["(carry ?r ?o ?g)", "(not (at ?o ?room))"]),
    ("drop", ["(carry ?r ?o ?g)", "(at-robby ?r ?room)"],
     ["(at ?o ?room)", "(free ?r ?g)", "(not (carry ?r ?o ?g))"]),
]


def modification_code(predicates, actions):
    lines = ["add_or_update_predicates(["]
    for p in predicates:
        lines.append(f'    "{p}",')
    lines.append("])")
    for name, pre, eff in actions:
        lines.append(f"modify_action({name!r}, {[p for p in pre]!r}, {[e for e in eff]!r})")
    return "\n".join(lines)


class ScriptedGPTClient:
    """Mimics GPTClient's chat interface; replays a fixed script of responses."""

    def __init__(self, script_outputs):
        self.script_outputs = list(script_outputs)
        self.idx = 0
        self.conv_cache = {}
        self.gpt_calls = 0

    class _Cfg:
        model_name = "scripted"
    config = _Cfg()

    def make_new_chat(self, system_message):
        import uuid
        conv_id = str(uuid.uuid4())
        self.conv_cache[conv_id] = [{"role": "system", "content": system_message}]
        return conv_id, self.conv_cache[conv_id]

    def add_chat_messages(self, conv_id, messages):
        self.conv_cache[conv_id].extend(messages)

    def _next_output(self):
        out = self.script_outputs[min(self.idx, len(self.script_outputs) - 1)]
        self.idx += 1
        return wrap_code(out, lang="python")

    def complete_one_chat(self, conv_id, user_input, temp=0.0):
        conv_ids, outs, aux = self.complete_n_chats(conv_id, user_input, 1, temp)
        return conv_ids[0], outs[0], aux

    def complete_n_chats(self, conv_id, user_input, n_completions, temp):
        self.add_chat_messages(conv_id, [{"role": "user", "content": user_input}])
        outs = [self._next_output() for _ in range(n_completions)]
        self.gpt_calls += 1
        return [conv_id] * n_completions, outs, {}


def build_evaluator(env, target_domain, task_index, use_trace_eval, store_path):
    target_domain_pddl = target_domain.get_domain_pddl()
    target_problem_pddl, _, _ = target_domain.get_task(task_index)
    flags = ConfigDict(dict(
        use_trace_eval=use_trace_eval,
        trace_store_path=store_path,
        trace_initial=2, trace_growth_batch=2, trace_max=100,
        trace_goal_check_every=1, trace_seed_base=42, trace_walk_steps=4,
        trace_growth_pool=1, trace_max_feedback_failures=3,
        random_walk_task_timeout_s=120.0,
        random_walk_batch_timeout_s=300.0,
        rw_total_walks=10,
    ))
    return PlanningEvaluator(
        env=env,
        target_domain_pddl=target_domain_pddl,
        target_problem_pddl=target_problem_pddl,
        target_gen_problem_pddl=target_problem_pddl,  # identity translation
        rw_feedback=True,
        # The OOD predicate descriptors are not guaranteed to define
        # describe_predicate; the feedback text is not what we measure here.
        predicate_descriptor_py="def describe_predicate(*a, **k): return ('', '')",
        exp_flags=flags,
        bi_rw_feedback=True,
    ), target_domain_pddl


def run_path(env, target_domain, task_index, use_trace, script, turns, template):
    """Run greedy search on one evaluation path with a scripted LLM."""
    import tempfile
    with tempfile.TemporaryDirectory() as d:
        store_path = os.path.join(d, "traces.json")
        evaluator, _ = build_evaluator(env, target_domain, task_index, use_trace, store_path)
        client = ScriptedGPTClient(script)
        conv_id, _ = client.make_new_chat(system_message="system")
        pddl_obj = PDDLObj.from_pddl_str(template, domain_pddl_template=template)
        strategy = PlanningStrategy(turns=turns, best_of_n=1)
        t0 = time.time()
        best_rating, best_pddl, best_conv, steps = greedy_search(
            turns, None, t0, conv_id, "init", client, evaluator, pddl_obj,
            strategy, float("-inf"), template,
        )
        return dict(
            best_rating=best_rating, turns_taken=steps,
            solution_found=(best_rating == PlanRatings.SOLUTION_FOUND),
            n_traces=evaluator.trace_store.count(evaluator._trace_store_key()),
            wall_s=round(time.time() - t0, 1),
        )


def run_scenario(name, script_stages, turns=6, baseline_turns=2):
    """Run greedy under both evaluators with the same scripted trajectory.

    The trace path is cheap (few traces), so it runs the full repair
    trajectory; the random-walk baseline runs a fixed 100-walk battery per
    turn, so it is limited to ``baseline_turns`` to keep wall time sane.
    """
    env = PDDLEnv(fd_py_path=FD_PY, val_bin_path=VAL_BIN, fd_search_time_limit=60)
    target_domain = Domain(os.path.join(DATA, "ood_domains"), "grippers")
    task_index = 0
    template = target_domain.get_domain_template_pddl()
    script = [modification_code(preds, acts) for preds, acts in script_stages]

    results = {}
    results["trace"] = run_path(env, target_domain, task_index, True, script, turns, template)
    results["random_walk"] = run_path(
        env, target_domain, task_index, False, script, baseline_turns, template
    )
    return results


def main():
    # Scenario A: buggy -> correct. Buggy domain: pick leaves gripper free.
    print("=== Scenario A: buggy pick effect -> correct (grippers p01) ===")
    res_a = run_scenario("A", [
        (GRIPPER_PREDICATES, GRIPPER_BUGGY),
        (GRIPPER_PREDICATES, GRIPPER_CORRECT),
    ])
    for label, r in res_a.items():
        print(f"  [{label:11s}] rating={r['best_rating']:.3f} turns={r['turns_taken']} "
              f"solution={r['solution_found']} traces={r['n_traces']} wall={r['wall_s']}s")

    # Scenario B: correct from turn 1 (lower bound: 1 turn for both).
    print("=== Scenario B: correct immediately (grippers p01) ===")
    res_b = run_scenario("B", [
        (GRIPPER_PREDICATES, GRIPPER_CORRECT),
        (GRIPPER_PREDICATES, GRIPPER_CORRECT),
    ])
    for label, r in res_b.items():
        print(f"  [{label:11s}] rating={r['best_rating']:.3f} turns={r['turns_taken']} "
              f"solution={r['solution_found']} traces={r['n_traces']} wall={r['wall_s']}s")

    # Scenario C: subtle wrong effect (drop leaves the ball carried) held
    # constant across all turns. The trace path compares post-states and must
    # flag it (no solution); the random-walk path checks only preconditions and
    # is expected to accept the buggy domain if walks stay executable.
    GRIPPER_WRONG_EFFECT_STUCK = [
        ("move", ["(at-robby ?r ?from)"],
         ["(at-robby ?r ?to)", "(not (at-robby ?r ?from))"]),
        ("pick", ["(at ?o ?room)", "(at-robby ?r ?room)", "(free ?r ?g)"],
         ["(carry ?r ?o ?g)", "(not (at ?o ?room))", "(not (free ?r ?g))"]),
        # BUG: drop does not delete (carry ?r ?o ?g)
        ("drop", ["(carry ?r ?o ?g)", "(at-robby ?r ?room)"],
         ["(at ?o ?room)", "(free ?r ?g)"]),
    ]
    print("=== Scenario C: drop does not un-carry (wrong effect, all turns) ===")
    res_c = run_scenario("C", [
        (GRIPPER_PREDICATES, GRIPPER_WRONG_EFFECT_STUCK),
        (GRIPPER_PREDICATES, GRIPPER_WRONG_EFFECT_STUCK),
        (GRIPPER_PREDICATES, GRIPPER_WRONG_EFFECT_STUCK),
    ])
    for label, r in res_c.items():
        print(f"  [{label:11s}] rating={r['best_rating']:.3f} turns={r['turns_taken']} "
              f"solution={r['solution_found']} traces={r['n_traces']} wall={r['wall_s']}s")

    # Scenario D: regression — correct on turn 1, then an edit breaks pick's
    # effect (gripper stays free) while weakening drop's precondition so plans
    # can still succeed. The trace path replays turn 1's recorded traces and
    # must catch the regression; the random-walk path may accept it.
    GRIPPER_REGRESSION = [
        ("move", ["(at-robby ?r ?from)"],
         ["(at-robby ?r ?to)", "(not (at-robby ?r ?from))"]),
        ("pick", ["(at ?o ?room)", "(at-robby ?r ?room)", "(free ?r ?g)"],
         ["(carry ?r ?o ?g)", "(not (at ?o ?room))"]),  # BUG: gripper stays free
        ("drop", ["(at-robby ?r ?room)"],  # weakened precondition
         ["(at ?o ?room)", "(free ?r ?g)", "(not (carry ?r ?o ?g))"]),
    ]
    print("=== Scenario D: correct -> regression in pick effect ===")
    res_d = run_scenario("D", [
        (GRIPPER_PREDICATES, GRIPPER_CORRECT),   # turn 1: correct
        (GRIPPER_PREDICATES, GRIPPER_REGRESSION),  # turn 2: regression
    ])
    for label, r in res_d.items():
        print(f"  [{label:11s}] rating={r['best_rating']:.3f} turns={r['turns_taken']} "
              f"solution={r['solution_found']} traces={r['n_traces']} wall={r['wall_s']}s")

    print("\nDone.")


if __name__ == "__main__":
    main()
