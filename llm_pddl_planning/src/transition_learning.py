"""Collect true transitions and compare candidate effects from true pre-states."""

import copy
from functools import lru_cache
import json
import multiprocessing
import random
import re

import fast_downward

from continual_execution import (
    _REPLAY_MEMORY_BYTES, _REPLAY_TIMEOUT_SECONDS, _fact_differences,
    _initialize_model, _positive_fact_keys, _staged_downward_library, _trace_model_action,
)
from domains import PDDLEnv
from pddl.parser.domain import DomainParser
from pddl_utils import get_problem_pddl_empty_goal


def _positive(facts):
    return [fact for fact in facts if not fact["negated"]]


def similarity(predicted, actual):
    left, right = _positive_fact_keys(predicted), _positive_fact_keys(actual)
    return len(left & right) / len(left | right) if left | right else 1.0


def _init_children(problem):
    match = re.search(r"\(\s*:init\b", problem, re.IGNORECASE)
    if not match:
        raise ValueError("Problem has no :init section")
    children = []
    index = match.end()
    while True:
        while index < len(problem) and problem[index].isspace():
            index += 1
        if index >= len(problem):
            raise ValueError("Unbalanced :init section")
        if problem[index] == ")":
            return match.start(), index + 1, children
        if problem[index] != "(":
            raise ValueError("Invalid :init entry")
        start, depth = index, 0
        while index < len(problem):
            depth += (problem[index] == "(") - (problem[index] == ")")
            index += 1
            if not depth:
                children.append(problem[start:index])
                break
        if depth:
            raise ValueError("Unbalanced :init entry")


def problem_from_state(problem, facts, functions=None):
    start, end, children = _init_children(problem)
    numeric = [item for item in children if re.match(r"\(\s*=", item)]
    if functions is not None:
        numeric = [item for item in numeric if _numeric_function_name(item) in functions]
    atoms = ["(" + " ".join((name, *args)) + ")"
             for name, args in sorted(_positive_fact_keys(facts))]
    return problem[:start] + "(:init " + " ".join(numeric + atoms) + ")" + problem[end:]


def _numeric_function_name(item):
    match = re.match(r"\(\s*=\s*\(\s*([^\s()]+)", item)
    if not match:
        raise ValueError(f"Unsupported initial equality: {item}")
    return match.group(1).lower()


def _without_metric(problem):
    match = re.search(r"\(\s*:metric\b", problem, re.IGNORECASE)
    if not match:
        return problem
    depth, index = 1, match.end()
    while depth and index < len(problem):
        depth += (problem[index] == "(") - (problem[index] == ")")
        index += 1
    if depth:
        raise ValueError("Unbalanced :metric section")
    return problem[:match.start()] + problem[index:]


def candidate_goal_problem(domain, problem):
    parsed = DomainParser()(domain)
    functions = {function.name.lower() for function in parsed.functions}
    predicates = {predicate.name.lower() for predicate in parsed.predicates}
    start, end, children = _init_children(problem)
    retained = []
    for item in children:
        if not re.match(r"\(\s*=", item):
            match = re.match(r"\(\s*([^\s()]+)", item)
            if not match:
                raise ValueError(f"Unrecognized initial-state entry: {item}")
            name = match.group(1).lower()
            if name == "not":
                nested = re.match(r"\(\s*not\s*\(\s*([^\s()]+)", item, re.IGNORECASE)
                if not nested:
                    raise ValueError(f"Unrecognized negative initial-state entry: {item}")
                name = nested.group(1).lower()
            if name in predicates:
                retained.append(item)
            continue
        if _numeric_function_name(item) in functions:
            retained.append(item)
    return _without_metric(problem[:start] + "(:init " + " ".join(retained) + ")" + problem[end:])


