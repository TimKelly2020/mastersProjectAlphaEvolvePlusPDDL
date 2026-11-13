"""Checkpointed greedy and population search over true transition evidence."""

import hashlib
import json
import logging
import os
import random
import time
import uuid

from lark.exceptions import LarkError
from pddl.parser.domain import DomainParser

from continual_execution import execute_plan_trace
from continual_learning import (
    INFER_PREDICATES_MESSAGE, MAX_PROMPT_BYTES, SYSTEM_MESSAGE, _compact_trace, _persist, _signature,
    _task_identity, _tuple_tree, save_chats, strip_pddl_comments,
)
from pddl_utils import PDDLObj
from transition_learning import candidate_goal_problem, collect_walks, score_transitions
from utils import careful_extract


def _prompt(template, problem, parent, inspirations, feedback, traces, description, system,
            feedback_mode="trace", errors=None):
    fixed = (
        (f"Domain description:\n{description}\n" if description else "")
        + f"Domain template:\n```pddl\n{template}\n```\n"
        + f"Problem:\n```pddl\n{problem}\n```\n"
        + f"Candidate domain:\n```pddl\n{parent}\n```\n"
        + f"Other candidates:\n{inspirations}\n"
    )
    if errors:
        fixed += ("Previous responses were rejected with these errors; fix them:\n"
                 + "\n".join(f"- {error}" for error in errors) + "\n")
    if feedback_mode == "trace":
        fixed += ("Latest goal-plan failure, JSON:\n"
                  + json.dumps(_compact_trace(traces[-1]) if traces else None, separators=(",", ":"))
                  + "\nTrue transitions and predicted differences, JSON:\n")
    suffix = "\nProduce a complete improved PDDL domain."
    selected = []
    for item in reversed(feedback):
        trial = [item] + selected
        text = fixed + (json.dumps(trial, separators=(",", ":")) if feedback_mode == "trace" else "") + suffix
        if len((system + text).encode("utf-8")) > MAX_PROMPT_BYTES:
            break
        selected = trial
    text = fixed + (json.dumps(selected, separators=(",", ":")) if feedback_mode == "trace" else "") + suffix
    if len((system + text).encode("utf-8")) > MAX_PROMPT_BYTES:
        raise ValueError("Correspondence prompt exceeds the byte budget")
    if feedback and not selected:
        raise ValueError("Most recent correspondence feedback exceeds the byte budget")
    return text


def _goal_attempt(env, true_domain, domain, problem):
    candidate_problem = candidate_goal_problem(domain, problem)
    plan, valid, message = env.search_plan(domain, candidate_problem)
    if not valid:
        return {"plan": None, "valid": False, "message": message, "trace": None}
    if plan is None:
        return {"plan": None, "valid": True, "message": message, "trace": None}
    trace = execute_plan_trace(true_domain, domain, problem, plan, stop_on_deviation=True,
                               candidate_problem=candidate_problem)
    return {"plan": plan, "valid": True, "message": message, "trace": trace}


def _failure_prefix(attempt):
    trace = attempt["trace"]
    if not trace:
        return [], "no_plan" if attempt.get("valid", True) else "planner_rejected"
    steps = trace["steps"]
    prefix = [step["action"] for step in steps]
    if steps and not steps[-1]["observed"]["applicable"]:
        prefix.pop()
    return prefix, "failure" if steps else "empty_plan"


