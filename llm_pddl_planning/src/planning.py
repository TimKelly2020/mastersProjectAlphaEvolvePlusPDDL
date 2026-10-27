# Copyright (c) 2024-present, Royal Bank of Canada.
# All rights reserved.
#
# This source code is licensed under the license found in the
# LICENSE file in the root directory of this source tree.
#

import asyncio
from concurrent.futures import ThreadPoolExecutor
import yaml
import tempfile
import os
import re
import logging

from openevolve.evaluation_result import EvaluationResult

from typing import Any, List, Dict, Callable, Union, Optional

from ml_collections import ConfigDict

from domains import Domain, PDDLEnv
from evaluation import PlanningEvaluator, PlanRatings
from gpt_client import GPTClient
from pddl_utils import PDDLObj
from utils import wrap_code, mean, harmonic_mean
import prompts
from dataclasses import dataclass
import logging
import time
from openevolve import run_evolution
from problem_domain_translation import careful_extract
import progress

@dataclass
class PlanningStrategy:
    turns: int = 5
    best_of_n: int = 1
    rw_feedback: bool = True
    bi_rw_feedback: bool = True


STOCHASTIC_TEMPERATURE = 0.7
DETERMINISTIC_TEMPERATURE = 0.0

SYSTEM_MESSAGE = """You are a helpful assistant, skilled in producing Planning Domain Definition Language (PDDL) code of environments.
You are only allowed to modify the PDDL code using the following three python function interfaces:

```python
add_or_update_predicates(predicates: List[str])
add_or_update_constants(constants: List[str])
modify_action(action_name: str, new_preconditions: List[str], new_effects: List[str])
```
"""

# Async operation defaults
DEFAULT_ASYNC_TIMEOUT_S = 1800.0  # 30 minutes
DEFAULT_ASYNC_RETRIES = 2


async def run_with_timeout_and_retry(
    coro_or_factory,
    operation_name: str,
    timeout_s: float = DEFAULT_ASYNC_TIMEOUT_S,
    retries: int = DEFAULT_ASYNC_RETRIES
):
    """Run an async operation with timeout and retry logic.

    Accepts either a coroutine or a zero-argument callable returning a fresh
    coroutine. A factory is required when retries > 1, because a coroutine
    that has already been awaited (e.g. cancelled by a timeout) cannot be
    awaited again (RuntimeError: cannot reuse already awaited coroutine).
    """
    last_error: Exception = Exception(f"Unexpected: no error in retries for {operation_name}")
    
    for attempt in range(1, retries + 1):
        try:
            coro = coro_or_factory() if callable(coro_or_factory) else coro_or_factory
            return await asyncio.wait_for(coro, timeout=timeout_s)
        except asyncio.TimeoutError as e:
            last_error = e
            logging.warning(
                "[%s] timed out (attempt %s/%s) after %.1fs. Retrying...",
                operation_name,
                attempt,
                retries,
                timeout_s,
            )
            if attempt < retries:
                await asyncio.sleep(0.5)
        except Exception as e:
            last_error = e
            logging.exception(
                "[%s] failed (attempt %s/%s).",
                operation_name,
                attempt,
                retries,
            )
            raise
    
    # All retries exhausted
    logging.error(
        "[%s] exhausted all %s retries. Final error: %s",
        operation_name,
        retries,
        last_error,
    )
    raise last_error


