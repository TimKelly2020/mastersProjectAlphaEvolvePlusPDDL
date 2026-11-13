"""Fixed-budget domain search over ordered goals in one evolving true state."""

import hashlib
import json
import logging
import os
import random
import re
import time
import uuid

from lark.exceptions import LarkError
from pddl.parser.domain import DomainParser

from continual_execution import _parse_plan, _run_isolated_replay
from continual_learning import (
    INFER_PREDICATES_MESSAGE, SYSTEM_MESSAGE, _persist, _signature, _task_identity,
    _tuple_tree, save_chats, strip_pddl_comments,
)
from correspondence_search import _failure_prefix, _goal_attempt, _prompt
from pddl_utils import PDDLObj
from transition_learning import candidate_goal_problem, collect_walks, problem_from_state, score_transitions
from utils import careful_extract


def replace_goal(problem, goal):
    match = re.search(r"\(\s*:goal\b", problem, re.IGNORECASE)
    if not match:
        raise ValueError("Problem has no goal")
    depth, end = 1, match.end()
    while depth and end < len(problem):
        depth += (problem[end] == "(") - (problem[end] == ")")
        end += 1
    if depth or not goal.strip().startswith("("):
        raise ValueError("Invalid goal")
    return problem[:match.start()] + f"(:goal {goal})" + problem[end:]


def _seed(seed, purpose, index=0):
    return int.from_bytes(hashlib.sha256(f"{seed}:{purpose}:{index}".encode()).digest()[:8], "big")


def _transition_key(transition):
    def facts(name):
        return frozenset((fact["predicate"], tuple(fact["arguments"]))
                         for fact in transition[name] if not fact["negated"])
    return transition["action"], facts("pre_state"), facts("post_state")


def _unseen_heldout(heldout_sets, evidence, traces):
    observed = {_transition_key(transition) for transition in evidence}
    for trace in traces:
        for step in trace.get("steps", []):
            state = step["observed"]
            if state["applicable"]:
                observed.add(_transition_key({
                    "action": step["action"], "pre_state": state["pre_state"],
                    "post_state": state["post_state"],
                }))
    return [(dataset["problem"], [transition for transition in dataset["transitions"]
                                 if _transition_key(transition) not in observed])
            for dataset in heldout_sets]


