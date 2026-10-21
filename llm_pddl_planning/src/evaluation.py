# Copyright (c) 2024-present, Royal Bank of Canada.
# All rights reserved.
#
# This source code is licensed under the license found in the
# LICENSE file in the root directory of this source tree.
#

import threading
import asyncio
import hashlib
import logging
import os
from dataclasses import dataclass, field
from typing import Any, Dict, List, Optional, Union

from ml_collections import config_dict

from domains import PDDLEnv
import error_messages
from pddl_utils import PDDLObj, get_problem_object_domain_constant_collisions
from predicate_mapping import infer_predicate_mapping
import progress
from trace_store import TraceStore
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
    # Diagnostics populated by the trace-based evaluation (None when the
    # legacy random-walk path was used).
    trace_score: Optional[float] = None
    n_traces: int = 0
    goal_achieved: bool = False
    divergences: List[str] = field(default_factory=list)


@dataclass
class TraceEvalConfig:
    """Tunable parameters of the progressive trace-based evaluation."""

    initial_traces: int = 4
    growth_batch: int = 4
    max_traces: int = 100
    goal_check_every: int = 2
    trace_seed_base: int = 42
    walk_steps: int = 5
    # Longer walks are mixed in as the suite grows, mirroring the escalation
    # of the legacy random-walk procedure.
    walk_steps_growth: int = 1
    growth_pool: int = 4
    # Number of distinct failing-action counterexamples to report at once.
    max_feedback_failures: int = 3
    state_match_threshold: float = 1.0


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
        self.random_walk_task_timeout_s = self._get_float_flag('random_walk_task_timeout_s', 270.0)
        self.random_walk_batch_timeout_s = self._get_float_flag('random_walk_batch_timeout_s', 1800.0)
        self.random_walk_heartbeat_s = self._get_float_flag('random_walk_heartbeat_s', 30.0)
        self.random_walk_debug = self._get_bool_flag('random_walk_debug', False)
        # A walk that times out once indicates a pathological domain that will not
        # recover on retry, so a single attempt is enough.
        self.random_walk_task_retries = self._get_int_flag('random_walk_task_retries', 1)

        # --- Trace-based (regression) evaluation -------------------------
        self.use_trace_eval = self._get_bool_flag('use_trace_eval', True)
        trace_store_path = self.exp_flags.get('trace_store_path', '')
        self.trace_store = TraceStore(trace_store_path or None)
        self.trace_cfg = TraceEvalConfig(
            initial_traces=self._get_int_flag('trace_initial', 4),
            growth_batch=self._get_int_flag('trace_growth_batch', 4),
            max_traces=self._get_int_flag('trace_max', 100),
            goal_check_every=self._get_int_flag('trace_goal_check_every', 2),
            trace_seed_base=self._get_int_flag('trace_seed_base', 42),
            walk_steps=self._get_int_flag('trace_walk_steps', 5),
            growth_pool=self._get_int_flag('trace_growth_pool', 4),
            max_feedback_failures=self._get_int_flag('trace_max_feedback_failures', 3),
        )
        # Cache per generated-domain string: grounding the candidate is the
        # expensive part of replay, and identical strings recur across turns.
        self._predicate_mapping_cache: Dict[str, Dict[str, str]] = {}
        self._trace_eval_count = 0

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

        if self.use_trace_eval:
            return await self._rate_domain_with_traces(
                pddl_obj, gen_pddl_str, is_plan_valid, err_msg, aux_test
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

    # ------------------------------------------------------------------
    # Progressive trace-based evaluation
    # ------------------------------------------------------------------

    def _trace_store_key(self) -> str:
        return TraceStore.make_key('target', self._task_key())

    def _task_key(self) -> str:
        # Stable identity of the ground-truth task across processes; hash() is
        # salted per-process, so use a real digest.
        return hashlib.md5(self.target_problem_pddl.encode('utf-8')).hexdigest()[:12]

    def _get_predicate_mapping(self, gen_pddl_str: str) -> Dict[str, str]:
        if gen_pddl_str not in self._predicate_mapping_cache:
            self._predicate_mapping_cache[gen_pddl_str] = infer_predicate_mapping(
                self.target_domain_pddl,
                gen_pddl_str,
                self.target_problem_pddl,
                self.target_gen_problem_pddl,
            )
        return self._predicate_mapping_cache[gen_pddl_str]

    def _trace_steps_schedule(self, i: int) -> int:
        return self.trace_cfg.walk_steps + (i // 5) * self.trace_cfg.walk_steps_growth

    def _ensure_traces(self, n_desired: int):
        """Grow the trace suite for this task to n_desired traces (cap: max)."""
        key = self._trace_store_key()
        cfg = self.trace_cfg
        n_current = self.trace_store.count(key)
        n_target = min(n_desired, cfg.max_traces)
        if n_current >= n_target:
            return self.trace_store.get_traces(key)
        progress.update(phase=f"capturing traces ({n_current}->{n_target})")
        seeds = [cfg.trace_seed_base + i for i in range(n_current, n_target)]
        from pddl_utils import get_problem_pddl_empty_goal
        empty_goal_problem = get_problem_pddl_empty_goal(self.target_problem_pddl)
        traces = self.env.generate_traces(
            self.target_domain_pddl,
            empty_goal_problem,
            seeds,
            steps_schedule=self._trace_steps_schedule,
            trace_id_fn=lambda s: TraceStore.trace_id_for(key, s),
        )
        for t in traces:
            self.trace_store.add_trace(key, t)
        self.trace_store.save()
        logging.info(
            "[trace_eval] grew trace suite for task from %s to %s traces",
            n_current, self.trace_store.count(key),
        )
        return self.trace_store.get_traces(key)

    async def _replay_traces_async(self, gen_pddl_str: str, traces) -> List[Dict]:
        from pddl_utils import get_problem_pddl_empty_goal
        from utils import safe_function_execute
        empty_goal_gen_problem = get_problem_pddl_empty_goal(self.target_gen_problem_pddl)
        mapping = self._get_predicate_mapping(gen_pddl_str)
        results = []
        for trace in traces:
            # The Fast Downward ctypes library cannot be reloaded twice in one
            # process (segfault on second load_lib), and concurrent loads from
            # threads are unsafe; replay in a fresh worker process per trace.
            replay = await asyncio.wait_for(
                asyncio.to_thread(
                    safe_function_execute,
                    self.env.replay_trace_with_mapping,
                    gen_pddl_str, empty_goal_gen_problem, trace, mapping,
                ),
                timeout=self.random_walk_task_timeout_s,
            )
            if replay is None:
                logging.warning("[trace_eval] replay of %s failed/timed out; skipping.", trace.trace_id)
                continue
            results.append(replay)
        return results

    def _build_batched_feedback(
            self, traces, replays, mapping, limit: int
    ) -> Optional[str]:
        """Up to `limit` counterexamples, deduplicated by failing action schema."""
        seen_schemas = set()
        feedbacks = []
        for trace, replay in zip(traces, replays):
            step = replay["first_divergence_step"]
            if step is None:
                continue
            schema = trace.actions[step].split()[0]
            if schema in seen_schemas:
                continue
            seen_schemas.add(schema)
            fb = self.env.build_trace_failure_feedback(trace, replay, mapping)
            if fb:
                feedbacks.append(fb)
            if len(feedbacks) >= limit:
                break
        if not feedbacks:
            return None
        header = (
            f"{len(feedbacks)} distinct action(s) failed when replaying recorded interactions "
            f"from the true environment against your generated domain:\n\n"
        )
        return header + "\n\n".join(feedbacks)

    async def _rate_domain_with_traces(
            self, pddl_obj, gen_pddl_str: str, is_plan_valid: bool, err_msg, aux_test
    ) -> PlanningEvaluation:
        cfg = self.trace_cfg
        self._trace_eval_count += 1
        goal_achieved = is_plan_valid

        # Periodic goal check: periodically attempt the goal on the generated
        # domain alone; once achieved, stop growing the suite. A solution
        # additionally requires full replication of the trace suite below.
        if not goal_achieved and self._trace_eval_count % cfg.goal_check_every == 0:
            progress.update(phase="goal check")
            goal_achieved, goal_msg = await asyncio.wait_for(
                asyncio.to_thread(
                    self.env.check_goal_on_generated, gen_pddl_str, self.target_gen_problem_pddl
                ),
                timeout=self.random_walk_task_timeout_s,
            )
            if goal_achieved:
                logging.info("[trace_eval] goal achieved on generated domain (planner).")

        n_desired = cfg.initial_traces if goal_achieved else (
            cfg.initial_traces + (self._trace_eval_count - 1) // cfg.growth_pool * cfg.growth_batch
        )
        traces = self._ensure_traces(n_desired)
        if not traces:
            logging.warning("[trace_eval] no traces available; rating as NO_PLAN.")
            return PlanningEvaluation(
                PlanRatings.NO_PLAN,
                "Could not record any environment interactions for evaluation; the "
                "domain may be too pathological to ground. Simplify predicates and "
                "action parameters.",
                pddl_obj,
            )
        progress.update(traces=f"{len(traces)}/{cfg.max_traces}")

        progress.update(phase=f"replaying {len(traces)} traces")
        replays = await self._replay_traces_async(gen_pddl_str, traces)
        if not replays:
            logging.warning("[trace_eval] all replays failed; treating as NO_PLAN.")
            return PlanningEvaluation(PlanRatings.NO_PLAN, err_msg, pddl_obj)
        by_id = {r["trace_id"]: r for r in replays}
        paired = [(t, by_id[t.trace_id]) for t in traces if t.trace_id in by_id]

        exec_fracs, match_fracs = [], []
        for trace, replay in paired:
            n_steps = max(trace.length, 1)
            exec_fracs.append(sum(replay["steps_executable"]) / n_steps)
            # Post-state conformance: only steps up to the first divergence
            # count; a trace replayed to completion without divergence scores 1.
            if replay["first_divergence_step"] is None:
                match_fracs.append(1.0)
            else:
                match_fracs.append(replay["first_divergence_step"] / n_steps)

        mean_exec = sum(exec_fracs) / len(exec_fracs)
        mean_match = sum(match_fracs) / len(match_fracs)
        trace_score = harmonic_mean(mean_exec, mean_match)

        mapping = self._get_predicate_mapping(gen_pddl_str)
        feedback = self._build_batched_feedback(
            [t for t, _ in paired], [r for _, r in paired], mapping, limit=cfg.max_feedback_failures
        )
        divergences = [
            f"{t.trace_id}: step {r['first_divergence_step']}"
            for t, r in paired
            if r["first_divergence_step"] is not None
        ]

        fully_replicated = all(r["fully_replicated"] for _, r in paired)
        if goal_achieved and fully_replicated:
            return PlanningEvaluation(
                rating=PlanRatings.SOLUTION_FOUND,
                error_msg=None,
                new_pddl_obj=pddl_obj,
                solution_found=True,
                trace_score=trace_score,
                n_traces=len(traces),
                goal_achieved=True,
            )

        combined_err = feedback if feedback is not None else err_msg
        return PlanningEvaluation(
            rating=trace_score,
            error_msg=combined_err,
            new_pddl_obj=pddl_obj,
            trace_score=trace_score,
            n_traces=len(traces),
            goal_achieved=goal_achieved,
            divergences=divergences,
        )

    async def _get_trace_feedback(self, domain_gen_pddl: str) -> str:
        """Counterexample feedback for a domain the planner could not solve.

        Replaces the legacy 100-walk counterexample search: replay the
        recorded interaction suite and report the first divergences. If every
        trace replicates, grow the suite once (progressive) and check the new
        traces; if those also pass, the failure is goal reachability, not
        action semantics.
        """
        cfg = self.trace_cfg
        key = self._trace_store_key()
        prev_count = self.trace_store.count(key)
        traces = self._ensure_traces(max(prev_count, cfg.initial_traces))
        if not traces:
            return (
                "The planner could not find a plan on your generated domain, and no "
                "environment interactions could be recorded to diagnose it. Check that "
                "your predicates match the problem instance and that initial actions are "
                "applicable."
            )

        mapping = self._get_predicate_mapping(domain_gen_pddl)
        feedback = await self._replay_and_summarize(domain_gen_pddl, traces, mapping)
        if feedback is not None:
            return feedback

        # All recorded traces replicate but the planner still fails: grow the
        # suite once and check the new traces for a fresh counterexample.
        if self.trace_store.count(key) < cfg.max_traces:
            traces = self._ensure_traces(min(prev_count + cfg.growth_batch, cfg.max_traces))
            new_traces = traces[prev_count:]
            if new_traces:
                feedback = await self._replay_and_summarize(domain_gen_pddl, new_traces, mapping)
                if feedback is not None:
                    return feedback

        return (
            f"The planner could not find a plan on your generated domain, yet it "
            f"correctly reproduces {self.trace_store.count(key)} recorded interaction(s) "
            f"from the true environment. The goal is likely unreachable with your action "
            f"definitions: check that every goal condition can be produced by some "
            f"sequence of action effects."
        )

    async def _replay_and_summarize(self, gen_pddl_str, traces, mapping) -> Optional[str]:
        """Replay `traces` and return batched divergence feedback, or None."""
        replays = await self._replay_traces_async(gen_pddl_str, traces)
        by_id = {r["trace_id"]: r for r in replays}
        paired = [(t, by_id[t.trace_id]) for t in traces if t.trace_id in by_id]
        if not paired:
            return None
        return self._build_batched_feedback(
            [t for t, _ in paired], [r for _, r in paired], mapping,
            limit=self.trace_cfg.max_feedback_failures,
        )

    async def _test_generated_pddl(
            self, domain_gen_pddl, rw_feedback
    ):
        progress.update(phase="planning")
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
                # prone to hanging (pathological grounding). In trace mode we
                # replay the recorded interaction suite instead of sampling up
                # to 100 fresh random walks; the legacy path is unchanged.
                try:
                    if self.use_trace_eval:
                        return False, await self._get_trace_feedback(domain_gen_pddl), aux
                    return False, await self._get_random_walk_feedback(
                        domain_gen_pddl,
                        worker_timeout_s=180.0,
                        max_consecutive_batch_failures=1,
                    ), aux
                except Exception as feedback_error:
                    logging.warning(
                        "Feedback extraction failed (%s); falling back to planner error message.",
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
            self, domain_gen_pddl: str
    ):
        gen_plan, is_domain_valid, error_msg = self.env.search_plan(domain_gen_pddl, self.target_gen_problem_pddl)
        if not is_domain_valid:
            return PlanRatings.INVALID_DOMAIN, 0, 0

        # Run random walks in batches with timeout/heartbeat instrumentation.
        batch_size = self.random_walk_batch_size
        total_walks = self._get_int_flag('rw_total_walks', 100)
        max_consecutive_batch_failures = 1
        consecutive_batch_failures = 0
        results = []
        walk_progress = {'completed': 0}
        stop_event = asyncio.Event()
        heartbeat_task = asyncio.create_task(
            self._heartbeat_logger('evaluate_random_walks', walk_progress, total_walks, stop_event)
        )

        try:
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
                    if consecutive_batch_failures >= max_consecutive_batch_failures:
                        logging.warning(
                            "[rw_eval] aborting: %s consecutive batch failures; generated domain is likely pathological.",
                            consecutive_batch_failures,
                        )
                        break
                    continue
                consecutive_batch_failures = 0
                results.extend(batch_results)
                walk_progress['completed'] += len(batch_results)
                progress.update(phase=f"walks {walk_progress['completed']}/{total_walks}")
                self._log_random_walk_debug(
                    f"[rw_eval] finished batch={batch_idx} completed={walk_progress['completed']}/{total_walks}"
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