"""Trace-guided domain learning using a known problem and predicate vocabulary."""

import asyncio
import json
import logging
import os
import hashlib
import random
import time
import uuid

from lark.exceptions import LarkError
from openevolve.config import DatabaseConfig
from openevolve.database import Program, ProgramDatabase
from pddl.parser.domain import DomainParser

from continual_execution import add_state_differences, execute_plan_trace
from evaluation import PlanningEvaluator
from pddl_utils import PDDLObj
from utils import careful_extract


SYSTEM_MESSAGE = (
    "Infer a PDDL domain from the supplied information. Return the complete domain in a "
    "pddl code block. Preserve the domain name, types, constants, predicate "
    "declarations, action names and parameters exactly; change only action "
    "preconditions and effects. Do not invent predicates or actions."
)

INFER_PREDICATES_MESSAGE = (
    "Infer a PDDL domain from the supplied information. Return the complete domain "
    "in a pddl code block. Preserve the domain name, types, constants, action "
    "names and parameters exactly. Infer and declare the predicates needed by "
    "the problem and actions; use the problem's predicate names and types."
)

PROMPT_FORMAT = "compact-traces-v1"
MAX_PROMPT_BYTES = 400_000


def _compact_trace(trace):
    if "steps" not in trace:
        return {"candidate_id": trace["candidate_id"], "error": trace["error"]}
    return {
        "candidate_id": trace["candidate_id"],
        "goal_reached": trace["goal_reached"],
        "steps": [
            {
                "index": step["index"],
                "action": step["action"],
                "expected_applicable": step["expected"]["applicable"],
                "expected_missing_action": step["expected"]["missing_action"],
                "observed_applicable": step["observed"]["applicable"],
                "observed_missing_action": step["observed"]["missing_action"],
                "state_differences": step["state_differences"],
            }
            for step in trace["steps"]
        ],
    }


def _build_prompt(template, problem, parent, inspirations, traces, max_bytes=MAX_PROMPT_BYTES,
                  description=None, feedback_mode="trace", system_message=SYSTEM_MESSAGE):
    prefix = (
        (f"Domain description:\n{description}\n" if description is not None else "")
        +
        f"Domain template:\n```pddl\n{template}\n```\n"
        f"Problem (initial state and goal):\n```pddl\n{problem}\n```\n"
        f"Candidate domain to improve:\n```pddl\n{parent}\n```\n"
        f"Other candidate domains for inspiration:\n{inspirations}\n"
    )
    if feedback_mode == "trace":
        prefix += ("Execution traces from prior attempts (compact JSON; expected_only and "
                   "observed_only compare complete states):\n")
    suffix = "\nProduce a complete improved PDDL domain."
    selected = []

    def render():
        payload = {
            "format": PROMPT_FORMAT,
            "total_traces": len(traces),
            "omitted_oldest_traces": len(traces) - len(selected),
            "traces": selected,
        }
        if feedback_mode == "trace":
            return prefix + json.dumps(payload, ensure_ascii=True, separators=(",", ":")) + suffix
        return prefix + suffix

    def size(prompt):
        return len(system_message.encode("utf-8")) + len(prompt.encode("utf-8"))

    prompt = render()
    if size(prompt) > max_bytes:
        raise ValueError(f"Fixed continual prompt exceeds the {max_bytes}-byte budget")
    for trace in reversed(traces if feedback_mode == "trace" else []):
        selected.insert(0, _compact_trace(trace))
        next_prompt = render()
        if size(next_prompt) > max_bytes:
            selected.pop(0)
            if not selected:
                raise ValueError(f"Most recent compact trace exceeds the {max_bytes}-byte prompt budget")
            break
        prompt = next_prompt
    metadata = {
        "format": PROMPT_FORMAT,
        "max_prompt_bytes": max_bytes,
        "prompt_bytes_including_system": size(prompt),
        "total_traces": len(traces),
        "included_trace_ids": [trace["candidate_id"] for trace in selected],
        "omitted_oldest_traces": len(traces) - len(selected),
    }
    return prompt, metadata


def _signature(domain):
    def parameter_types(terms):
        return tuple(tuple(sorted(term.type_tags)) for term in terms)

    return (
        domain.name,
        frozenset((p.name, parameter_types(p.terms)) for p in domain.predicates),
        frozenset((a.name, parameter_types(a.parameters)) for a in domain.actions),
        frozenset((c.name, tuple(sorted(c.type_tags))) for c in domain.constants),
        tuple(sorted(domain.types.items())),
    )