def evaluate_planning_on_problem_candidates(
        problem_translation_candidates: List[str],
        context_domain: Domain,
        target_domain: Domain,
        gpt_client: GPTClient,
        pddl_env: PDDLEnv,
        planning_strategy: PlanningStrategy,
        task_index: int,
        exp_flags: ConfigDict,
        time_limit_seconds: int | None = None,
        search_procedure: str = "greedy"
):
    all_ratings = []
    best_best_rating = float('-inf')
    # Initialize with first candidate as default, or empty string if no candidates
    return_params = (float('-inf'), "", problem_translation_candidates[0] if problem_translation_candidates else "")
    all_aux = {'problem_candidates_aux': [], 'best_candidate_idx': -1}
    for i, candidate in enumerate(problem_translation_candidates):
        logging.info(f"Evaluating candidate {i + 1}/{len(problem_translation_candidates)}")
        progress.update(candidate=f"{i + 1}/{len(problem_translation_candidates)}")
        best_rating, best_generated_pddl, aux = evaluate_action_level_planning(
            context_domain=context_domain,
            target_domain=target_domain,
            target_gen_problem_pddl=candidate,
            gpt_client=gpt_client,
            pddl_env=pddl_env,
            planning_strategy=planning_strategy,
            task_index=task_index,
            exp_flags=exp_flags,
            time_limit_seconds=time_limit_seconds,
            search_procedure=search_procedure
        )
        aux['gen_problem_pddl'] = candidate
        logging.info(f"Best rating for candidate {i + 1}/{len(problem_translation_candidates)}: {best_rating}")
        logging.info(f"Candidate {i + 1}/{len(problem_translation_candidates)}: {candidate}")
        logging.info(
            f"Best generated PDDL for candidate {i + 1}/{len(problem_translation_candidates)}: {best_generated_pddl}")
        if best_rating > best_best_rating:
            best_best_rating = best_rating
            return_params = (best_rating, best_generated_pddl, candidate)
            all_aux['best_candidate_idx'] = i

        all_aux['problem_candidates_aux'].append(aux)
        all_ratings.append(best_rating)
        if best_rating == PlanRatings.SOLUTION_FOUND:
            logging.info(f"Solution found for candidate {i + 1}/{len(problem_translation_candidates)}")
            logging.info(f"Stopping early since a solution was found.")
            progress.event(f"candidate {i + 1}/{len(problem_translation_candidates)} · solution found")
            break
    return all_ratings, return_params, all_aux

async def greedy_search_async(
    turns: int, 
    time_limit_seconds: int | None, 
    start_time: float, 
    conv_id: str, 
    user_input: str,
    gpt_client: GPTClient, 
    planning_evaluator: PlanningEvaluator, 
    pddl_obj: PDDLObj, 
    planning_strategy: PlanningStrategy,
    best_rating: float,
    target_domain_template_pddl: str,
    state: dict | None = None
):
    """Async version of greedy search with timeout/retry provisions.

    `state` is updated after every turn so the caller can recover the best
    result found so far if the search is cancelled (e.g. by a timeout).
    """
    if state is None:
        state = {}
    best_generated_pddl = None
    best_conv_id = None
    step = 0
    for step in range(1, turns + 1):
        state['step'] = step
        logging.info(f"[greedy_search] Starting turn {step}/{turns}")
        progress.update(turn=f"{step}/{turns}", phase="awaiting LLM")
        old_conv_id = conv_id
        try:
            new_conv_id, planning_evaluation, response_aux = await _get_best_of_n_responses_async(
                gpt_client, 
                planning_evaluator, 
                pddl_obj, 
                conv_id, 
                user_input, 
                planning_strategy.best_of_n
            )
            if new_conv_id is not None:
                conv_id = new_conv_id
        except Exception as e:
            logging.error(f"[greedy_search] Turn {step} failed: {e}. Returning best found so far.")
            return best_rating, best_generated_pddl, best_conv_id, step
        if planning_evaluation is None:
            logging.error("[greedy_search] Turn %s returned no evaluation. Returning best found so far.", step)
            return best_rating, best_generated_pddl, best_conv_id, step
        pddl_obj = planning_evaluation.new_pddl_obj
        new_domain_pddl = pddl_obj.to_str()
        err_msg = planning_evaluation.error_msg
        rating = planning_evaluation.rating

        if err_msg is not None and len(err_msg) > 0:
            maybe_error = f"The environment returned the following error:\n\n{err_msg}\n\n"
        else:
            maybe_error = ""
        logging.info(f"[greedy_search] Turn {step} rating: {rating}")
        is_new_best = rating > best_rating
        if is_new_best:
            best_rating = rating
            best_generated_pddl = new_domain_pddl
            best_conv_id = conv_id
            state.update(best_rating=best_rating, best_pddl=best_generated_pddl,
                         best_conv_id=best_conv_id, step=step)
            logging.info(f"[greedy_search] New best rating: {best_rating}")
        progress.event(
            f"turn {step}/{turns} · rating {rating:.3f} · best {best_rating:.3f}"
            + (" · new best" if is_new_best else "")
        )
        if best_rating == PlanRatings.SOLUTION_FOUND:
            logging.info(f"[greedy_search] Solution found at turn {step}")
            progress.event(f"solution found at turn {step}/{turns}")
            return best_rating, best_generated_pddl, best_conv_id, step
        user_input = f"Incorrect. {maybe_error} Please reason about the issue with your generated code. The current domain pddl is as follows:\n\n{wrap_code(new_domain_pddl, lang='pddl')}\n\nIn your response, please generate a new code to fix the issue."
    
    return best_rating, best_generated_pddl, best_conv_id, step