def run_correspondence_task(*, true_domain, template, problem, client, env, search, turns,
                            best_of_n, time_limit_seconds, output_path, seed, resume=False,
                            chat_dir=None, description=None, feedback_mode="trace",
                            infer_predicates=False, walk_strategy="initial", walk_count=2,
                            walk_length=5, heldout_walk_count=2):
    if search not in ("greedy", "evolve"):
        raise ValueError(f"Unknown search procedure: {search}")
    if feedback_mode not in ("trace", "validation"):
        raise ValueError(f"Unknown feedback mode: {feedback_mode}")
    if walk_strategy not in ("initial", "failure_prefix"):
        raise ValueError(f"Unknown exploration strategy: {walk_strategy}")
    if min(turns, best_of_n, walk_count, walk_length, heldout_walk_count) < 1:
        raise ValueError("Search and walk counts must be positive")
    problem = strip_pddl_comments(problem)
    identity = _task_identity(true_domain, template, problem, search, turns, best_of_n, seed,
                              description, feedback_mode, infer_predicates)
    identity.update({"score_mode": "correspondence-v1" if feedback_mode == "trace" else "paired-validation-v1",
                     "walk_strategy": walk_strategy,
                     "walk_count": walk_count, "walk_length": walk_length,
                     "heldout_walk_count": heldout_walk_count})
    expected_signature = _signature(PDDLObj(template, template).domain_pddl)
    system = INFER_PREDICATES_MESSAGE if infer_predicates else SYSTEM_MESSAGE
    rng = random.Random(seed)
    if os.path.exists(output_path):
        if not resume:
            raise FileExistsError(f"Continual task already exists: {output_path}")
        with open(output_path, encoding="utf-8") as file:
            result = json.load(file)
        if result.get("identity") != identity:
            raise ValueError("Checkpoint task or search configuration does not match the requested run")
        if result["status"] in ("goal_reached", "iteration_limit", "time_limit"):
            return result
        rng.setstate(_tuple_tree(result["random_state"]))
        elapsed = result.get("elapsed_seconds", 0.0)
    else:
        result = {
            "status": "in_progress", "search": search,
            "score_mode": "correspondence" if feedback_mode == "trace" else "paired_validation",
            "walk_strategy": walk_strategy, "identity": identity, "candidates": [],
            "traces": [], "evidence": [], "evidence_rounds": [], "goal_reached": False,
            "best_candidate_id": None, "best_domain_pddl": template,
        }
        elapsed = 0.0
    started = time.monotonic()

    def persist():
        result["elapsed_seconds"] = elapsed + time.monotonic() - started
        result["random_state"] = rng.getstate()
        _persist(output_path, result)

    def select_best():
        valid = [item for item in result["candidates"]
                 if item.get("score") is not None and item["status"] != "invalid_domain"]
        if valid:
            best = max(valid, key=lambda item: item["score"])
            result["best_candidate_id"], result["best_domain_pddl"] = best["id"], best["domain_pddl"]
        else:
            result["best_candidate_id"], result["best_domain_pddl"] = None, template

    def add_evidence(attempt):
        prefix, reason = _failure_prefix(attempt)
        if walk_strategy == "initial":
            prefix = []
            reason = "initial"
        round_number = len(result["evidence_rounds"])
        walk_seed = int.from_bytes(hashlib.sha256(
            f"{seed}:training:{round_number}".encode()).digest()[:8], "big")
        transitions = collect_walks(true_domain, problem, prefix, walk_count, walk_length, walk_seed)
        trace = attempt["trace"]
        if trace and trace["steps"]:
            goal_transitions = [
                {"action": step["action"], "pre_state": step["observed"]["pre_state"],
                 "post_state": step["observed"]["post_state"]}
                for step in trace["steps"] if step["observed"]["applicable"]
            ]
            transitions = goal_transitions + transitions
        if not transitions:
            raise ValueError("No true transitions available for correspondence scoring")
        all_evidence = result["evidence"] + transitions
        rescored = {}
        for item in result["candidates"]:
            if "domain_pddl" in item and item.get("score", -1) >= 0:
                rescored[item["id"]] = score_transitions(item["domain_pddl"], problem, all_evidence)
        result["evidence"] = all_evidence
        result["evidence_rounds"].append({"prefix": prefix, "start_reason": reason,
                                          "walk_seed": walk_seed, "count": len(transitions)})
        for item in result["candidates"]:
            if item["id"] in rescored:
                scoring = rescored[item["id"]]
                item.update({"score": scoring["score"], "applicability": scoring["applicability"],
                             "feedback": scoring["transitions"], "evidence_revision": round_number + 1})
        select_best()

    persist()
    for iteration in range(1, turns + 1) if result["status"] != "finalizing" else ():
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
            parent_code = parent["domain_pddl"] if parent else template
            inspiration_text = "\n".join(item["domain_pddl"] for item in inspirations)
            feedback = (parent.get("feedback", []) if parent else
                        population[-1].get("feedback", []) if population else [])
            prompt = _prompt(template, problem, parent_code, inspiration_text, feedback,
                             result["traces"], description, system, feedback_mode)
            conversation, _ = client.make_new_chat(system_message=system)
            try:
                _, response, _ = client.complete_one_chat(conversation, prompt, temp=0.7)
            except Exception:
                if chat_dir:
                    save_chats(client, chat_dir)
                persist()
                raise
            if chat_dir:
                save_chats(client, chat_dir)
            candidate = {"id": str(uuid.uuid4()), "parent_id": parent["id"] if parent else None,
                         "iteration": iteration, "sample": sample,
                         "inspiration_ids": [item["id"] for item in inspirations]}
            try:
                pddl = careful_extract(response, lang="pddl")
                signature = _signature(DomainParser()(pddl))
                if (signature != expected_signature if not infer_predicates else
                        signature[:1] + signature[2:] != expected_signature[:1] + expected_signature[2:]):
                    raise ValueError("Domain vocabulary or action signatures differ from the template")
            except (ValueError, TypeError, LarkError) as error:
                candidate.update({"status": "invalid_domain", "error": str(error), "score": -1.0})
                result["candidates"].append(candidate)
                result["traces"].append({"candidate_id": candidate["id"], "error": str(error)})
                persist()
                continue
            candidate["domain_pddl"] = pddl
            if feedback_mode == "validation":
                candidate_problem = candidate_goal_problem(pddl, problem)
                plan, valid, message = env.search_plan(pddl, candidate_problem)
                if plan is None:
                    candidate.update({"status": "no_plan" if valid else "invalid_domain",
                                      "error": message, "score": -0.5 if valid else -1.0})
                else:
                    reached, validation_message = env.validate_plan(true_domain, problem, plan)
                    if validation_message == "Unknown error.":
                        raise RuntimeError("VAL returned unrecognized output during plan validation")
                    candidate.update({"status": "goal_reached" if reached else "evaluated",
                                      "score": 1.0 if reached else 0.0, "plan": plan})
                    if reached:
                        result.update({"goal_reached": True, "status": "finalizing",
                                       "final_status": "goal_reached"})
                result["candidates"].append(candidate)
                select_best()
                persist()
                if result["goal_reached"]:
                    break
                continue
            attempt = None
            if not result["evidence"]:
                attempt = _goal_attempt(env, true_domain, pddl, problem)
                result["traces"].append(
                    dict(attempt["trace"], candidate_id=candidate["id"]) if attempt["trace"] is not None
                    else {"candidate_id": candidate["id"], "error": attempt["message"]}
                )
                if attempt["trace"] and attempt["trace"]["goal_reached"]:
                    candidate.update({"status": "goal_reached", "score": None, "plan": attempt["plan"]})
                    result["candidates"].append(candidate)
                    result.update({"goal_reached": True, "status": "finalizing",
                                   "final_status": "goal_reached",
                                   "best_candidate_id": candidate["id"], "best_domain_pddl": pddl})
                    persist()
                    break
                add_evidence(attempt)
            scoring = score_transitions(pddl, problem, result["evidence"])
            candidate.update({"status": "evaluated", "score": scoring["score"],
                              "applicability": scoring["applicability"], "feedback": scoring["transitions"],
                              "evidence_revision": len(result["evidence_rounds"])})
            result["candidates"].append(candidate)
            select_best()
            if scoring["score"] == 1.0:
                attempt = _goal_attempt(env, true_domain, pddl, problem)
                result["traces"].append(
                    dict(attempt["trace"], candidate_id=candidate["id"]) if attempt["trace"] is not None
                    else {"candidate_id": candidate["id"], "error": attempt["message"]}
                )
                candidate["plan"] = attempt["plan"]
                if attempt["trace"] and attempt["trace"]["goal_reached"]:
                    candidate["status"] = "goal_reached"
                    result.update({"goal_reached": True, "status": "finalizing",
                                   "final_status": "goal_reached",
                                   "best_candidate_id": candidate["id"], "best_domain_pddl": pddl})
                else:
                    add_evidence(attempt)
            persist()
            if result["goal_reached"]:
                break
        if result["status"] != "in_progress":
            break
    if result["status"] != "finalizing":
        result["final_status"] = ("iteration_limit" if result["status"] == "in_progress"
                                  else result["status"])
        result["status"] = "finalizing"
        persist()
    if result["best_candidate_id"] is not None:
        held_seed = int.from_bytes(hashlib.sha256(f"{seed}:heldout".encode()).digest()[:8], "big")
        heldout = collect_walks(true_domain, problem, [], heldout_walk_count, walk_length, held_seed)
        if heldout:
            score = score_transitions(result["best_domain_pddl"], problem, heldout)
            result["heldout_correspondence"] = {
                "score": score["score"], "applicability": score["applicability"],
                "transition_count": len(heldout), "seed": held_seed,
            }
        else:
            result["heldout_correspondence"] = {"status": "unavailable", "reason": "No applicable actions"}
    result["status"] = result.pop("final_status")
    persist()
    logging.info("Correspondence task finished: %s", result["status"])
    return result