def build_template(true_domain, domain_template):
    """Insert the true predicate vocabulary into the action-only template."""
    truth = DomainParser()(true_domain)
    template = PDDLObj(domain_template, domain_template)
    template.domain_pddl._predicates = truth.predicates
    result = template.to_str()
    parsed = DomainParser()(result)
    if _signature(parsed)[1] != _signature(truth)[1]:
        raise ValueError("The generated template does not preserve the true predicate signatures")
    return result


def strip_pddl_comments(text):
    return "\n".join(line.split(";", 1)[0] for line in text.splitlines())


def _persist(path, payload):
    temporary = path + ".tmp"
    with open(temporary, "w", encoding="utf-8") as file:
        json.dump(payload, file, indent=2, allow_nan=False)
        file.flush()
        os.fsync(file.fileno())
    os.replace(temporary, path)


def save_chats(client, save_dir):
    os.makedirs(save_dir, exist_ok=True)
    if not hasattr(client, "conv_cache"):
        client.save_chats(save_dir=save_dir)
        return
    for conv_id, chat in client.conv_cache.items():
        path = os.path.join(save_dir, f"chat_{conv_id}.json")
        if not os.path.exists(path):
            _persist(path, chat)


def _database_state(database):
    return {
        "programs": [program.to_dict() for program in database.programs.values()],
        "island_feature_maps": database.island_feature_maps,
        "islands": [sorted(island) for island in database.islands],
        "archive": sorted(database.archive),
        "best_program_id": database.best_program_id,
        "island_best_programs": database.island_best_programs,
        "last_iteration": database.last_iteration,
        "current_island": database.current_island,
        "island_generations": database.island_generations,
        "last_migration_generation": database.last_migration_generation,
        "feature_stats": database._serialize_feature_stats(),
        "diversity_reference_set": database.diversity_reference_set,
    }


def _restore_database(database, state):
    database.programs = {p["id"]: Program.from_dict(p) for p in state["programs"]}
    database.island_feature_maps = state["island_feature_maps"]
    database.islands = [set(island) for island in state["islands"]]
    database.archive = set(state["archive"])
    for key in ("best_program_id", "island_best_programs", "last_iteration",
                "current_island", "island_generations", "last_migration_generation",
                "diversity_reference_set"):
        setattr(database, key, state[key])
    database.feature_stats = database._deserialize_feature_stats(state["feature_stats"])


def _tuple_tree(value):
    return tuple(_tuple_tree(item) for item in value) if isinstance(value, list) else value


def _task_identity(true_domain, template, problem, search, turns, best_of_n, seed,
                   description=None, feedback_mode="trace", infer_predicates=False):
    def digest(value):
        return hashlib.sha256(value.encode("utf-8")).hexdigest()

    identity = {
        "true_domain": digest(true_domain), "template": digest(template),
        "problem": digest(problem), "search": search, "turns": turns,
        "best_of_n": best_of_n, "seed": seed,
    }
    if description is not None or feedback_mode != "trace" or infer_predicates:
        identity.update({"description": digest(description) if description is not None else None,
                         "feedback_mode": feedback_mode, "infer_predicates": infer_predicates})
    return identity


def evaluate_final_random_walks(*, result, true_domain, problem, env, exp_flags, output_path):
    """Assess the selected domain independently of trace-based search."""
    candidate = next(
        (item for item in result["candidates"] if item["id"] == result["best_candidate_id"]),
        None,
    )
    if candidate is None or candidate["status"] == "invalid_domain":
        assessment = {
            "status": "skipped",
            "reason": "No valid generated candidate was selected",
        }
    else:
        started = time.monotonic()
        try:
            # PDDL is case-insensitive, while the random-walk problem parser is not.
            walk_problem = strip_pddl_comments(problem).lower()
            evaluator = PlanningEvaluator(
                env=env,
                target_domain_pddl=true_domain,
                target_problem_pddl=walk_problem,
                target_gen_problem_pddl=walk_problem,
                rw_feedback=True,
                predicate_descriptor_py='def describe_predicate(*args, **kwargs): return ("", "")',
                exp_flags=exp_flags,
                bi_rw_feedback=True,
            )
            score, target_to_generated, generated_to_target = asyncio.run(
                evaluator.evaluate_generated_domain_with_random_walks(
                    result["best_domain_pddl"], require_complete=True
                )
            )
        except Exception as error:
            logging.exception("Final random-walk assessment failed")
            assessment = {
                "status": "failed",
                "error": f"{type(error).__name__}: {error}",
                "elapsed_seconds": time.monotonic() - started,
            }
        else:
            assessment = {
                "status": "completed",
                "rw_score": score,
                "rw_t_to_gen_frac": target_to_generated,
                "rw_gen_to_t_frac": generated_to_target,
                "walk_count": int(exp_flags.get("random_walk_count", 100)),
                "walk_batch_size": int(exp_flags.get("random_walk_batch_size", 5)),
                "elapsed_seconds": time.monotonic() - started,
            }
    result["random_walk_evaluation"] = assessment
    _persist(output_path, result)
    return assessment