def greedy_search(
    turns: int, 
    time_limit_seconds: int | None, 
    start_time: float, 
    conv_id: str, 
    user_input: str,
    gpt_client: GPTClient, 
    planning_evaluator: PlanningEvaluator, 
    pddl_obj: PDDLObj, 
    planning_strategy: PlanningStrategy,
    best_rating: float,
    target_domain_template_pddl: str
):
    """Synchronous wrapper for greedy_search_async.

    On timeout or failure, returns the best result found so far instead of
    raising, so that the run still produces its summary logs.
    """
    state: dict = {}
    try:
        return asyncio.run(
            run_with_timeout_and_retry(
                lambda: greedy_search_async(
                    turns, time_limit_seconds, start_time, conv_id, user_input,
                    gpt_client, planning_evaluator, pddl_obj, planning_strategy,
                    best_rating, target_domain_template_pddl, state
                ),
                operation_name="greedy_search",
                timeout_s=time_limit_seconds if time_limit_seconds is not None else 900,
                retries=1
            )
        )
    except Exception as e:
        logging.error("[greedy_search] aborted (%s: %s). Returning best found so far.", type(e).__name__, e)
        return (
            state.get('best_rating', best_rating),
            state.get('best_pddl'),
            state.get('best_conv_id'),
            state.get('step', 0),
        )

def make_evolve_config(
    turns: int,
    best_of_n: int,
    user_input: str, 
    gpt_client: GPTClient, 
    target_domain_template_pddl: str
):    

    default_config_path = "openevolve/configs/default_config.yaml"
    with open(default_config_path, 'r') as f:
        config_data = yaml.safe_load(f)

    config_data['prompt']['system_message'] = user_input
    config_data['prompt']['target_domain_template_pddl'] = target_domain_template_pddl
    config_data['func_based_evolution'] = True
    config_data['diff_based_evolution'] = False
    config_data['log_level'] = 'WARNING'
    config_data['max_iterations'] = turns * best_of_n
    # Fewer parallel evaluations: each evaluation spawns FD planner subprocesses
    # plus up to 10 random-walk workers, so 4 in parallel multiplies CPU/memory
    # pressure when candidates are pathological.
    config_data['evaluator']['parallel_evaluations'] = 2
    # The inner evaluation (rate_domain) has its own timeout/retry budget
    # (DEFAULT_ASYNC_TIMEOUT_S per attempt, DEFAULT_ASYNC_RETRIES attempts).
    # Give the OpenEvolve evaluator a timeout that exceeds that budget, so it
    # does not abandon the evaluation while the inner logic is still running
    # (the sync evaluator runs in a worker thread and cannot be cancelled).
    config_data['evaluator']['timeout'] = int(
        DEFAULT_ASYNC_TIMEOUT_S * DEFAULT_ASYNC_RETRIES + 60
    )
    config_data['llm']['models'] = [
        {"name": gpt_client.config.model_name, "weight": 1.0}
    ]
    config_data['llm']['evaluator_models'] = [
        {"name": gpt_client.config.model_name, "weight": 1.0}
    ] 
    # Follow the client's endpoint so evolve uses the same server as greedy
    # (the yaml default is hard-coded to DeepSeek).
    base_url_fn = getattr(gpt_client, '_get_effective_base_url', None)
    base_url = base_url_fn(gpt_client.config.base_url) if base_url_fn else None
    if base_url:
        config_data['llm']['api_base'] = base_url

    temp_config = tempfile.NamedTemporaryFile(mode='w', suffix='.yaml', delete=False)
    yaml.dump(config_data, temp_config, default_flow_style=False)
    temp_config.close()
    
    return temp_config.name

