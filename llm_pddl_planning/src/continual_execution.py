"""Grounded plan tracing against true and candidate PDDL models."""

import re
import multiprocessing
import logging
import os
import shutil
import sys
import tempfile
from functools import lru_cache
from typing import Any

import fast_downward
from domains import PDDLEnv


_ACTION_PATTERN = re.compile(r"\(([^()]*)\)")
_REPLAY_TIMEOUT_SECONDS = 300
_REPLAY_MEMORY_BYTES = 2 * 1024 ** 3
_REPLAY_MARKER = "pddl-replay-internal-marker"


@lru_cache(maxsize=1)
def _staged_downward_library():
    import fast_downward.interface

    directory = tempfile.TemporaryDirectory(prefix="pddl-replay-library-")
    target = os.path.join(directory.name, "libdownward.so")
    shutil.copyfile(fast_downward.interface.DOWNWARD_LIB_PATH, target)
    return directory, target


def _parse_plan(plan: str) -> list[str]:
    actions = []
    for line in plan.splitlines():
        line = line.split(";", 1)[0]
        if line.strip() and not _ACTION_PATTERN.search(line):
            raise ValueError(f"Unrecognized plan line: {line!r}")
        for match in _ACTION_PATTERN.finditer(line):
            action = " ".join(match.group(1).lower().split())
            if action:
                actions.append(action)
    return actions


def _state_facts(env: PDDLEnv, lib: Any, static_facts) -> list[dict[str, Any]]:
    facts = env._get_all_atom_facts(lib)
    facts = [fact for fact in facts if fact[1] != _REPLAY_MARKER]
    facts.sort(key=lambda fact: (fact[1], tuple(fact[2]), fact[0]))
    result = [
        {"predicate": predicate, "arguments": [arg for arg in arguments if arg], "negated": is_negated}
        for is_negated, predicate, arguments in facts
    ]
    result.extend(static_facts)
    return sorted(result, key=lambda fact: (fact["predicate"], fact["arguments"], fact["negated"]))


def _instrument_domain(domain: str) -> tuple[str, set[str]]:
    argv = sys.argv
    try:
        sys.argv = ["translate.py", "domain", "task"]
        from fast_downward.translate.pddl_parser import lisp_parser
    finally:
        sys.argv = argv

    tree = lisp_parser.parse_nested_list(domain.splitlines())

    def contains_marker(node):
        return (any(contains_marker(child) for child in node) if isinstance(node, list)
                else node == _REPLAY_MARKER)

    if contains_marker(tree):
        raise ValueError(f"Domain uses reserved replay predicate {_REPLAY_MARKER}")
    predicates = next((part for part in tree if isinstance(part, list)
                       and part and part[0] == ":predicates"), None)
    if predicates is None:
        raise ValueError("Domain has no predicate declarations")
    predicates.append([_REPLAY_MARKER])
    requirements = next((part for part in tree if isinstance(part, list)
                         and part and part[0] == ":requirements"), None)
    if requirements is None:
        requirements = [":requirements", ":strips"]
        tree.insert(2, requirements)
    for requirement in (":conditional-effects", ":negative-preconditions"):
        if requirement not in requirements:
            requirements.append(requirement)
    actions = set()
    for part in tree:
        if not isinstance(part, list) or not part or part[0] != ":action":
            continue
        actions.add(part[1])
        try:
            effect_index = part.index(":effect") + 1
            effect = part[effect_index]
        except (ValueError, IndexError) as error:
            raise ValueError(f"Action {part[1]} has no effect") from error
        toggle = [
            ["when", [_REPLAY_MARKER], ["not", [_REPLAY_MARKER]]],
            ["when", ["not", [_REPLAY_MARKER]], [_REPLAY_MARKER]],
        ]
        part[effect_index] = ["and", *([effect] if effect else []), *toggle]

    def render(node):
        return "(" + " ".join(render(child) for child in node) + ")" if isinstance(node, list) else str(node)

    return render(tree), actions


def _initialize_model(domain: str, problem: str, model_name: str):
    domain, declared_actions = _instrument_domain(domain)
    try:
        task, sas = fast_downward.pddl2sas(domain, problem)
    except Exception as error:
        raise ValueError(f"Unable to translate the {model_name} planning model: {error}") from error

    dynamic_predicates = {
        effect.literal.predicate for action in task.actions for effect in action.effects
    }
    static_facts = [
        {"predicate": fact.predicate, "arguments": list(fact.args), "negated": fact.negated}
        for fact in task.init
        if hasattr(fact, "predicate") and fact.predicate not in dynamic_predicates
        and fact.predicate not in ("=", _REPLAY_MARKER)
    ]
    lib = fast_downward.load_lib()
    try:
        lib.load_sas(sas.encode("utf-8"))
    except Exception as error:
        fast_downward.close_lib(lib)
        raise ValueError(f"Unable to initialize the {model_name} planning model: {error}") from error
    return lib, declared_actions, static_facts


def _positive_fact_keys(facts: list[dict[str, Any]]) -> set[tuple[str, tuple[str, ...]]]:
    return {
        (fact["predicate"], tuple(fact["arguments"]))
        for fact in facts if not fact["negated"]
    }