def run_task(*, true_domain, template, problem, client, env, search, turns,
             best_of_n, time_limit_seconds, output_path, seed, resume=False, chat_dir=None,
             description=None, feedback_mode="trace", infer_predicates=False):
    """Run bounded attempts, retaining execution traces and candidate history."""
    if search not in ("greedy", "evolve"):
        raise ValueError(f"Unknown search procedure: {search}")
    if turns < 1 or best_of_n < 1:
        raise ValueError("turns and best_of_n must be positive")
    if feedback_mode not in ("trace", "validation"):
        raise ValueError(f"Unknown feedback mode: {feedback_mode}")
    problem = strip_pddl_comments(problem)
    expected_signature = _signature(PDDLObj(template, template).domain_pddl)
    identity = _task_identity(true_domain, template, problem, search, turns, best_of_n, seed,
                              description, feedback_mode, infer_predicates)
    system_message = INFER_PREDICATES_MESSAGE if infer_predicates else SYSTEM_MESSAGE
    database = ProgramDatabase(DatabaseConfig(random_seed=seed)) if search == "evolve" else None
    result = None
    if os.path.exists(output_path):
        if not resume:
            raise FileExistsError(f"Continual task already exists: {output_path}")
        with open(output_path, encoding="utf-8") as file:
            result = json.load(file)
        if result["search"] != search:
            raise ValueError("Checkpoint search procedure does not match the requested run")
        if "identity" in result and result["identity"] != identity:
            raise ValueError("Checkpoint task or search configuration does not match the requested run")
        if result["status"] in ("goal_reached", "iteration_limit", "time_limit"):
            return result
    if result is None:
        initial = Program(id=str(uuid.uuid4()), code=template, metrics={"combined_score": -1.0})
        if database:
            database.add(initial)
        best = initial
        result = {
            "status": "in_progress", "search": search, "traces": [],
            "candidates": [], "goal_reached": False, "identity": identity,
        }
        prior_elapsed = 0.0
    else:
        candidates = result["candidates"]
        state = result.get("checkpoint")
        if state:
            initial = Program.from_dict(state["initial"])
            best = Program.from_dict(state["best"])
            if database:
                _restore_database(database, state["database"])
                random.setstate(_tuple_tree(state["random_state"]))
        else:
            logging.warning("Resuming legacy checkpoint by reconstructing its population; sampling may differ.")
            initial_id = candidates[0]["parent_id"] if candidates else str(uuid.uuid4())
            initial = Program(id=initial_id, code=template, metrics={"combined_score": -1.0})
            best = initial
            programs = {initial.id: initial}
            if database:
                database.add(initial)
            for candidate in candidates:
                if "domain_pddl" not in candidate:
                    continue
                parent = programs.get(candidate["parent_id"])
                if parent is None:
                    raise ValueError("Legacy checkpoint refers to a missing parent candidate")
                program = Program(
                    id=candidate["id"], code=candidate["domain_pddl"],
                    parent_id=parent.id, generation=parent.generation + 1,
                    iteration_found=candidate["iteration"],
                    metrics={"combined_score": candidate["score"]},
                )
                programs[program.id] = program
                if database:
                    database.add(program, iteration=candidate["iteration"])
                if program.metrics["combined_score"] > best.metrics["combined_score"]:
                    best = program
        prior_elapsed = result.get("elapsed_seconds", 0.0)
        if "identity" not in result:
            logging.warning("Legacy checkpoint has no recorded elapsed search time or input fingerprints.")
        result["elapsed_time_incomplete"] = True
        result["identity"] = identity
        result["status"] = "in_progress"
    traces = result["traces"]
    for trace in traces:
        add_state_differences(trace)
    candidates = result["candidates"]
    started = time.monotonic()

    def checkpoint():
        result["elapsed_seconds"] = prior_elapsed + time.monotonic() - started
        result["best_candidate_id"] = best.id
        result["best_domain_pddl"] = best.code
        result["checkpoint"] = {
            "initial": initial.to_dict(), "best": best.to_dict(),
            "database": _database_state(database) if database else None,
            "random_state": random.getstate() if database else None,
        }
        _persist(output_path, result)

    checkpoint()

    for iteration in range(1, turns + 1):
        for sample in range(best_of_n):
            if candidates and (iteration, sample + 1) <= (
                    candidates[-1]["iteration"], candidates[-1]["sample"]):
                continue
            if result["goal_reached"]:
                result["status"] = "goal_reached"
                break
            if time_limit_seconds is not None and prior_elapsed + time.monotonic() - started >= time_limit_seconds:
                result["status"] = "time_limit"
                break
            if database:
                parent, inspirations = database.sample(num_inspirations=3)
            else:
                parent, inspirations = best, []
            inspiration_text = "\n".join(
                f"Candidate {program.id}, score {program.metrics['combined_score']}:\n"
                f"```pddl\n{program.code}\n```"
                for program in inspirations
            )
            prompt, prompt_metadata = _build_prompt(
                template, problem, parent.code, inspiration_text, traces,
                description=description, feedback_mode=feedback_mode,
                system_message=system_message,
            )
            prompt_metadata.update({"iteration": iteration, "sample": sample + 1})
            result.setdefault("prompt_history", []).append(prompt_metadata)
            checkpoint()
            logging.info(
                "Continual prompt format=%s bytes=%s traces=%s omitted=%s",
                prompt_metadata["format"], prompt_metadata["prompt_bytes_including_system"],
                len(prompt_metadata["included_trace_ids"]), prompt_metadata["omitted_oldest_traces"],
            )
            conversation, _ = client.make_new_chat(system_message=system_message)
            try:
                _, response, _ = client.complete_one_chat(conversation, prompt, temp=0.7)
            except Exception:
                if chat_dir:
                    save_chats(client, chat_dir)
                result["status"] = "provider_error"
                checkpoint()
                logging.exception("Continual experiment model request failed")
                raise
            if chat_dir:
                save_chats(client, chat_dir)
            candidate = {
                "id": str(uuid.uuid4()), "parent_id": parent.id,
                "iteration": iteration, "sample": sample + 1,
                "inspiration_ids": [program.id for program in inspirations],
                "prompt_metadata": prompt_metadata,
            }
            try:
                pddl = careful_extract(response, lang="pddl")
                parsed = DomainParser()(pddl)
                signature = _signature(parsed)
                if (signature != expected_signature if not infer_predicates else
                        signature[:1] + signature[2:] != expected_signature[:1] + expected_signature[2:]):
                    raise ValueError("Domain vocabulary or action signatures differ from the template")
            except (ValueError, TypeError, LarkError) as error:
                candidate.update({"status": "invalid_domain", "error": str(error), "score": -1.0})
                candidates.append(candidate)
                traces.append({"candidate_id": candidate["id"], "error": str(error)})
                checkpoint()
                continue

            candidate["domain_pddl"] = pddl
            try:
                plan, valid, message = env.search_plan(pddl, problem)
            except Exception:
                result["status"] = "planner_error"
                checkpoint()
                logging.exception("Continual experiment planner failed")
                raise
            if plan is None:
                candidate.update({"status": "no_plan" if valid else "invalid_domain",
                                  "error": message, "score": -0.5})
                traces.append({"candidate_id": candidate["id"], "error": message})
            elif feedback_mode == "validation":
                goal_reached, validation_message = env.validate_plan(true_domain, problem, plan)
                if validation_message == "Unknown error.":
                    result["status"] = "validation_error"
                    checkpoint()
                    raise RuntimeError("VAL returned unrecognized output during plan validation")
                candidate.update({"status": "goal_reached" if goal_reached else "executed",
                                  "plan": plan, "score": 2.0 if goal_reached else 0.0})
                result["goal_reached"] = goal_reached
            else:
                try:
                    trace = execute_plan_trace(true_domain, pddl, problem, plan)
                except Exception:
                    result["status"] = "execution_error"
                    checkpoint()
                    logging.exception("Continual experiment execution failed")
                    raise
                trace["candidate_id"] = candidate["id"]
                traces.append(trace)
                steps = trace["steps"]
                executed = sum(1 for step in steps if step.get("observed_applicable"))
                score = 2.0 if trace["goal_reached"] else executed / max(len(steps), 1)
                candidate.update({"status": "goal_reached" if trace["goal_reached"] else "executed",
                                  "plan": plan, "score": score})
                result["goal_reached"] = trace["goal_reached"]

            candidates.append(candidate)
            program = Program(
                id=candidate["id"], code=pddl, parent_id=parent.id,
                generation=parent.generation + 1, iteration_found=iteration,
                metrics={"combined_score": candidate["score"]},
            )
            if database:
                database.add(program, iteration=iteration)
            if program.metrics["combined_score"] > best.metrics["combined_score"]:
                best = program
            checkpoint()
            if result["goal_reached"]:
                result["status"] = "goal_reached"
                break
        if result["status"] != "in_progress":
            break
    if result["status"] == "in_progress":
        result["status"] = "goal_reached" if result["goal_reached"] else "iteration_limit"
    checkpoint()
    logging.info("Continual task finished: %s", result["status"])
    return result