def _clean_evolve_markers(code_str: str) -> str:
    """Remove any lines containing # markers (including EVOLVE-BLOCK markers)"""
    lines = code_str.split('\n')
    cleaned_lines = [line for line in lines if '#' not in line and line.strip()]
    return '\n'.join(cleaned_lines)

def evolution_search(
    turns: int,
    time_limit_seconds: int | None,
    start_time: float,
    conv_id: str,
    user_input: str,
    gpt_client: GPTClient,
    planning_evaluator: PlanningEvaluator,
    pddl_obj: PDDLObj,
    planning_strategy: PlanningStrategy,
    best_rating: float,
    target_domain_template_pddl: str
):
    config_path = make_evolve_config(turns, planning_strategy.best_of_n, user_input, gpt_client, target_domain_template_pddl)

    eval_state = {'n': 0, 'best': float('-inf'), 'max': turns * planning_strategy.best_of_n}

    def evaluator_fn(code_pth: str) -> Union[Dict[str, Any], EvaluationResult]:
        logging.info(f"[evolution_search] Evaluating candidate: {code_pth}")
        eval_state['n'] += 1
        progress.update(turn=f"iter {eval_state['n']}/{eval_state['max']}", phase="evaluating")
        with open(code_pth, 'r') as f:
            code_str = f.read()
        
        code_str = _clean_evolve_markers(code_str)
        extracted_pddl = careful_extract(code_str, lang='pddl')

        pddl_obj = PDDLObj.from_pddl_str(extracted_pddl, target_domain_template_pddl)
        
        try:
            planning_evaluation = asyncio.run(
                run_with_timeout_and_retry(
                    lambda: planning_evaluator.rate_domain(pddl_obj),
                    operation_name="evolution_evaluator",
                    timeout_s=DEFAULT_ASYNC_TIMEOUT_S
                )
            )
        except Exception as e:
            logging.error(f"[evolution_search] Evaluation failed: {e}")
            # Return low score on failure
            return EvaluationResult(
                metrics={"combined_score": float('-inf')},
                artifacts={"error_feedback": f"Evaluation failed: {str(e)}"}
            )

        pddl_obj = planning_evaluation.new_pddl_obj
        new_domain_pddl = pddl_obj.to_str()
        err_msg = planning_evaluation.error_msg
        rating = planning_evaluation.rating

        if rating != float('-inf') and rating > eval_state['best']:
            eval_state['best'] = rating
            progress.event(f"iter {eval_state['n']}/{eval_state['max']} · new best {rating:.3f}")
            progress.update(best=f"{rating:.3f}")

        # Create artifacts from error message
        if err_msg is not None and len(err_msg) > 0:
            maybe_error = f"The environment returned the following error:\n\n{err_msg}\n\n"
        else:
            maybe_error = ""
        user_input = f"Incorrect. {maybe_error} Please reason about the issue with your generated code. The current domain pddl is as follows:\n\n{wrap_code(new_domain_pddl, lang='pddl')}\n\nIn your response, please generate new code to fix the issue."
        artifacts = {}
        if err_msg:
            artifacts["error_feedback"] = user_input
        
        # Return EvaluationResult with both metrics and artifacts
        return EvaluationResult(
            metrics={"combined_score": rating},
            artifacts=artifacts
        )
    
    initial_program_cleaned = _clean_evolve_markers(pddl_obj.to_str())
        
    result = run_evolution(
        initial_program=initial_program_cleaned,
        evaluator=evaluator_fn,
        iterations=turns,
        config=config_path,
        time_limit_seconds=time_limit_seconds,
        # Stop evolving as soon as a candidate reaches SOLUTION_FOUND
        # (combined_score >= 2.0) instead of burning the full iteration budget.
        target_score=PlanRatings.SOLUTION_FOUND,
    )

    if result.best_score is not None and result.best_score >= PlanRatings.SOLUTION_FOUND:
        logging.info(
            "[evolution_search] Solution found; stopping evolution early (best=%.3f).",
            result.best_score,
        )
        progress.event(f"solution found · stopping evolution early (best {result.best_score:.3f})")

    cleanedBestCode = _clean_evolve_markers(result.best_code)
    # iteration_found on the best program is the iteration at which the best result was found
    iterations_completed = result.best_program.iteration_found if result.best_program is not None else 0

    return result.best_score, cleanedBestCode, "conv_id_placeholder", iterations_completed