def run_sequential_task(*, true_domain, template, problem, goals, client, env, search, turns,
                        best_of_n, time_limit_seconds, output_path, seed, resume=False,
                        chat_dir=None, feedback_mode="trace", walk_strategy="failure_prefix",
                        walk_count=2, walk_length=5, heldout_walk_count=2, infer_predicates=True,
                        heldout_problems=None, description=None):
    if search not in ("greedy", "evolve") or feedback_mode not in ("trace", "validation"):
        raise ValueError("Invalid search or feedback mode")
    if walk_strategy not in ("initial", "failure_prefix"):
        raise ValueError("Invalid walk strategy")
    if not goals or min(turns, best_of_n, walk_count, walk_length, heldout_walk_count) < 1:
        raise ValueError("Goals and search/walk counts must be nonempty and positive")
    problem = strip_pddl_comments(problem)
    problem = replace_goal(problem, goals[0])
    identity = _task_identity(true_domain, template, problem, search, turns, best_of_n, seed,
                              description, feedback_mode, infer_predicates)
    identity.update({"mode": "sequential-v3", "goals": goals, "walk_strategy": walk_strategy,
                     "walk_count": walk_count, "walk_length": walk_length,
                     "heldout_walk_count": heldout_walk_count,
                     "heldout_problems": [hashlib.sha256(text.encode()).hexdigest()
                                          for text in (heldout_problems or [problem])]})
    signature = _signature(PDDLObj(template, template).domain_pddl)
    system = INFER_PREDICATES_MESSAGE if infer_predicates else SYSTEM_MESSAGE
    rng = random.Random(seed)
    if os.path.exists(output_path):
        if not resume:
            raise FileExistsError(output_path)
        with open(output_path, encoding="utf-8") as file:
            result = json.load(file)
        if result.get("identity") != identity:
            raise ValueError("Sequential checkpoint configuration mismatch")
        if result["status"] in ("iteration_limit", "time_limit"):
            return result
        rng.setstate(_tuple_tree(result["random_state"]))
        elapsed = result.get("elapsed_seconds", 0.0)
        result["elapsed_time_incomplete"] = True
    else:
        held_seed = _seed(seed, "heldout")
        heldout = []
        for index, held_problem in enumerate(heldout_problems or [problem]):
            held_problem = strip_pddl_comments(held_problem)
            transitions = collect_walks(true_domain, held_problem, [], heldout_walk_count,
                                        walk_length, _seed(seed, "heldout", index))
            if not transitions:
                raise ValueError(f"Held-out transition set {index} is empty")
            heldout.append({"problem": held_problem, "transitions": transitions})
        result = {
            "identity": identity, "status": "in_progress", "search": search,
            "score_mode": "sequential_correspondence" if feedback_mode == "trace" else "sequential_validation",
            "goal_index": 0, "goals_completed": [], "goal_reached": False,
            "current_problem": problem, "last_goal_problem": None,
            "candidates": [], "traces": [], "evidence": [], "evidence_rounds": [],
            "heldout_sets": heldout, "heldout_seed": held_seed,
            "best_candidate_id": None, "best_domain_pddl": template,
        }
        elapsed = 0.0
    started = time.monotonic()

    def persist():
        result["elapsed_seconds"] = elapsed + time.monotonic() - started
        result["random_state"] = rng.getstate()
        programs = [item for item in result["candidates"] if "domain_pddl" in item]
        normalized = {" ".join(item["domain_pddl"].lower().split()) for item in programs}
        parent_counts = {}
        for item in programs:
            if item["parent_id"] is not None:
                parent_counts[item["parent_id"]] = parent_counts.get(item["parent_id"], 0) + 1
        result["population_metrics"] = {
            "candidate_count": len(programs), "unique_texts": len(normalized),
            "unique_fraction": len(normalized) / len(programs) if programs else None,
            "parent_selection_counts": parent_counts,
            "inspiration_selections": sum(len(item["inspiration_ids"]) for item in programs),
        }
        _persist(output_path, result)

    def select_best():
        population = [item for item in result["candidates"]
                      if item.get("score") is not None and item["status"] != "invalid_domain"]
        if population:
            best = max(population, key=lambda item: item["score"])
            result["best_candidate_id"] = best["id"]
            result["best_domain_pddl"] = best["domain_pddl"]
        else:
            result["best_candidate_id"] = None
            result["best_domain_pddl"] = template

    def assess_validation(domain, target_problem):
        candidate_problem = candidate_goal_problem(domain, target_problem)
        plan, valid, message = env.search_plan(domain, candidate_problem)
        if plan is None:
            return {"plan": None, "valid": valid, "message": message,
                    "trace": None, "goal_reached": False, "true_steps": []}
        steps, reached = _run_isolated_replay(true_domain, target_problem, _parse_plan(plan), "true")
        return {"plan": plan, "valid": valid, "message": message, "trace": None,
                "goal_reached": reached, "true_steps": steps}

    def heldout_score(domain):
        comparisons = []
        datasets = _unseen_heldout(result["heldout_sets"], result["evidence"], result["traces"])
        for held_problem, transitions in datasets:
            if not transitions:
                continue
            comparisons.extend(score_transitions(
                domain, held_problem, transitions)["transitions"])
        if not comparisons:
            raise ValueError("No held-out transitions remain after excluding observed training transitions")
        action_scores = {}
        for entry in comparisons:
            action_scores.setdefault(entry["action"].split()[0], []).append(entry)
        return {
            "score": sum(item["score"] for item in comparisons) / len(comparisons),
            "applicability": sum(item["applicable"] for item in comparisons) / len(comparisons),
            "transition_count": len(comparisons), "problem_count": sum(bool(items) for _, items in datasets),
            "excluded_observed_count": sum(len(dataset["transitions"]) for dataset in result["heldout_sets"])
                                       - sum(len(items) for _, items in datasets),
            "per_action": {action: {
                "score": sum(entry["score"] for entry in entries) / len(entries),
                "applicability": sum(entry["applicable"] for entry in entries) / len(entries),
                "count": len(entries),
            } for action, entries in sorted(action_scores.items())},
            "seed": result["heldout_seed"],
        }

    def assess(domain, target_problem):
        if feedback_mode == "validation":
            return assess_validation(domain, target_problem)
        attempt = _goal_attempt(env, true_domain, domain, target_problem)
        trace = attempt["trace"]
        attempt["goal_reached"] = bool(trace and trace["goal_reached"])
        attempt["true_steps"] = [step["observed"] for step in trace["steps"]] if trace else []
        return attempt

    def add_evidence(attempt, target_problem):
        prefix, reason = _failure_prefix(attempt)
        if walk_strategy == "initial":
            prefix, reason = [], "initial"
        revision = len(result["evidence_rounds"])
        walk_seed = _seed(seed, "training", revision)
        transitions = collect_walks(true_domain, target_problem, prefix, walk_count, walk_length, walk_seed)
        trace = attempt["trace"]
        if trace:
            transitions = [
                {"action": step["action"], "pre_state": step["observed"]["pre_state"],
                 "post_state": step["observed"]["post_state"]}
                for step in trace["steps"] if step["observed"]["applicable"]
            ] + transitions
        if not transitions:
            raise ValueError("No true transitions available for search")
        all_evidence = result["evidence"] + transitions
        rescored = {}
        for item in result["candidates"]:
            if item.get("score") is not None and item["status"] != "invalid_domain":
                rescored[item["id"]] = score_transitions(item["domain_pddl"], problem, all_evidence)
        result["evidence"] = all_evidence
        result["evidence_rounds"].append({"prefix": prefix, "reason": reason, "seed": walk_seed,
                                          "count": len(transitions), "goal_index": result["goal_index"]})
        for item in result["candidates"]:
            if item["id"] in rescored:
                scoring = rescored[item["id"]]
                item.update({"score": scoring["score"], "applicability": scoring["applicability"],
                             "feedback": scoring["transitions"], "evidence_revision": revision + 1})
                item.setdefault("score_history", []).append(
                    {"score": scoring["score"], "evidence_revision": revision + 1,
                     "goal_index": result["goal_index"]})
        select_best()

    persist()
    for iteration in range(1, turns + 1):
        if result.get("turn_number") != iteration:
            result["turn_number"] = iteration
            result["turn_parent_id"] = result["best_candidate_id"]
            persist()
        for sample in range(1, best_of_n + 1):
            if result["candidates"] and (iteration, sample) <= (
                    result["candidates"][-1]["iteration"], result["candidates"][-1]["sample"]):
                continue
            if time_limit_seconds is not None and elapsed + time.monotonic() - started >= time_limit_seconds:
                result["status"] = "time_limit"
                break
            population = [item for item in result["candidates"]
                          if item.get("score") is not None and item["status"] != "invalid_domain"]
            if search == "greedy":
                parent = next((item for item in population if item["id"] == result["turn_parent_id"]), None)
                inspirations = []
            elif population:
                ranked = sorted(population, key=lambda item: item["score"], reverse=True)
                parent = rng.choice(ranked[:max(1, (len(ranked) + 1) // 2)])
                others = [item for item in population if item["id"] != parent["id"]]
                inspirations = rng.sample(others, min(3, len(others)))
            else:
                parent, inspirations = None, []
            target_problem = (result["current_problem"] if result["goal_index"] < len(goals)
                              else result["last_goal_problem"])
            feedback = parent.get("feedback", []) if parent and feedback_mode == "trace" else []
            errors = [c["error"][:400] for c in result["candidates"]
                      if c.get("status") == "invalid_domain" and c.get("error")][-2:]
            prompt = _prompt(template, target_problem, parent["domain_pddl"] if parent else template,
                             "\n".join(item["domain_pddl"] for item in inspirations),
                             feedback, result["traces"], description, system, feedback_mode,
                             errors=errors)
            conversation, _ = client.make_new_chat(system_message=system)
            try:
                _, response, _ = client.complete_one_chat(conversation, prompt, temp=0.7)
            finally:
                if chat_dir:
                    save_chats(client, chat_dir)
            item = {"id": str(uuid.uuid4()), "parent_id": parent["id"] if parent else None,
                    "inspiration_ids": [p["id"] for p in inspirations],
                    "iteration": iteration, "sample": sample,
                    "goal_index_at_start": result["goal_index"]}
            try:
                pddl = PDDLObj.maybe_add_dummy_predicate(careful_extract(response, lang="pddl"))
                actual = _signature(DomainParser()(pddl))
                if (actual != signature if not infer_predicates else
                        actual[:1] + actual[2:] != signature[:1] + signature[2:]):
                    raise ValueError("Domain vocabulary or action signatures differ from the template")
            except (ValueError, TypeError, LarkError) as error:
                item.update({"status": "invalid_domain", "score": -1.0, "error": str(error)})
                result["candidates"].append(item)
                persist()
                continue
            item["domain_pddl"] = pddl
            pre_scoring = None
            pre_revision = len(result["evidence_rounds"])
            if feedback_mode == "trace" and result["evidence"]:
                scoring = score_transitions(pddl, problem, result["evidence"])
                pre_scoring = scoring
                if scoring["score"] < 1.0:
                    item.update({"score": scoring["score"], "applicability": scoring["applicability"],
                                 "feedback": scoring["transitions"],
                                 "evidence_revision": len(result["evidence_rounds"]),
                                 "status": "evaluated", "plan": None,
                                 "score_at_evaluation": scoring["score"]})
                    item["score_history"] = [{
                        "score": item["score"], "goal_index": result["goal_index"],
                        "evidence_revision": item["evidence_revision"],
                    }]
                    result["candidates"].append(item)
                    select_best()
                    persist()
                    continue
            while True:
                target_problem = (result["current_problem"] if result["goal_index"] < len(goals)
                                  else result["last_goal_problem"])
                attempt = assess(pddl, target_problem)
                if feedback_mode == "trace":
                    trace = attempt["trace"]
                    result["traces"].append(dict(trace, candidate_id=item["id"]) if trace is not None
                                            else {"candidate_id": item["id"], "error": attempt["message"]})
                if not attempt["valid"]:
                    if feedback_mode == "trace":
                        add_evidence(attempt, target_problem)
                    item.update({"status": "invalid_domain", "score": -1.0,
                                 "error": attempt["message"]})
                    break
                if result["goal_index"] >= len(goals) or not attempt["goal_reached"]:
                    if feedback_mode == "trace" and not attempt["goal_reached"]:
                        add_evidence(attempt, target_problem)
                    break
                evaluation = heldout_score(pddl)
                result["goals_completed"].append({
                    "goal_index": result["goal_index"], "candidate_id": item["id"],
                    "iteration": iteration, "sample": sample, "plan": attempt["plan"],
                    "correspondence": evaluation["score"], "applicability": evaluation["applicability"],
                    "heldout_transition_count": evaluation["transition_count"],
                    "heldout_excluded_observed_count": evaluation["excluded_observed_count"],
                    "heldout_per_action": evaluation["per_action"],
                })
                result["last_goal_problem"] = target_problem
                steps = attempt["true_steps"]
                next_problem = (problem_from_state(target_problem, steps[-1]["post_state"])
                                if steps else target_problem)
                result["goal_index"] += 1
                if result["goal_index"] < len(goals):
                    result["current_problem"] = replace_goal(next_problem, goals[result["goal_index"]])
                    if feedback_mode == "validation":
                        rescored = {}
                        for previous in result["candidates"]:
                            if previous.get("score") is not None and previous["status"] != "invalid_domain":
                                check = assess_validation(previous["domain_pddl"], result["current_problem"])
                                rescored[previous["id"]] = (1.0 if check["goal_reached"] else
                                                            0.0 if check["plan"] is not None else -0.5)
                        for previous in result["candidates"]:
                            if previous["id"] in rescored:
                                previous["score"] = rescored[previous["id"]]
                                previous.setdefault("score_history", []).append(
                                    {"score": previous["score"], "goal_index": result["goal_index"]})
                        select_best()
                else:
                    result["current_problem"] = next_problem
                    result["goal_reached"] = True
            if item.get("status") == "invalid_domain":
                result["candidates"].append(item)
                persist()
                continue
            if feedback_mode == "trace" and result["evidence"]:
                scoring = (pre_scoring if pre_scoring is not None
                           and pre_revision == len(result["evidence_rounds"])
                           else score_transitions(pddl, problem, result["evidence"]))
                item.update({"score": scoring["score"], "applicability": scoring["applicability"],
                             "feedback": scoring["transitions"],
                             "evidence_revision": len(result["evidence_rounds"])})
            else:
                item["score"] = (1.0 if attempt["goal_reached"] else
                                 0.0 if attempt["plan"] is not None else -0.5)
            item["status"] = "evaluated"
            item["plan"] = attempt["plan"]
            item["score_at_evaluation"] = item["score"]
            item.setdefault("score_history", []).append({
                "score": item["score"], "goal_index": result["goal_index"],
                "evidence_revision": item.get("evidence_revision"),
            })
            result["candidates"].append(item)
            select_best()
            persist()
        if result["status"] == "time_limit":
            break
    if result["status"] != "time_limit":
        result["status"] = "iteration_limit"
    if result["best_candidate_id"]:
        result["heldout_correspondence"] = heldout_score(result["best_domain_pddl"])
    persist()
    logging.info("Sequential task finished: %s", result["status"])
    return result
