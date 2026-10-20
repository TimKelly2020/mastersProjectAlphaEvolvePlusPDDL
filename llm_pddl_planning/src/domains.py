# Copyright (c) 2024-present, Royal Bank of Canada.
# All rights reserved.
#
# This source code is licensed under the license found in the
# LICENSE file in the root directory of this source tree.
#

import os
import numpy as np

from pddl_utils import get_problem_pddl_empty_goal, extract_atom_arguments
from utils import postprocess, safe_function_execute, get_function_from_code
import subprocess
from utils import get_random_temp_file_name, read_and_remove_file, as_file
import logging
from typing import Dict, List, Optional, Set, Tuple

import fast_downward
from fast_downward import Atom, Operator, close_lib

from predicate_mapping import (
    infer_predicate_mapping,
    normalize_target_state,
    translate_state_to_target,
)
from trace_store import Trace

INTERNAL_ATOM_MARKER = 'new-axiom@'

class Domain:
    def __init__(self, base_path, name):
        self.name = name
        self.domain_dir = os.path.join(base_path, name)
        self.tasks = []  # should be list of tuples like (descritpion, ground_truth_pddl)

        self.grab_tasks()

    def grab_tasks(self):
        path = self.domain_dir
        p_pddls = []
        for i in range(1, 100):
            pddl = f"p{i:02d}.pddl"
            if os.path.isfile(os.path.join(path, pddl)):
                p_pddls.append(pddl)
        sorted_pddls = sorted(p_pddls)
        self.tasks = sorted_pddls

    def __len__(self):
        return len(self.tasks)

    def get_task_suffix(self, i):
        nl, pddl = self.tasks[i]
        return f"{self.name}/{pddl}"

    def get_task_file(self, i):
        if i >= len(self.tasks):
            raise IndexError(
                f"Task index {i} out of range. Domain '{self.name}' only has {len(self.tasks)} tasks (0-indexed: 0-{len(self.tasks)-1}). "
                f"Please reduce max_tasks or use a domain with more tasks."
            )
        pddl = self.tasks[i]
        return os.path.join(self.domain_dir, pddl)

    def get_domain_predicate_descriptor(self):
        with open(os.path.join(self.domain_dir, "predicate_descriptor.py"), 'r') as f:
            return f.read()

    def get_task(self, i):
        pddl_f = self.get_task_file(i)
        with open(pddl_f, 'r') as f:
            pddl = f.read()
        with open(pddl_f.replace(".pddl", ".nl"), 'r') as f:
            nl = f.read()
        with open(pddl_f.replace(".pddl", "_template.pddl"), 'r') as f:
            template = f.read()
        return postprocess(pddl), postprocess(nl), postprocess(template)

    def get_task_nl(self, i):
        return self.get_task(i)[1]

    def get_domain_pddl(self):
        domain_pddl_f = self.get_domain_pddl_file()
        with open(domain_pddl_f, 'r') as f:
            domain_pddl = f.read()
        return postprocess(domain_pddl)

    def get_domain_template_pddl(self):
        domain_pddl_path = os.path.join(self.domain_dir, "domain_template.pddl")
        with open(domain_pddl_path, 'r') as f:
            domain_pddl = f.read()
        return postprocess(domain_pddl)

    def get_domain_pddl_file(self):
        domain_pddl_f = os.path.join(self.domain_dir, "domain.pddl")
        return domain_pddl_f

    def get_domain_nl(self):
        domain_nl_f = self.get_domain_nl_file()
        try:
            with open(domain_nl_f, 'r') as f:
                domain_nl = f.read()
        except:
            raise Exception(f"Could not read domain nl file: {domain_nl_f}")
        return postprocess(domain_nl)

    def get_task_pddl(self, i):
        return self.get_task(i)[0]

    def get_domain_nl_file(self):
        domain_name = "domain.nl"
        domain_nl_f = os.path.join(self.domain_dir, domain_name)
        return domain_nl_f

    def get_task_template(self, i):
        return self.get_task(i)[2]