def evaluate_action_level_planning(
        context_domain: Domain,
        target_domain: Domain,
        target_gen_problem_pddl: str,
        gpt_client: GPTClient,
        pddl_env: PDDLEnv,
        planning_strategy: PlanningStrategy,
        task_index: int,
        exp_flags: ConfigDict,
        time_limit_seconds: int | None,
        search_procedure: str = "greedy"
):
    target_domain_nl_wrapped = wrap_code(target_domain.get_domain_nl(), lang='markdown')
    target_domain_pddl = target_domain.get_domain_pddl()
    target_domain_template_pddl = target_domain.get_domain_template_pddl()
    target_domain_template_pddl_wrapped = wrap_code(target_domain_template_pddl, lang='pddl')
    target_problem_pddl, _, _ = target_domain.get_task(task_index)
    target_gen_problem_pddl_wrapped = wrap_code(target_gen_problem_pddl, lang='pddl')

    assert context_domain.name == 'blocksworld', "Improved one-shot prompt is only supported for blocksworld."
    if search_procedure == "evolve":
        init_prompt = prompts.EVOLVE_SYSTEM_MESSAGE.format(
            context_domain_name=context_domain.name,
            target_domain_name=target_domain.name,
            context_shot_example=prompts.BLOCKS_WORLD_EXAMPLE,
            target_domain_nl=target_domain_nl_wrapped,
            target_domain_template_pddl=target_domain_template_pddl_wrapped,
            target_problem_pddl=target_gen_problem_pddl_wrapped
        )
    else: 
        init_prompt = prompts.ONE_SHOT_INIT_PROMPT_TEMPLATE.format(
            context_domain_name=context_domain.name,
            target_domain_name=target_domain.name,
            context_shot_example=prompts.BLOCKS_WORLD_EXAMPLE,
            target_domain_nl=target_domain_nl_wrapped,
            target_domain_template_pddl=target_domain_template_pddl_wrapped,
            target_problem_pddl=target_gen_problem_pddl_wrapped
        )

    pddl_obj = PDDLObj.from_pddl_str(target_domain_template_pddl, domain_pddl_template=target_domain_template_pddl)
    # Traces accumulate across turns, candidates, and tasks of a run; the
    # store lives in the run's experiment folder (set by main.py).
    if not exp_flags.get('trace_store_path', ''):
        trace_dir = exp_flags.get('run_exp_dir', os.getcwd())
        exp_flags['trace_store_path'] = os.path.join(trace_dir, 'trace_store.json')
    planning_evaluator = PlanningEvaluator(
        pddl_env, target_domain_pddl, target_problem_pddl, target_gen_problem_pddl,
        planning_strategy.rw_feedback, target_domain.get_domain_predicate_descriptor(),
        exp_flags=exp_flags, bi_rw_feedback=planning_strategy.bi_rw_feedback
    )
    turns = planning_strategy.turns
    best_rating, best_generated_pddl, best_conv_id = float('-inf'), "", ""
    aux = {}
    conv_id, _ = gpt_client.make_new_chat(system_message=SYSTEM_MESSAGE)
    user_input = init_prompt
    start_time = time.time()  # start timer for optional time limit
    turns_taken = 0
    if search_procedure == "greedy":
        best_rating, best_generated_pddl, best_conv_id, turns_taken = greedy_search(
            turns,
            time_limit_seconds,
            start_time,
            conv_id,
            user_input,
            gpt_client,
            planning_evaluator,
            pddl_obj,
            planning_strategy,
            best_rating,
            target_domain_template_pddl
        )
    elif search_procedure == "evolve":
        best_rating, best_generated_pddl, best_conv_id, turns_taken = evolution_search(
            turns,
            time_limit_seconds,
            start_time,
            conv_id,
            user_input,
            gpt_client,
            planning_evaluator,
            pddl_obj,
            planning_strategy,
            best_rating,
            target_domain_template_pddl
        )

    if not best_generated_pddl:
        # No turn produced a result; fall back to the template so scoring and summary logging still work.
        best_generated_pddl = target_domain_template_pddl
        best_conv_id = best_conv_id or ""
    aux.update({
        "best_conv_id": best_conv_id,
        "best_rating": best_rating,
        "best_generated_domain_pddl": best_generated_pddl,
        "turns_taken": turns_taken,
    })
    logging.info(f"Best rating: {best_rating} with conversation id: {best_conv_id}")
    return best_rating, best_generated_pddl, aux