def _walk(domain, problem, prefix, length, seed, action_counts=None):
    env = PDDLEnv.__new__(PDDLEnv)
    lib, declared, static = _initialize_model(domain, get_problem_pddl_empty_goal(problem), "true")
    try:
        for action in prefix:
            step = _trace_model_action(env, lib, action, declared, static)
            if not step["applicable"]:
                raise ValueError(f"Failure prefix is not applicable: {action}")
        rng = random.Random(seed)
        transitions = []
        for _ in range(length):
            available = sorted(env._get_applicable_actions(lib))
            if not available:
                break
            if action_counts is not None:
                minimum = min(action_counts.get(name.lower(), 0) for name in available)
                available = [name for name in available if action_counts.get(name.lower(), 0) == minimum]
            action = " ".join(rng.choice(available).lower().split())
            step = _trace_model_action(env, lib, action, declared, static)
            if action_counts is not None:
                action_counts[action] = action_counts.get(action, 0) + 1
            transitions.append({"action": action, "pre_state": _positive(step["pre_state"]),
                                "post_state": _positive(step["post_state"])})
        return transitions
    finally:
        fast_downward.close_lib(lib)


def _score_one(domain, problem, transition):
    env = PDDLEnv.__new__(PDDLEnv)
    parsed_domain = DomainParser()(domain)
    declared_predicates = {predicate.name.lower() for predicate in parsed_domain.predicates}
    declared_functions = {function.name.lower() for function in parsed_domain.functions}
    known_facts = [fact for fact in transition["pre_state"]
                   if fact["predicate"].lower() in declared_predicates]
    seeded = _without_metric(problem_from_state(problem, known_facts, declared_functions))
    lib, declared, static = _initialize_model(domain, get_problem_pddl_empty_goal(seeded), "candidate")
    try:
        step = _trace_model_action(env, lib, transition["action"], declared, static)
    finally:
        fast_downward.close_lib(lib)
    return {
        "action": transition["action"], "applicable": step["applicable"],
        "score": similarity(step["post_state"], transition["post_state"]) if step["applicable"] else 0.0,
        "pre_state": transition["pre_state"],
        "true_post_state": transition["post_state"],
        "state_differences": _fact_differences(_positive(step["post_state"]), transition["post_state"]),
    }


def _worker(connection, fn, args, library_path):
    try:
        import resource
        import fast_downward.interface

        fast_downward.interface.DOWNWARD_LIB_PATH = library_path
        resource.setrlimit(resource.RLIMIT_AS, (_REPLAY_MEMORY_BYTES, _REPLAY_MEMORY_BYTES))
        connection.send(("ok", fn(*args)))
    except Exception as error:
        connection.send(("error", f"{type(error).__name__}: {error}"))
    finally:
        connection.close()


def _isolated(fn, *args):
    ctx = multiprocessing.get_context("spawn")
    receive, send = ctx.Pipe(duplex=False)
    process = ctx.Process(target=_worker, args=(send, fn, args, _staged_downward_library()[1]))
    process.start()
    send.close()
    try:
        if not receive.poll(_REPLAY_TIMEOUT_SECONDS):
            process.terminate()
            raise TimeoutError("Transition worker timed out")
        try:
            status, value = receive.recv()
        except EOFError as error:
            raise RuntimeError("Transition worker exited without a result") from error
    finally:
        receive.close()
        process.join(timeout=5)
        if process.is_alive():
            process.kill()
            process.join()
    if process.exitcode != 0 or status != "ok":
        raise RuntimeError(f"Transition worker failed (exit {process.exitcode}): {value}")
    return value


def collect_walks(domain, problem, prefix, count, length, seed):
    action_counts = {}
    transitions = []
    for index in range(count):
        walk = _isolated(_walk, domain, problem, prefix, length, seed + index, action_counts)
        transitions.extend(walk)
        for transition in walk:
            action = transition["action"]
            action_counts[action] = action_counts.get(action, 0) + 1
    return transitions


@lru_cache(maxsize=2048)
def _score_cached(domain, problem, transition_json):
    return _isolated(_score_one, domain, problem, json.loads(transition_json))


def score_transitions(domain, problem, transitions):
    if not transitions:
        raise ValueError("Cannot score an empty transition dataset")
    comparisons = [copy.deepcopy(_score_cached(
        domain, problem, json.dumps(transition, sort_keys=True, separators=(",", ":"))))
        for transition in transitions]
    return {
        "score": sum(item["score"] for item in comparisons) / len(comparisons),
        "applicability": sum(item["applicable"] for item in comparisons) / len(comparisons),
        "transitions": comparisons,
    }