def _replay_model(
    domain: str, problem: str, actions: list[str], model_name: str,
    expected_steps: list[dict[str, Any]] | None = None,
) -> tuple[list[dict[str, Any]], bool]:
    env = PDDLEnv.__new__(PDDLEnv)
    lib, declared_actions, static_facts = _initialize_model(domain, problem, model_name)
    try:
        steps = []
        for action in actions:
            if model_name == "true" and lib.check_goal():
                break
            step = _trace_model_action(env, lib, action, declared_actions, static_facts)
            steps.append(step)
            if expected_steps is not None:
                expected = expected_steps[len(steps) - 1]
                if (not expected["applicable"] or not step["applicable"]
                        or _positive_fact_keys(expected["post_state"])
                        != _positive_fact_keys(step["post_state"])):
                    return steps, False
            if model_name == "true" and not step["applicable"]:
                break
        return steps, bool(lib.check_goal())
    finally:
        fast_downward.close_lib(lib)


def _replay_worker(connection, domain, problem, actions, model_name, expected_steps, library_path):
    try:
        import resource
        import fast_downward.interface

        fast_downward.interface.DOWNWARD_LIB_PATH = library_path
        resource.setrlimit(resource.RLIMIT_AS, (_REPLAY_MEMORY_BYTES, _REPLAY_MEMORY_BYTES))
        connection.send(("ok", _replay_model(domain, problem, actions, model_name, expected_steps)))
    except Exception as error:
        logging.exception("Failed to replay %s planning model", model_name)
        connection.send(("error", f"{type(error).__name__}: {error}"))
    finally:
        connection.close()


def _run_isolated_replay(
    domain: str, problem: str, actions: list[str], model_name: str,
    expected_steps: list[dict[str, Any]] | None = None,
) -> tuple[list[dict[str, Any]], bool]:
    context = multiprocessing.get_context("spawn")
    receive_connection, send_connection = context.Pipe(duplex=False)
    process = context.Process(
        target=_replay_worker,
        args=(send_connection, domain, problem, actions, model_name, expected_steps,
              _staged_downward_library()[1]),
    )
    process.start()
    send_connection.close()
    try:
        if not receive_connection.poll(_REPLAY_TIMEOUT_SECONDS):
            process.terminate()
            raise TimeoutError(
                f"Replay of the {model_name} planning model exceeded {_REPLAY_TIMEOUT_SECONDS}s"
            )
        status, result = receive_connection.recv()
    except EOFError:
        status, result = "error", "Replay worker exited without a result"
    finally:
        receive_connection.close()
        process.join(timeout=5)
        if process.is_alive():
            process.kill()
            process.join()
    if process.exitcode != 0 or status != "ok":
        raise ValueError(f"Unable to replay the {model_name} planning model: {result}")
    return result


def _trace_model_action(
    env: PDDLEnv, lib: Any, action: str, declared_actions: set[str], static_facts
) -> dict[str, Any]:
    pre_state = _state_facts(env, lib, static_facts)
    available_actions = {
        " ".join(name.lower().split()): operator
        for name, operator in env._get_applicable_actions(lib).items()
    }
    action_operator = available_actions.get(action)
    if action_operator is None:
        return {
            "applicable": False,
            "missing_action": action.split()[0] not in declared_actions,
            "pre_state": pre_state,
            "post_state": _state_facts(env, lib, static_facts),
        }

    env._apply_action(lib, action_operator)
    return {
        "applicable": True,
        "missing_action": False,
        "pre_state": pre_state,
        "post_state": _state_facts(env, lib, static_facts),
    }


def _fact_differences(expected: list[dict[str, Any]], observed: list[dict[str, Any]]) -> dict[str, list[dict[str, Any]]]:
    def key(fact):
        return fact["predicate"], tuple(fact["arguments"]), fact["negated"]

    expected_by_key = {key(fact): fact for fact in expected}
    observed_by_key = {key(fact): fact for fact in observed}
    return {
        "expected_only": [expected_by_key[k] for k in sorted(expected_by_key.keys() - observed_by_key.keys())],
        "observed_only": [observed_by_key[k] for k in sorted(observed_by_key.keys() - expected_by_key.keys())],
    }


def add_state_differences(trace: dict[str, Any]) -> None:
    for step in trace.get("steps", []):
        step["state_differences"] = {
            state: _fact_differences(step["expected"][state], step["observed"][state])
            for state in ("pre_state", "post_state")
        }


def execute_plan_trace(
    true_domain: str, candidate_domain: str, problem: str, plan: str,
    stop_on_deviation: bool = False, candidate_problem: str | None = None,
) -> dict[str, Any]:
    """Replay a grounded plan independently in true and candidate models.

    Each step's ``expected`` trace comes from ``candidate_domain``; ``observed``
    comes from ``true_domain``. The first true-inapplicable action is included,
    but later actions are not executed in the true model. With
    ``stop_on_deviation``, true execution also stops after the first action
    whose positive grounded post-state differs from the predicted post-state.
    Candidate execution is simulated ahead of true execution in this mode.
    States contain Fast Downward's grounded facts and do not include source PDDL.
    """
    actions = _parse_plan(plan)
    candidate_problem = candidate_problem if candidate_problem is not None else problem
    if stop_on_deviation:
        expected_steps, _ = _run_isolated_replay(candidate_domain, candidate_problem, actions, "candidate")
        observed_steps, goal_reached = _run_isolated_replay(
            true_domain, problem, actions, "true", expected_steps
        )
    else:
        observed_steps, goal_reached = _run_isolated_replay(
            true_domain, problem, actions, "true"
        )
        expected_steps, _ = _run_isolated_replay(
            candidate_domain, candidate_problem, actions[:len(observed_steps)], "candidate"
        )
    trace = {
        "steps": [
            {
                "index": index,
                "action": action,
                "expected": expected,
                "observed": observed,
                "observed_applicable": observed["applicable"],
            }
            for index, (action, expected, observed) in enumerate(
                zip(actions, expected_steps, observed_steps)
            )
        ],
        "goal_reached": goal_reached,
    }
    add_state_differences(trace)
    return trace