def evaluate_all_tasks(
        pddl_env: PDDLEnv,
        target_domain_pddl: str,
        target_domain_problem_pddls: List[str],
        target_gen_domain_pddl: str,
        target_gen_problem_pddls: List[str],
        exp_flags: ConfigDict,
):
    args = (
        pddl_env, target_domain_pddl, target_domain_problem_pddls, target_gen_domain_pddl, target_gen_problem_pddls,
        exp_flags
    )
    return _evaluate_all_tasks_plan_gen(*args), evaluate_all_tasks_random_walk(*args)

def _evaluate_all_tasks_plan_gen(
        pddl_env: PDDLEnv,
        target_domain_pddl: str,
        target_domain_problem_pddls: List[str],
        target_gen_domain_pddl: str,
        target_gen_problem_pddls: List[str],
        exp_flags: ConfigDict,
):
    assert len(target_domain_problem_pddls) == len(target_gen_problem_pddls)
    n_valids = 0
    for t_gen_p, t_gt_p in zip(target_gen_problem_pddls, target_domain_problem_pddls):
        gen_plan, is_domain_valid, error_msg = pddl_env.search_plan(target_gen_domain_pddl, t_gen_p)
        if gen_plan is not None:
            is_plan_valid, _ = pddl_env.validate_plan(target_domain_pddl, t_gt_p, gen_plan)
            if is_plan_valid:
                n_valids += 1
    return n_valids / len(target_domain_problem_pddls)


async def evaluate_all_tasks_random_walk_async(
        pddl_env: PDDLEnv,
        target_domain_pddl: str,
        target_domain_problem_pddls: List[str],
        target_gen_domain_pddl: str,
        target_gen_problem_pddls: List[str],
        exp_flags: ConfigDict,
):
    """Async version of evaluate_all_tasks_random_walk with timeout/retry provisions."""
    assert len(target_domain_problem_pddls) == len(target_gen_problem_pddls)
    t_to_gen_scores, gen_to_t_score = [], []
    dummy_pred_desc = """def describe_predicate(*args, **kwargs): return ("", "")"""
    
    total = len(target_gen_problem_pddls)
    # Tasks are independent and walks spend their time in planner/validator
    # subprocesses, so score them concurrently. The default thread pool
    # (cpu+4) would throttle this, so give it more room.
    parallel_tasks = max(1, min(total, int(exp_flags.get('rw_parallel_tasks', 5))))
    asyncio.get_running_loop().set_default_executor(
        ThreadPoolExecutor(max_workers=max(32, parallel_tasks * 8))
    )
    task_flags = ConfigDict(exp_flags.to_dict())
    task_flags.random_walk_batch_size = int(
        exp_flags.get('random_walk_batch_size', exp_flags.get('rw_final_batch_size', 10))
    )
    sem = asyncio.Semaphore(parallel_tasks)
    done = {'n': 0}
    progress.update(candidate=None, turn=None, traces=None, best=None, phase=f"final scoring · 0/{total} tasks")

    async def score_task(idx, t_gen_p, t_gt_p):
        async with sem:
            logging.info(f"[evaluate_all_tasks_random_walk] Task {idx}/{total}")
            task_evaluator = PlanningEvaluator(
                env=pddl_env, target_domain_pddl=target_domain_pddl, target_problem_pddl=t_gt_p,
                target_gen_problem_pddl=t_gen_p, rw_feedback=True, predicate_descriptor_py=dummy_pred_desc,
                exp_flags=task_flags, bi_rw_feedback=True,
            )
            try:
                _, t_to_gen_frac, gen_to_t_frac = await run_with_timeout_and_retry(
                    lambda: task_evaluator.evaluate_generated_domain_with_random_walks(target_gen_domain_pddl),
                    operation_name=f"evaluate_all_tasks_random_walk_task_{idx}",
                    timeout_s=DEFAULT_ASYNC_TIMEOUT_S * 2  # Longer timeout for full evaluation
                )
            except Exception as e:
                logging.error(f"[evaluate_all_tasks_random_walk] Task {idx} failed: {e}. Using score 0.0")
                t_to_gen_frac, gen_to_t_frac = 0.0, 0.0
            done['n'] += 1
            progress.update(phase=f"final scoring · {done['n']}/{total} tasks")
            return t_to_gen_frac, gen_to_t_frac

    results = await asyncio.gather(*[
        score_task(i, g, t) for i, (g, t) in enumerate(zip(target_gen_problem_pddls, target_domain_problem_pddls), start=1)
    ])
    t_to_gen_scores = [r[0] for r in results]
    gen_to_t_score = [r[1] for r in results]

    t_to_gen_frac = mean(t_to_gen_scores)
    gen_to_t_frac = mean(gen_to_t_score)
    final_score = harmonic_mean(t_to_gen_frac, gen_to_t_frac)
    logging.info(f"[evaluate_all_tasks_random_walk] Final score: {final_score}")

    return final_score, t_to_gen_frac, gen_to_t_frac