class PDDLEnv:
    OPTIMAL_ALIAS = "seq-opt-fdss-1"
    SUB_OPTIMAL_ALIAS = "lama-first"

    def __init__(
            self, fd_py_path: str, val_bin_path: str, fd_search_time_limit: int, fd_alias: str = SUB_OPTIMAL_ALIAS
    ) -> None:
        self.fd_py_path = fd_py_path
        self.fd_search_time_limit = fd_search_time_limit
        self.val_bin_path = val_bin_path
        self.fd_alias = fd_alias

    def _planner_timeout_message(self, seconds: int, stuck_in_translation: bool) -> str:
        phase = (
            "during the translation/grounding phase, before search even began. This means the grounding of your "
            "domain explodes combinatorially"
            if stuck_in_translation
            else "during the search phase. This usually means the domain creates an extremely large or intractable search space"
        )
        return (
            f"The planner timed out after {seconds} seconds on your generated domain, {phase} - "
            "for example predicates or actions with many object parameters that ground into a huge number of "
            "facts/actions, or goals that are unreachable given the action preconditions and effects. "
            "Simplify the domain: reduce the number of parameters per predicate/action, avoid unconstrained "
            "object-typed parameters, and make sure the goal is actually reachable with the actions you defined."
        )

    def search_plan(self, domain_pddl: str, problem_pddl: str):
        domain_pddl_path = as_file(domain_pddl)
        problem_pddl_path = as_file(problem_pddl)
        temp_plan_path = get_random_temp_file_name()
        temp_sas_path = get_random_temp_file_name()
        # Hard wall-clock cap on the whole FD pipeline. The built-in
        # --search-time-limit only covers the search component; a pathological
        # generated domain can hang in the translator indefinitely, so enforce
        # a process-level timeout as well (translation gets up to 2x the search
        # budget, which is generous for any sane domain).
        subprocess_timeout = 3 * self.fd_search_time_limit
        try:
            output = subprocess.run(
                [
                    "python3",
                    self.fd_py_path,
                    "--alias",
                    self.fd_alias,
                    "--search-time-limit",
                    f"{self.fd_search_time_limit}",
                    "--overall-memory-limit",
                    "6G",
                    "--plan-file",
                    temp_plan_path,
                    "--sas-file",
                    temp_sas_path,
                    domain_pddl_path,
                    problem_pddl_path
                ],
                capture_output=True,
                text=True,
                universal_newlines=True,
                timeout=subprocess_timeout,
            )
        except subprocess.TimeoutExpired:
            read_and_remove_file(domain_pddl_path)
            read_and_remove_file(problem_pddl_path)
            return None, True, self._planner_timeout_message(subprocess_timeout, stuck_in_translation=True)

        search_output = output.stdout
        search_error = output.stderr
        read_and_remove_file(domain_pddl_path)
        read_and_remove_file(problem_pddl_path)
        if "Solution found." in search_output:
            plan = postprocess(read_and_remove_file(temp_plan_path))
            return plan, True, "Solution found."
        elif "Search stopped without finding a solution." in search_output:
            return None, True, "Generated PDDL domain is valid, but plan search stopped without finding a solution."
        elif "Time limit has been reached." in search_output:
            return None, True, self._planner_timeout_message(self.fd_search_time_limit, stuck_in_translation=False)
        else:
            return None, False, search_error

    def validate_plan(self, domain_pddl: str, problem_pddl: str, plan: str):
        domain_pddl_path = as_file(domain_pddl)
        problem_pddl_path = as_file(problem_pddl)
        plan_file = as_file(plan)
        val_output = subprocess.run(
            [
                self.val_bin_path,
                "-v",
                domain_pddl_path,
                problem_pddl_path,
                plan_file
            ],
            capture_output=True,
            text=True,
            universal_newlines=True,
        )
        read_and_remove_file(domain_pddl_path)
        read_and_remove_file(problem_pddl_path)
        is_valid, val_message = self._parse_val_output(val_output.stdout)
        return is_valid, val_message

    def get_random_walk_plan(
            self, domain_pddl: str, problem_pddl: str, predicate_descriptor_py, max_steps: int
    ):
        seed = np.random.randint(2 ** 32 - 1)
        last_error = None
        for _ in range(3):
            try:
                func_result = safe_function_execute(
                    self._get_random_walk_plan, domain_pddl, problem_pddl, predicate_descriptor_py, max_steps, seed
                )
            except Exception as e:
                last_error = e
                func_result = None
            if func_result is not None:
                plan, state_descs = func_result
                return plan, state_descs
        raise TimeoutError(
            f"get_random_walk_plan failed after 3 attempts. Last error: {last_error}"
        )

    def _get_random_walk_plan(
            self, domain_pddl: str, problem_pddl: str, predicate_descriptor_py, max_steps: int, seed
    ):
        # Rebuild the exec'd descriptor function inside this spawned process.
        predicate_descriptor_fn = (
            get_function_from_code(predicate_descriptor_py, 'describe_predicate')
            if predicate_descriptor_py is not None else None
        )
        rng = np.random.default_rng(seed)
        problem_pddl = get_problem_pddl_empty_goal(problem_pddl)
        lib = fast_downward.load_lib()
        task, sas = fast_downward.pddl2sas(domain_pddl, problem_pddl)
        lib.load_sas(sas.encode('utf-8'))

        plan, state_descs = [], []
        if predicate_descriptor_fn is not None:
            state_descs.append(self._get_state_natural_language(lib, predicate_descriptor_fn, action_name=None))
        for _ in range(max_steps):
            available_actions = self._get_applicable_actions(lib)
            available_action_names = list(available_actions.keys())
            if len(available_action_names) == 0:
                break
            action_name = rng.choice(available_action_names)
            plan.append(action_name)
            action = available_actions[action_name]
            if predicate_descriptor_fn is not None:
                state_descs.append(self._get_state_natural_language(lib, predicate_descriptor_fn, action_name))
            _ = self._apply_action(lib, action)
        close_lib(lib)
        return plan, state_descs

    def get_plan_execution_feedback(
            self, domain_pddl: str, problem_pddl: str, plan: List[str], state_descs,
            predicate_descriptor_py
    ):
        last_error = None
        for _ in range(3):
            try:
                feedback = safe_function_execute(
                    self._get_plan_execution_feedback, domain_pddl, problem_pddl, plan, state_descs, predicate_descriptor_py
                )
            except Exception as e:
                last_error = e
                feedback = None
            if feedback is not None:
                return feedback
        raise TimeoutError(
            f"get_plan_execution_feedback failed after 3 attempts. Last error: {last_error}"
        )

    def _get_plan_execution_feedback(
            self, domain_pddl: str, problem_pddl: str, plan: List[str], state_descs: List[str], predicate_descriptor_py
    ):
        # Rebuild the exec'd descriptor function inside this spawned process.
        predicate_descriptor_fn = (
            get_function_from_code(predicate_descriptor_py, 'describe_predicate')
            if predicate_descriptor_py is not None else None
        )
        assert state_descs is not None or predicate_descriptor_fn is not None, "Either state_descs or predicate_descriptor_fn must be provided."
        problem_pddl = get_problem_pddl_empty_goal(problem_pddl)
        lib = fast_downward.load_lib()
        task, sas = fast_downward.pddl2sas(domain_pddl, problem_pddl)
        lib.load_sas(sas.encode('utf-8'))
        plan_so_far = []
        feedback = "The plan is executable."
        executable = True
        for action_name in plan:
            plan_so_far.append(f"({action_name})")
            available_actions = self._get_applicable_actions(lib)
            available_action_names = list(available_actions.keys())
            if action_name not in available_action_names:
                if state_descs is not None:
                    state_desc_str = state_descs[len(plan_so_far) - 1]
                    if len(state_desc_str) > 1000:
                        state_desc_str = state_desc_str[:1000] + "..."
                    feedback = (f"Error when executing the action ({action_name}).\n"
                                f"Current state: {state_desc_str}\n"
                                f"This action is not executable on the environment.")
                elif predicate_descriptor_fn is not None:
                    feedback = (f"Error when executing the action ({action_name}).\n"
                                f"Current state: {self._get_state_natural_language(lib, predicate_descriptor_fn, action_name)}\n"
                                f"This action is executable on the environment, but your generated environment recognizes this as an illegal action.")
                else:
                    feedback = f"Error when executing the action ({action_name}). This action is not executable on the environment."
                executable = False
                break
            else:
                action = available_actions[action_name]
                _ = self._apply_action(lib, action)

        exec_description = f"Executing the following actions sequentially on the environment:\n{self.plan_to_str(plan_so_far)}\n\nResult: "
        close_lib(lib)
        return executable, f"{exec_description}{feedback}"

    def _get_applicable_actions(self, lib) -> dict:
        operator_count = lib.get_applicable_operators_count()
        operators = (Operator * operator_count)()
        lib.get_applicable_operators(operators)
        return {op.name: op for op in operators}

    def _apply_action(self, lib, action):
        effects = (Atom * action.nb_effect_atoms)()
        lib.apply_operator(action.id, effects)
        return effects

    def _get_state_natural_language(self, lib, predicate_desc_fn, action_name=None):
        if action_name is None:
            relevant_facts = self._get_all_atom_facts(lib)
        else:
            relevant_facts = self._get_relevant_atom_facts(lib, action_name)

        fact_descriptions = []
        for i in range(len(relevant_facts)):
            is_not, atom_name, fact_args = relevant_facts[i]
            fact_descriptions.append(
                predicate_desc_fn(atom_name, fact_args)[1 if is_not else 0]
            )  # 0 for positive, 1 for negative
        return " ".join(fact_descriptions)

    def _get_relevant_atom_facts(self, lib, action_name):
        action_params = action_name.split()[1:]
        relevant_facts = []
        for (is_not, atom_name, fact_args) in self._get_all_atom_facts(lib):
            if len(fact_args) == 0:
                relevant_facts.append((is_not, atom_name, fact_args))
            if set(fact_args).issubset(set(action_params)):
                relevant_facts.append((is_not, atom_name, fact_args))
        return relevant_facts

    def _get_all_atom_facts(self, lib):
        state_size = lib.get_state_size()
        atoms = (Atom * state_size)()
        lib.get_state(atoms)
        atom_names = list(set(map(str, atoms)))
        atom_names = [x.replace("NegatedAtom ", "not ").replace("Atom ", "") for x in atom_names]
        # Fast Downward introduces internal derived atoms like 'new-axiom@N'.
        # They are implementation details and not part of domain predicates.
        atom_names = [x for x in atom_names if INTERNAL_ATOM_MARKER not in x]
        atoms_parsed = [
            (is_not, atom_name, fact_args) for is_not, atom_name, fact_args in map(extract_atom_arguments, atom_names)
        ]
        return atoms_parsed

    def _parse_val_output(self, val_output: str):
        plan_val_text = "Plan Validation details\n-----------------------"
        if "Plan valid" in val_output:
            return True, "The plan is valid."
        elif plan_val_text in val_output:
            val_output = val_output.split(plan_val_text)[1].strip()
            return False, val_output
        elif "Goal not satisfied" in val_output:
            return False, "The goal is not satisfied."
        elif "Plan invalid" in val_output:
            return False, "The plan is invalid."
        else:
            logging.info("Unknown validation output: " + val_output)
            return False, "Unknown error."

    # ------------------------------------------------------------------
    # Trace capture and replay
    # ------------------------------------------------------------------

    def _get_raw_state_atoms(self, lib) -> List[str]:
        """Current state as canonical positive ground atoms "(pred arg ...)"."""
        state_size = lib.get_state_size()
        atoms = (Atom * state_size)()
        lib.get_state(atoms)
        result = []
        for raw in map(str, atoms):
            if INTERNAL_ATOM_MARKER in raw:
                continue
            if raw.startswith("NegatedAtom "):
                continue
            text = raw.replace("Atom ", "", 1).strip()
            if text:
                result.append(text)
        return sorted(set(result))

    def _load_lib(self, domain_pddl: str, problem_pddl: str):
        task, sas = fast_downward.pddl2sas(domain_pddl, problem_pddl)
        lib = fast_downward.load_lib()
        lib.load_sas(sas.encode('utf-8'))
        return lib

    @staticmethod
    def _safe_close_lib(lib):
        # The FD C library can abort the process when torn down twice in one
        # interpreter lifetime (forkserver reuse). Never let that kill the
        # caller: a leaked lib handle is preferable to a crashed worker.
        try:
            close_lib(lib)
        except Exception:
            logging.debug("close_lib failed; leaving lib handle to be GC'd", exc_info=True)

    def _generate_seed_trace(
            self, domain_pddl: str, problem_pddl: str, max_steps: int, seed: int
    ) -> Trace:
        """One deterministic random walk in the target env, with full states.

        States are captured before and after every action, so the trace can be
        replayed step-by-step against a generated domain.
        """
        rng = np.random.default_rng(seed)
        lib = self._load_lib(domain_pddl, problem_pddl)
        try:
            actions, states = [], []
            states.append(self._get_raw_state_atoms(lib))
            for _ in range(max_steps):
                available = self._get_applicable_actions(lib)
                if len(available) == 0:
                    break
                action_name = rng.choice(sorted(available.keys()))
                actions.append(str(action_name))
                _ = self._apply_action(lib, available[action_name])
                states.append(self._get_raw_state_atoms(lib))
        finally:
            self._safe_close_lib(lib)
        return Trace(trace_id="", seed=int(seed), init_state=states[0], actions=actions, states=states)

    def generate_traces(
            self,
            domain_pddl: str,
            problem_pddl: str,
            seeds: List[int],
            steps_schedule,
            trace_id_fn,
    ) -> List[Trace]:
        """Deterministically generate one trace per seed via seeded walks.

        ``steps_schedule(i)`` returns the walk length for the i-th seed;
        ``trace_id_fn(seed)`` assigns the stable trace id. Each walk runs in a
        memory-capped worker process, as with the existing random walks.
        """
        traces = []
        for i, seed in enumerate(seeds):
            max_steps = steps_schedule(i)
            last_error = None
            for _ in range(3):
                try:
                    trace = safe_function_execute(
                        self._generate_seed_trace, domain_pddl, problem_pddl, max_steps, seed
                    )
                except Exception as e:
                    last_error = e
                    trace = None
                if trace is not None:
                    break
            if trace is None:
                raise TimeoutError(
                    f"generate_traces failed for seed {seed} after 3 attempts. Last error: {last_error}"
                )
            trace.trace_id = trace_id_fn(seed)
            traces.append(trace)
        return traces

    def replay_trace(
            self, gen_domain_pddl: str, gen_problem_pddl: str, trace: Trace
    ) -> Dict:
        """Replay a ground-truth trace in the generated environment.

        Checks, per step, whether the action is applicable, and records the
        generated state after every executed step. State *equality* is not
        decided here because generated atoms use generated predicate names;
        the mapping-aware comparison happens in
        :meth:`replay_trace_with_mapping` (or the evaluator, which owns the
        predicate mapping).
        """
        lib = self._load_lib(gen_domain_pddl, gen_problem_pddl)
        steps_exec, gen_states = [], []
        first_fail = None
        try:
            gen_states.append(self._get_raw_state_atoms(lib))
            for step_idx, action_name in enumerate(trace.actions):
                available = self._get_applicable_actions(lib)
                if action_name not in available:
                    steps_exec.append(False)
                    if first_fail is None:
                        first_fail = step_idx
                    break
                _ = self._apply_action(lib, available[action_name])
                gen_states.append(self._get_raw_state_atoms(lib))
                steps_exec.append(True)
        finally:
            self._safe_close_lib(lib)
        n = len(trace.actions)
        return {
            "trace_id": trace.trace_id,
            "steps_total": n,
            "steps_executable": steps_exec,
            "first_divergence_step": first_fail,
            "gen_states": gen_states,
        }

    def replay_trace_with_mapping(
            self,
            gen_domain_pddl: str,
            gen_problem_pddl: str,
            trace: Trace,
            mapping: Dict[str, str],
    ) -> Dict:
        """Replay plus mapping-aware post-state comparison.

        Adds per-step state-match booleans (post-state of the generated env,
        translated to target predicate vocabulary, compared to the recorded
        ground-truth state) and ``fully_replicated``.
        """
        result = self.replay_trace(gen_domain_pddl, gen_problem_pddl, trace)
        steps_match, first_fail = [], result["first_divergence_step"]
        for step_idx, executed in enumerate(result["steps_executable"]):
            if not executed:
                steps_match.append(False)
                break
            expected = normalize_target_state(trace.states[step_idx + 1])
            actual, _unmapped = translate_state_to_target(
                result["gen_states"][step_idx + 1], mapping
            )
            steps_match.append(expected == actual)
            if not steps_match[-1] and first_fail is None:
                first_fail = step_idx
        result["steps_state_match"] = steps_match
        result["first_divergence_step"] = first_fail
        result["fully_replicated"] = (
            len(steps_match) == result["steps_total"] and all(steps_match)
        )
        return result

    # ------------------------------------------------------------------
    # Goal-achievement check on the generated domain alone
    # ------------------------------------------------------------------

    def check_goal_on_generated(self, gen_domain_pddl: str, gen_problem_pddl: str):
        """Run the planner on the generated domain + problem with its goal.

        Returns (goal_achieved, message). The planner output is authoritative:
        "Solution found." means a plan reaching the goal exists; timeout or
        unsolvability means not achieved.
        """
        plan, is_domain_valid, error_msg = self.search_plan(gen_domain_pddl, gen_problem_pddl)
        if plan is not None:
            return True, "Solution found on the generated domain."
        return False, error_msg

    def build_trace_failure_feedback(
            self,
            trace: Trace,
            replay: Dict,
            mapping: Dict[str, str],
            state_descs: Optional[List[str]] = None,
    ) -> Optional[str]:
        """Natural-language feedback for the first divergent step of a trace.

        Localizes the failure to a single action and, for post-state
        mismatches, names the expected-but-missing and unexpected-but-present
        atoms (in target predicate vocabulary). Returns None if the trace was
        fully replicated.
        """
        step = replay["first_divergence_step"]
        if step is None:
            return None
        action_name = trace.actions[step]
        header = (
            f"While replaying the action sequence "
            f"{' -> '.join('(' + a + ')' for a in trace.actions[:step + 1])}:\n"
        )
        if state_descs is not None and step < len(state_descs):
            header += f"State before the failing action: {state_descs[step]}\n"

        if step < len(replay["steps_executable"]) and not replay["steps_executable"][step]:
            return (
                header
                + f"The action ({action_name}) is executable in the true environment but is NOT "
                f"applicable in your generated environment. A precondition of the action "
                f"'{action_name.split()[0]}' is too strong or uses the wrong predicates."
            )

        # Executed but the resulting state diverged.
        expected = normalize_target_state(trace.states[step + 1])
        actual_raw = replay["gen_states"][step + 1] if step + 1 < len(replay["gen_states"]) else []
        actual, unmapped = translate_state_to_target(actual_raw, mapping)
        missing = sorted(expected - actual)
        unexpected = sorted(actual - expected)
        parts = [
            header
            + f"The action ({action_name}) executed in your generated environment, but the "
            f"resulting state is wrong."
        ]
        if missing:
            parts.append(
                "Expected facts that are MISSING after the action: " + ", ".join(missing)
                + ". Add these as effects of the action (or stop deleting them)."
            )
        if unexpected:
            parts.append(
                "Unexpected facts that are PRESENT after the action: " + ", ".join(unexpected)
                + ". Remove these from the action's effects (or add them as deleted facts)."
            )
        if not missing and not unexpected and unmapped:
            parts.append(
                "The state differs only in predicates that could not be matched to the true "
                "domain's predicates: " + ", ".join(sorted(unmapped))
                + ". Check that your predicate names and argument order match the natural "
                "language description."
            )
        return "\n".join(parts)

    def plan_to_str(self, plan):
        if isinstance(plan, list):
            return "\n".join(plan)
        else:
            return str(plan)
