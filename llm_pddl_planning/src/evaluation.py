# Copyright (c) 2024-present, Royal Bank of Canada.
# All rights reserved.
#
# This source code is licensed under the license found in the
# LICENSE file in the root directory of this source tree.
#

import threading
import asyncio
import logging
from dataclasses import dataclass
from typing import Any, Union

from ml_collections import config_dict
from tqdm import tqdm

from domains import PDDLEnv
import error_messages
from pddl_utils import PDDLObj, get_problem_object_domain_constant_collisions
from utils import extract_code, harmonic_mean, careful_extract


class PlanRatings:
    EMPTY_CODE = -5.0
    INVALID_MODIFICATION = -4.0
    # -3.0 <= rating <= -2.0  # ratio of empty effects
    INVALID_DOMAIN = -2.0  # e.g., undefined predicates
    NO_PLAN = -1.0  # e.g., disconnected initial state and goal state
    # 0.0 <= rating <= 1.0: ratio of random walks that are executable
    SOLUTION_FOUND = 2.0


@dataclass
class PlanningEvaluation:
    rating: float
    error_msg: Union[str, None]
    new_pddl_obj: PDDLObj
    solution_found: bool = False


class PlanningEvaluator:
    def __init__(
            self, env: PDDLEnv, target_domain_pddl: str, target_problem_pddl: str, target_gen_problem_pddl: str,
            rw_feedback: bool, predicate_descriptor_py: str, exp_flags: config_dict.ConfigDict,
            bi_rw_feedback: bool = True,
    ):
        self.env = env
        self.rw_feedback = rw_feedback
        self.bi_rw_feedback = bi_rw_feedback
        self.target_domain_pddl = target_domain_pddl
        self.target_problem_pddl = target_problem_pddl
        self.target_gen_problem_pddl = target_gen_problem_pddl
        self.exp_flags = exp_flags
        # Keep the descriptor source code (not the exec'd function) so it stays
        # picklable and can be rebuilt inside spawned worker processes.
        self.predicate_descriptor_py = predicate_descriptor_py
        self.random_walk_batch_size = self._get_int_flag('random_walk_batch_size', 5)
        self.random_walk_count = self._get_int_flag('random_walk_count', 100)
        if self.random_walk_batch_size < 1 or self.random_walk_count < 2:
            raise ValueError("Random walk batch size must be positive and count must be at least 2")
        if bi_rw_feedback and self.random_walk_count % 2:
            raise ValueError("Bidirectional random walk count must be even")
        self.random_walk_task_timeout_s = self._get_float_flag('random_walk_task_timeout_s', 90.0)
        self.random_walk_batch_timeout_s = self._get_float_flag('random_walk_batch_timeout_s', 600.0)
        self.random_walk_heartbeat_s = self._get_float_flag('random_walk_heartbeat_s', 30.0)
        self.random_walk_debug = self._get_bool_flag('random_walk_debug', False)
        # A walk that times out once indicates a pathological domain that will not
        # recover on retry, so a single attempt is enough.
        self.random_walk_task_retries = self._get_int_flag('random_walk_task_retries', 1)

    def _get_int_flag(self, key: str, default: int) -> int:
        value: Any = self.exp_flags.get(key, default)
        try:
            return int(value)
        except (TypeError, ValueError):
            logging.warning("Invalid int flag '%s'=%r. Falling back to %s.", key, value, default)
            return default

    def _get_float_flag(self, key: str, default: float) -> float:
        value: Any = self.exp_flags.get(key, default)
        try:
            return float(value)
        except (TypeError, ValueError):
            logging.warning("Invalid float flag '%s'=%r. Falling back to %s.", key, value, default)
            return default

    def _get_bool_flag(self, key: str, default: bool) -> bool:
        value: Any = self.exp_flags.get(key, default)
        if isinstance(value, str):
            return value.strip().lower() in {'1', 'true', 'yes', 'on'}
        return bool(value)

    def _log_random_walk_debug(self, msg: str):
        if self.random_walk_debug:
            logging.info(msg)

    async def _run_to_thread_with_timeout(self, fn, *args, walk_idx: int, step_name: str, worker_timeout_s=None, **kwargs):
        """Run a blocking function with per-attempt timeout and retry logic.

        worker_timeout_s overrides self.random_walk_task_timeout_s for this call
        (used to make feedback extraction on pathological domains fail faster).
        """
        timeout_s = worker_timeout_s if worker_timeout_s is not None else self.random_walk_task_timeout_s
        last_error: Exception = Exception(f"Unexpected: no error in retries for walk {walk_idx}")
        for attempt in range(1, self.random_walk_task_retries + 1):
            try:
                return await asyncio.wait_for(
                    asyncio.to_thread(fn, *args, **kwargs),
                    timeout=timeout_s,
                )
            except asyncio.TimeoutError as e:
                last_error = e
                logging.warning(
                    "Random walk %s timed out in %s (attempt %s/%s) after %.1fs. Retrying...",
                    walk_idx,
                    step_name,
                    attempt,
                    self.random_walk_task_retries,
                    timeout_s,
                )
                # Small delay before retry to avoid immediate re-timeout
                if attempt < self.random_walk_task_retries:
                    await asyncio.sleep(0.1)
            except Exception as e:
                last_error = e
                logging.exception(
                    "Random walk %s failed during %s (attempt %s/%s).",
                    walk_idx,
                    step_name,
                    attempt,
                    self.random_walk_task_retries,
                )
                raise
        
        # All retries exhausted
        logging.error(
            "Random walk %s exhausted all %s retries for %s. Final error: %s",
            walk_idx,
            self.random_walk_task_retries,
            step_name,
            last_error,
        )
        raise last_error

    async def _heartbeat_logger(self, label: str, progress: dict, total: int, stop_event: asyncio.Event):
        while not stop_event.is_set():
            try:
                await asyncio.wait_for(stop_event.wait(), timeout=self.random_walk_heartbeat_s)
            except asyncio.TimeoutError:
                pending_tasks = sum(1 for t in asyncio.all_tasks() if not t.done())

    async def rate_domain_modification(self, cur_pddl_obj: PDDLObj, gpt_output: str) -> PlanningEvaluation:
        new_pddl_obj = cur_pddl_obj.copy_object()
        func_modification, err_msg = self._try_extracting_python_code(gpt_output)
        if err_msg is not None:
            return PlanningEvaluation(rating=PlanRatings.EMPTY_CODE, error_msg=err_msg, new_pddl_obj=new_pddl_obj)
        error_msg = new_pddl_obj.modify_domain(func_modification)
        if error_msg is not None:
            return PlanningEvaluation(
                rating=PlanRatings.INVALID_MODIFICATION, error_msg=error_msg, new_pddl_obj=new_pddl_obj
            )
        return await self.rate_domain(new_pddl_obj)

    async def rate_domain(self, pddl_obj) -> PlanningEvaluation:
        err_msg, n_empty_effect_actions = pddl_obj.sanity_check_domain()
        gen_pddl_str = pddl_obj.to_str()
        if err_msg is not None:
            logging.debug("Sanity check failed")

            rating = PlanRatings.INVALID_DOMAIN - n_empty_effect_actions / gen_pddl_str.count(':action')   # simple heuristic to differentiate based on number of empty effect actions

            return PlanningEvaluation(rating, error_msg=err_msg, new_pddl_obj=pddl_obj)
        
        is_plan_valid, err_msg, aux_test = await self._test_generated_pddl(
            gen_pddl_str, 
            rw_feedback=self.rw_feedback
        )

        if aux_test.get('domain_problem_constant_object_collisions'):
            return PlanningEvaluation(
                rating=PlanRatings.INVALID_DOMAIN,
                error_msg=err_msg,
                new_pddl_obj=pddl_obj,
            )


        rw_rating, _, _ = await self.evaluate_generated_domain_with_random_walks(gen_pddl_str)
        if is_plan_valid and abs(rw_rating - 1.0) < 1e-6:
            return PlanningEvaluation(
                rating=PlanRatings.SOLUTION_FOUND, 
                error_msg=None, 
                new_pddl_obj=pddl_obj, 
                solution_found=True
            )

        return PlanningEvaluation(rw_rating, err_msg, pddl_obj)

    def _try_extracting_python_code(self, gpt_output: str):
        code_lang = 'python'
        try:
            generated_code = careful_extract(gpt_output, lang=code_lang)
            err_msg = None
        except ValueError:
            logging.warning(f"Could not extract {code_lang} code from the GPT response:\n{gpt_output}")
            err_msg = "Your response does not contain any modification code."
            generated_code = ""
        return generated_code, err_msg

    async def _test_generated_pddl(
            self, domain_gen_pddl, rw_feedback
    ):
        # generate a plan from generated pddl
        aux: dict[str, Any] = {'all_plans': []}
        collisions = get_problem_object_domain_constant_collisions(
            self.target_gen_problem_pddl,
            domain_gen_pddl,
        )
        if collisions:
            collision_list = ", ".join(collisions)
            msg = (
                "Generated domain is invalid for this problem: domain constants overlap with problem objects: "
                f"{collision_list}.\n"
                "Required fix: remove these names from domain (:constants), keep them as problem (:objects), "
                "and use action parameters instead of introducing instance-specific constants."
            )
            aux['domain_problem_constant_object_collisions'] = collisions
            logging.info(
                "Rejected generated domain before planning due to constant/object collisions: %s",
                collision_list,
            )
            return False, msg, aux

        gen_plan, is_domain_valid, error_msg = self.env.search_plan(domain_gen_pddl, self.target_gen_problem_pddl)
        aux['all_plans'].append(self.env.plan_to_str(gen_plan))
        if gen_plan is None:
            if is_domain_valid and rw_feedback:
                # Feedback extraction on a domain the planner could not solve is
                # prone to hanging (pathological grounding), so run it with shorter
                # worker timeouts and bail out after a single failed batch, falling
                # back to the planner's message if we can't extract a counterexample.
                try:
                    return False, await self._get_random_walk_feedback(
                        domain_gen_pddl,
                        worker_timeout_s=60.0,
                        max_consecutive_batch_failures=1,
                    ), aux
                except Exception as feedback_error:
                    logging.warning(
                        "Random-walk feedback extraction failed (%s); falling back to planner error message.",
                        feedback_error,
                    )
                    return False, error_msg, aux
            else:
                logging.info("Issue with generating a plan." + error_msg)
                return False, error_msg, aux

        # validate the plan
        is_plan_valid, _ = self.env.validate_plan(self.target_domain_pddl, self.target_problem_pddl, gen_plan)
        if not is_plan_valid:
            logging.info("Plan generated, but it is not valid.")
        else:
            logging.info("Plan generated and it is valid.")
            aux['plan'] = self.env.plan_to_str(gen_plan)
            aux['gen_domain_pddl'] = domain_gen_pddl
        return is_plan_valid, None, aux

    async def _get_random_walk_feedback_async(self, domain_gen_pddl: str, i: int, max_steps: int, worker_timeout_s=None):
        """Helper method to process a single random walk iteration asynchronously."""
        target_to_gen_turn = self._is_target_to_gen_turn(i)
        self._log_random_walk_debug(
            f"[rw_feedback walk={i}] start target_to_gen={target_to_gen_turn} max_steps={max_steps}"
        )

        try:
            if target_to_gen_turn:
                random_walk_plan, state_descs = await self._run_to_thread_with_timeout(
                    self.env.get_random_walk_plan,
                    self.target_domain_pddl,
                    self.target_problem_pddl,
                    predicate_descriptor_py=self.predicate_descriptor_py,
                    max_steps=max_steps,
                    walk_idx=i,
                    step_name='target_to_gen.get_random_walk_plan',
                    worker_timeout_s=worker_timeout_s,
                )
                is_executable, exec_feedback = await self._run_to_thread_with_timeout(
                    self.env.get_plan_execution_feedback,
                    domain_gen_pddl,
                    self.target_gen_problem_pddl,
                    random_walk_plan,
                    state_descs,
                    predicate_descriptor_py=None,
                    walk_idx=i,
                    step_name='target_to_gen.get_plan_execution_feedback',
                    worker_timeout_s=worker_timeout_s,
                )
                error_prefix = error_messages.RANDOM_WALK_TARGET_TO_GEN_DESC
            else:
                random_walk_plan, _ = await self._run_to_thread_with_timeout(
                    self.env.get_random_walk_plan,
                    domain_gen_pddl,
                    self.target_gen_problem_pddl,
                    predicate_descriptor_py=None,
                    max_steps=max_steps,
                    walk_idx=i,
                    step_name='gen_to_target.get_random_walk_plan',
                    worker_timeout_s=worker_timeout_s,
                )
                if len(random_walk_plan) == 0:
                    exec_feedback = error_messages.NO_EXECUTABLE_INITIAL_ACTION
                    # logging.info("[rw_feedback walk=%s] %s", i, exec_feedback)
                    return None, exec_feedback, True  # is_executable=None, feedback, early_return
                is_executable, exec_feedback = await self._run_to_thread_with_timeout(
                    self.env.get_plan_execution_feedback,
                    self.target_domain_pddl,
                    self.target_problem_pddl,
                    random_walk_plan,
                    state_descs=None,
                    predicate_descriptor_py=self.predicate_descriptor_py,
                    walk_idx=i,
                    step_name='gen_to_target.get_plan_execution_feedback',
                    worker_timeout_s=worker_timeout_s,
                )
                error_prefix = error_messages.RANDOM_WALK_GEN_TO_TARGET_DESC

            feedback = error_prefix + exec_feedback if not is_executable else None
            self._log_random_walk_debug(f"[rw_feedback walk={i}] completed executable={is_executable}")
            return is_executable, feedback, False
        except Exception:
            logging.exception(
                "[rw_feedback walk=%s] failed (target_to_gen=%s, max_steps=%s).",
                i,
                target_to_gen_turn,
                max_steps,
            )
            raise

    async def _get_random_walk_feedback(self, domain_gen_pddl: str, worker_timeout_s=None, max_consecutive_batch_failures: int = 3):
        max_steps = 5
        max_random_walk_tries = 100
        batch_size = self.random_walk_batch_size
        consecutive_batch_failures = 0

        # Create tasks in batches and run them sequentially
        results = []
        progress = {'completed': 0}
        stop_event = asyncio.Event()
        heartbeat_task = asyncio.create_task(
            self._heartbeat_logger('random_walk_feedback', progress, max_random_walk_tries, stop_event)
        )

        try:
            for batch_idx, batch_start in enumerate(range(1, max_random_walk_tries + 1, batch_size), start=1):
                batch_end = min(batch_start + batch_size, max_random_walk_tries + 1)
                self._log_random_walk_debug(
                    f"[random_walk_feedback] starting batch={batch_idx} range=[{batch_start},{batch_end - 1}]"
                )
                tasks = [
                    asyncio.create_task(
                        self._get_random_walk_feedback_async(
                            domain_gen_pddl, i, max_steps + ((i - 1) // 5) * 2, worker_timeout_s=worker_timeout_s
                        )
                    )
                    for i in range(batch_start, batch_end)
                ]
                try:
                    batch_results = await asyncio.wait_for(
                        asyncio.gather(*tasks),
                        timeout=self.random_walk_batch_timeout_s,
                    )
                except Exception:
                    consecutive_batch_failures += 1
                    logging.exception(
                        "[random_walk_feedback] batch=%s failed (%s consecutive); cancelling pending tasks.",
                        batch_idx,
                        consecutive_batch_failures,
                    )
                    for task in tasks:
                        task.cancel()
                    await asyncio.gather(*tasks, return_exceptions=True)
                    if consecutive_batch_failures >= max_consecutive_batch_failures:
                        raise TimeoutError(
                            f"Random-walk feedback extraction failed: {consecutive_batch_failures} consecutive "
                            f"batch(es) failed; the generated domain is likely pathological (e.g. grounding explosion)."
                        )
                    continue
                consecutive_batch_failures = 0
                results.extend(batch_results)
                progress['completed'] += len(batch_results)
                self._log_random_walk_debug(
                    f"[random_walk_feedback] finished batch={batch_idx} completed={progress['completed']}/{max_random_walk_tries}"
                )
        finally:
            stop_event.set()
            await asyncio.gather(heartbeat_task, return_exceptions=True)

        # Find the first non-executable plan by iteration order
        for i, (is_executable, feedback, early_return) in enumerate(results, start=1):
            if early_return:  # Empty plan case
                return feedback
            
            target_to_gen_turn = self._is_target_to_gen_turn(i)
            current_max_steps = max_steps + ((i - 1) // 5) * 2
            
            if is_executable:
                logging.info(
                    f"Found a random walk (target to gen turn {target_to_gen_turn}) plan and is executable. Skipping this plan."
                )
            else:
                logging.info(
                    f"Found a random walk (target to gen turn {target_to_gen_turn}) plan and is not executable. Using this plan."
                )
                if i % 5 == 0:
                    logging.info(
                        f"Could not find an invalid random walk plan with {current_max_steps - 2} steps. Increased to {current_max_steps}."
                    )
                return feedback
        
        logging.warning("All random walks are executable (probably a dead loop).")
        return None

    async def _evaluate_single_random_walk_async(self, domain_gen_pddl: str, i: int):
        """Helper method to process a single random walk evaluation asynchronously."""
        target_to_gen_turn = self._is_target_to_gen_turn(i)
        self._log_random_walk_debug(f"[rw_eval walk={i}] start target_to_gen={target_to_gen_turn}")

        try:
            if target_to_gen_turn:
                # Count how many target_to_gen iterations have occurred before this one
                t_to_gen_count = sum(1 for j in range(i) if self._is_target_to_gen_turn(j))
                max_steps = (t_to_gen_count % 10) + 1

                random_walk_plan, state_descs = await self._run_to_thread_with_timeout(
                    self.env.get_random_walk_plan,
                    self.target_domain_pddl,
                    self.target_problem_pddl,
                    predicate_descriptor_py=self.predicate_descriptor_py,
                    max_steps=max_steps,
                    walk_idx=i,
                    step_name='rw_eval.target_to_gen.get_random_walk_plan',
                )
                is_executable, _ = await self._run_to_thread_with_timeout(
                    self.env.get_plan_execution_feedback,
                    domain_gen_pddl,
                    self.target_gen_problem_pddl,
                    random_walk_plan,
                    state_descs,
                    predicate_descriptor_py=None,
                    walk_idx=i,
                    step_name='rw_eval.target_to_gen.get_plan_execution_feedback',
                )
                self._log_random_walk_debug(
                    f"[rw_eval walk={i}] completed type=t_to_gen executable={is_executable}"
                )
                return 't_to_gen', is_executable, False
            else:
                # Count how many gen_to_t iterations have occurred before this one
                gen_to_t_count = sum(1 for j in range(i) if not self._is_target_to_gen_turn(j))
                max_steps = (gen_to_t_count % 10) + 1

                random_walk_plan, _ = await self._run_to_thread_with_timeout(
                    self.env.get_random_walk_plan,
                    domain_gen_pddl,
                    self.target_gen_problem_pddl,
                    predicate_descriptor_py=None,
                    max_steps=max_steps,
                    walk_idx=i,
                    step_name='rw_eval.gen_to_target.get_random_walk_plan',
                )
                if len(random_walk_plan) == 0:
                    # logging.info("[rw_eval walk=%s] empty plan returned.", i)
                    return 'empty_plan', None, True
                is_executable, _ = await self._run_to_thread_with_timeout(
                    self.env.get_plan_execution_feedback,
                    self.target_domain_pddl,
                    self.target_problem_pddl,
                    random_walk_plan,
                    state_descs=None,
                    predicate_descriptor_py=self.predicate_descriptor_py,
                    walk_idx=i,
                    step_name='rw_eval.gen_to_target.get_plan_execution_feedback',
                )
                self._log_random_walk_debug(
                    f"[rw_eval walk={i}] completed type=gen_to_t executable={is_executable}"
                )
                return 'gen_to_t', is_executable, False
        except Exception:
            logging.exception("[rw_eval walk=%s] failed.", i)
            raise

    async def evaluate_generated_domain_with_random_walks(
            self, domain_gen_pddl: str, *, require_complete: bool = False
    ):
        gen_plan, is_domain_valid, error_msg = self.env.search_plan(domain_gen_pddl, self.target_gen_problem_pddl)
        if not is_domain_valid:
            if require_complete:
                raise ValueError(f"Random-walk evaluation rejected the candidate domain: {error_msg}")
            return PlanRatings.INVALID_DOMAIN, 0, 0

        # Run random walks in batches with timeout/heartbeat instrumentation.
        batch_size = self.random_walk_batch_size
        total_walks = self.random_walk_count
        max_consecutive_batch_failures = 1
        consecutive_batch_failures = 0
        results = []
        progress = {'completed': 0}
        stop_event = asyncio.Event()
        heartbeat_task = asyncio.create_task(
            self._heartbeat_logger('evaluate_random_walks', progress, total_walks, stop_event)
        )

        try:
            with tqdm(total=total_walks, desc="Random walks", leave=False) as pbar:
                for batch_idx, batch_start in enumerate(range(0, total_walks, batch_size), start=1):
                    batch_end = min(batch_start + batch_size, total_walks)
                    self._log_random_walk_debug(
                        f"[rw_eval] starting batch={batch_idx} range=[{batch_start},{batch_end - 1}]"
                    )
                    tasks = [
                        asyncio.create_task(self._evaluate_single_random_walk_async(domain_gen_pddl, i))
                        for i in range(batch_start, batch_end)
                    ]
                    try:
                        batch_results = await asyncio.wait_for(
                            asyncio.gather(*tasks),
                            timeout=self.random_walk_batch_timeout_s,
                        )
                    except Exception:
                        consecutive_batch_failures += 1
                        logging.exception(
                            "[rw_eval] batch=%s failed (%s consecutive); cancelling pending tasks.",
                            batch_idx,
                            consecutive_batch_failures,
                        )
                        for task in tasks:
                            task.cancel()
                        await asyncio.gather(*tasks, return_exceptions=True)
                        if require_complete:
                            raise
                        if consecutive_batch_failures >= max_consecutive_batch_failures:
                            logging.warning(
                                "[rw_eval] aborting: %s consecutive batch failures; generated domain is likely pathological.",
                                consecutive_batch_failures,
                            )
                            break
                        continue
                    consecutive_batch_failures = 0
                    results.extend(batch_results)
                    progress['completed'] += len(batch_results)
                    pbar.update(len(batch_results))
                    self._log_random_walk_debug(
                        f"[rw_eval] finished batch={batch_idx} completed={progress['completed']}/{total_walks}"
                    )
        finally:
            stop_event.set()
            await asyncio.gather(heartbeat_task, return_exceptions=True)

        # Aggregate results
        exec_cnt, all_cnt = 0, 0
        t_to_gen_exec, gen_to_t_exec = 0, 0
        t_to_gen_all, gen_to_t_all = 0, 0

        for walk_type, is_executable, early_return in results:
            if early_return:  # Empty plan case
                if require_complete:
                    raise ValueError("Random-walk evaluation encountered an empty generated-domain walk")
                return PlanRatings.NO_PLAN, 0, 0

            if walk_type == 't_to_gen':
                t_to_gen_all += 1
                t_to_gen_exec += (is_executable is True)
            else:  # gen_to_t
                gen_to_t_all += 1
                gen_to_t_exec += (is_executable is True)

            all_cnt += 1
            exec_cnt += (is_executable is True)

        if t_to_gen_all == 0 or gen_to_t_all == 0:
            # Not enough walks completed to judge (e.g. pathological domain aborted
            # early). Rate it as having no plan rather than crashing on a division.
            if require_complete:
                raise ValueError(
                    f"Insufficient completed walks: target-to-generated={t_to_gen_all}, "
                    f"generated-to-target={gen_to_t_all}"
                )
            logging.warning(
                "[rw_eval] insufficient completed walks (t_to_gen=%s, gen_to_t=%s); rating as NO_PLAN.",
                t_to_gen_all,
                gen_to_t_all,
            )
            return PlanRatings.NO_PLAN, 0, 0

        total_avg = harmonic_mean(t_to_gen_exec / t_to_gen_all, gen_to_t_exec / gen_to_t_all)
        return total_avg, t_to_gen_exec / t_to_gen_all, gen_to_t_exec / gen_to_t_all

    def _is_target_to_gen_turn(self, idx):  # Generate random walk based on target, test on generated pddl
        if not self.bi_rw_feedback:
            return False
        return idx % 2 == 0

# The following code is for integrating with the OpenEvolve evaluation framework. 
# Class-bound functions are rewritten classlessly to avoid initializing the PlanningEvaluator class within the OpenEvolve contract, which expects a simple function signature for the evaluator.
def try_extracting_python_code(gpt_output: str):
    code_lang = 'python'
    try:
        generated_code = careful_extract(gpt_output, lang=code_lang)
        err_msg = None
    except ValueError:
        logging.warning(f"Could not extract {code_lang} code\n")
        err_msg = "Your response does not contain any modification code."
        generated_code = ""
    return generated_code, err_msg