def evaluate_all_tasks_random_walk(
        pddl_env: PDDLEnv,
        target_domain_pddl: str,
        target_domain_problem_pddls: List[str],
        target_gen_domain_pddl: str,
        target_gen_problem_pddls: List[str],
        exp_flags: ConfigDict,
):
    """Synchronous wrapper for evaluate_all_tasks_random_walk_async."""
    return asyncio.run(evaluate_all_tasks_random_walk_async(
        pddl_env, target_domain_pddl, target_domain_problem_pddls,
        target_gen_domain_pddl, target_gen_problem_pddls, exp_flags
    ))


async def _get_best_of_n_responses_async(gpt_client, planning_evaluator, pddl_obj, conv_id, user_input, n_completions):
    """Async version of _get_best_of_n_responses with timeout/retry provisions."""
    if n_completions == 1:
        best_conv_id, gpt_output, _ = gpt_client.complete_one_chat(conv_id, user_input)
        try:
            planning_evaluation = await planning_evaluator.rate_domain_modification(pddl_obj, gpt_output)
        except Exception as e:
            logging.error(f"[_get_best_of_n_responses] Single evaluation failed: {e}")
            raise
        if not planning_evaluation:
            raise RuntimeError("Failed to generate valid planning evaluation")
        return conv_id, planning_evaluation, {"all_conv_ids": [best_conv_id],
                                             "all_ratings": [planning_evaluation.rating]}
    else:
        conv_ids, gpt_outputs, _ = gpt_client.complete_n_chats(
            conv_id, user_input, n_completions, temp=STOCHASTIC_TEMPERATURE
        )
        all_evaluations = []
        best_evaluation = None
        best_conv_id = None
        for i in range(n_completions):
            gpt_output = gpt_outputs[i]
            planning_evaluation = await planning_evaluator.rate_domain_modification(
                pddl_obj, gpt_output
            )
            all_evaluations.append(planning_evaluation)
            logging.info(f"Rating for completion {i}: {planning_evaluation.rating}")
            if best_evaluation is None or planning_evaluation.rating > best_evaluation.rating:
                best_evaluation = planning_evaluation
                best_conv_id = conv_ids[i]
        return best_conv_id, best_evaluation, {"all_conv_ids": conv_ids,
                                               "all_ratings": [e.rating for e in all_evaluations]}


def _get_best_of_n_responses(gpt_client, planning_evaluator, pddl_obj, conv_id, user_input, n_completions):
    """Synchronous wrapper for _get_best_of_n_responses_async."""
    return asyncio.run(_get_best_of_n_responses_async(
        gpt_client, planning_evaluator, pddl_obj, conv_id, user_input, n_completions
    ))
