# Copyright (c) 2024-present, Royal Bank of Canada.
# All rights reserved.
#
# This source code is licensed under the license found in the
# LICENSE file in the root directory of this source tree.
#

import logging
import re
import traceback
from typing import List, Optional

from pddl.logic import Predicate
from pddl.logic.base import Or, And
from pddl.parser.domain import DomainParser
from pddl.formatter import domain_to_string, problem_to_string
import functools

from pddl.parser.problem import ProblemParser


def _extract_undefined_constants(error_text: str) -> list[str]:
    matches = re.findall(r"Constant '([^']+)' not defined", error_text)
    # Keep stable order while removing duplicates case-insensitively.
    ordered_unique: list[str] = []
    seen = set()
    for symbol in matches:
        symbol = symbol.strip()
        # Ignore traceback template placeholders like {args[0]}.
        if (not symbol) or ('{' in symbol) or ('}' in symbol):
            continue
        key = symbol.lower()
        if key not in seen:
            seen.add(key)
            ordered_unique.append(symbol)
    return ordered_unique


class PDDLObj:
    def __init__(self, domain_pddl, domain_template_pddl):
        # Handle both string input (raw PDDL) and parsed domain objects
        if isinstance(domain_pddl, str):
            domain_pddl = PDDLObj.maybe_add_dummy_predicate(domain_pddl)
            domain_pddl = DomainParser()(domain_pddl)
        self.domain_pddl = domain_pddl
        self.domain_pddl_template = domain_template_pddl

    @staticmethod
    def from_pddl_str(domain_pddl, domain_pddl_template):
        pddl_obj = PDDLObj(domain_pddl, domain_pddl_template)
        return pddl_obj

    def to_str(self):
        # if any dummy predicate was added and now non-dummy predicates exist, remove the dummy predicate
        self.maybe_remove_dummy_predicate()
        domain_pddl_str = domain_to_string(self.domain_pddl)
        domain_pddl_str = domain_pddl_str.replace('(or )', '()')
        return domain_pddl_str

    def add_or_update_predicates(self, predicate_strs: list):
        parsed_predicates = self.parse_predicates(predicate_strs)
        parsed_predicates = self._add_existing_predicates(parsed_predicates)
        self._assert_no_duplicate_predicates(parsed_predicates)
        self.domain_pddl._predicates = parsed_predicates

    def add_or_update_constants(self, constant_strs: list):
        parsed_constants = self.parse_constants(constant_strs)
        parsed_constants = self._add_existing_constants(parsed_constants)
        self._assert_no_duplicate_constants(parsed_constants)
        self.domain_pddl._constants = parsed_constants

    def modify_action(self, action_name, preconditions, effects):
        action = self.get_action_by_name(action_name)
        self._erase_action_details(action)
        new_domain_pddl_str = self._inject_action_details(action_name, preconditions, effects)
        self.domain_pddl = PDDLObj.from_pddl_str(new_domain_pddl_str, self.domain_pddl_template).domain_pddl
        self._assert_declared_predicates()

    def modify_domain(self, func_modification: str):
        add_or_update_predicates = functools.partial(self.add_or_update_predicates)
        add_or_update_constants = functools.partial(self.add_or_update_constants)
        modify_action = functools.partial(self.modify_action)
        exec_globals = {
            '__builtins__': __builtins__,
            'add_or_update_predicates': add_or_update_predicates,
            'add_or_update_constants': add_or_update_constants,
            'modify_action': modify_action,
        }
        error_msg = None
        try:
            func_modification = '\n'.join(
                line.split(';')[0].rstrip() for line in func_modification.split('\n')
            )
            exec(func_modification, exec_globals, exec_globals)
        except Exception as e:
            tb = traceback.format_exc()
            action_names = [a.name for a in getattr(self.domain_pddl, "actions", [])]
            predicates = sorted(
                [p.name for p in getattr(self.domain_pddl, "predicates", []) if hasattr(p, "name")]
            )
            constants = sorted(
                [c.name for c in getattr(self.domain_pddl, "constants", []) if hasattr(c, "name")]
            )
            # Parse only the top-level error message, not traceback source lines,
            # to avoid capturing parser template text like "{args[0]}".
            undefined_constants = _extract_undefined_constants(str(e))

            targeted_guidance = ""
            if undefined_constants:
                add_constants_args = ", ".join(
                    f'"{name} - <type>"' for name in undefined_constants
                )
                targeted_guidance = (
                    "Undefined constants found: "
                    + ", ".join(undefined_constants)
                    + "\n"
                    + f"Current constants: {constants}\n"
                    + "Required next step: call add_or_update_constants(["
                    + add_constants_args
                    + "]) before modify_action, then re-run modify_action with the same intended preconditions/effects.\n"
                )

            logging.exception(
                "Exception while modifying the domain.\n"
                "Error: %s\n"
                "Actions available: %s\n"
                "Predicates available: %s\n"
                "Constants available: %s\n"
                "Targeted guidance: %s\n"
                "Modification code:\n%s",
                e,
                action_names,
                predicates,
                constants,
                targeted_guidance if targeted_guidance else "(none)",
                func_modification,
            )

            error_msg = (
                (targeted_guidance if targeted_guidance else "")
                + f"Error while executing your code: {e}\n"
                f"--- Traceback ---\n{tb}\n"
                f"--- Available actions ---\n{action_names}\n"
                f"--- Available predicates ---\n{predicates}\n"
                f"--- Available constants ---\n{constants}\n"
                f"--- Modification code ---\n{func_modification}"
            )
        return error_msg

    def sanity_check_domain(self):
        empty_effect_actions = []
        for action in self.domain_pddl.actions:
            if str(action.effect).count('(') <= 1:  # only one open parenthesis, i.e. no effect
                empty_effect_actions.append(action.name)
        if len(empty_effect_actions) > 0:
            return f"There are {len(empty_effect_actions)} actions with no effect. The following actions have no effect: {empty_effect_actions}", len(empty_effect_actions)
        return None, 0

    def copy_object(self):
        pddl_str = self.to_str()
        return PDDLObj.from_pddl_str(pddl_str, self.domain_pddl_template)

    @staticmethod
    def maybe_add_dummy_predicate(domain_pddl: str):
        if '(:predicates)' in domain_pddl:
            return domain_pddl.replace('(:predicates)', '(:predicates (dummy-predicate))')
        else:
            return domain_pddl

    def maybe_remove_dummy_predicate(self):
        predicate_list = list(self.domain_pddl.predicates)
        new_predicate_list = [
            predicate for predicate in predicate_list if predicate.name != 'dummy-predicate'
        ]
        if len(new_predicate_list) != 0 and len(new_predicate_list) != len(predicate_list):
            self.domain_pddl._predicates = set(new_predicate_list)

    def parse_predicates(self, predicate_strs: list):
        # This is a hacky way to parse predicates from a string. We use the domain template to parse the predicates
        assert '(:predicates)' in self.domain_pddl_template, "Domain template must contain empty predicate section."
        pred_concat = "\n".join(predicate_strs)
        template_predicates = self.domain_pddl_template.replace(
            '(:predicates)', f'(:predicates {pred_concat})'
        )
        return set(PDDLObj.from_pddl_str(template_predicates, self.domain_pddl_template).domain_pddl.predicates)

    def parse_constants(self, constant_strs: list):
        const_concat = "\n".join(constant_strs)
        if re.search(r'\(:constants\s*[^)]*\)', self.domain_pddl_template):
            template_constants = re.sub(
                r'\(:constants\s*[^)]*\)',
                lambda _: f'(:constants {const_concat})',
                self.domain_pddl_template,
                count=1,
            )
        else:
            insert_at = self.domain_pddl_template.find('(:predicates)')
            if insert_at < 0:
                raise AssertionError("Domain template must contain a predicate section to inject constants.")
            constants_block = f'(:constants {const_concat})\n  '
            template_constants = (
                self.domain_pddl_template[:insert_at]
                + constants_block
                + self.domain_pddl_template[insert_at:]
            )
        return set(PDDLObj.from_pddl_str(template_constants, self.domain_pddl_template).domain_pddl.constants)

    def _assert_no_duplicate_predicates(self, predicate_list):
        predicate_names = [predicate.name for predicate in predicate_list]
        # More than one occurrence of a predicate name is not allowed
        duplicate_predicate_names = {name for name in predicate_names if predicate_names.count(name) > 1}
        assert len(duplicate_predicate_names) == 0, f"Duplicate predicate names found: {duplicate_predicate_names}."

    def _add_existing_predicates(self, new_predicates):
        new_updated_predicates = set(new_predicates)
        new_predicate_names = {predicate.name for predicate in new_predicates}
        cur_predicates = set(self.domain_pddl.predicates)
        for predicate in cur_predicates:
            if predicate.name not in new_predicate_names:
                new_updated_predicates.add(predicate)
        return new_updated_predicates

    def _assert_no_duplicate_constants(self, constant_list):
        constant_names = [constant.name for constant in constant_list]
        duplicate_constant_names = {name for name in constant_names if constant_names.count(name) > 1}
        assert len(duplicate_constant_names) == 0, f"Duplicate constant names found: {duplicate_constant_names}."

    def _add_existing_constants(self, new_constants):
        new_updated_constants = set(new_constants)
        new_constant_names = {constant.name for constant in new_constants}
        cur_constants = set(self.domain_pddl.constants)
        for constant in cur_constants:
            if constant.name not in new_constant_names:
                new_updated_constants.add(constant)
        return new_updated_constants

    def get_action_by_name(self, action_name):
        for action in self.domain_pddl.actions:
            if action.name == action_name:
                return action
        else:
            raise ValueError(f"Could not find action {action_name} in domain.")

    def _erase_action_details(self, action):
        action._precondition = Or()
        action._effect = Or()

    def _inject_action_details(self, action_name, preconditions: List[str], effects: List[str]):
        domain_pddl_str = self.to_str()
        precondition_str = self._concat_cond_list(preconditions)
        effect_str = self._concat_cond_list(effects)

        def replace_precondition_effect(cur_domain, is_precond, replace_str):
            slang = 'precondition' if is_precond else 'effect'
            find_str = f':{slang} ()'
            in_action = False
            for i in range(len(cur_domain)):
                if cur_domain[i:i + len(action_name)] == action_name:
                    in_action = True
                if in_action and cur_domain[i:].startswith(find_str):
                    return (
                            cur_domain[:i] + f':{slang} ' + replace_str + cur_domain[i + len(find_str):]
                    )
            raise ValueError(f"Could not replace precondition or effect for action {action_name}.")

        domain_pddl_str = replace_precondition_effect(domain_pddl_str, True, precondition_str)
        domain_pddl_str = replace_precondition_effect(domain_pddl_str, False, effect_str)

        return domain_pddl_str

    def _concat_cond_list(self, lst):
        if len(lst) == 0:
            return f'()'
        else:
            return f'(and {" ".join(lst)})'

    def _assert_declared_predicates(self):
        predicate_names = {predicate.name for predicate in self.domain_pddl.predicates}
        all_used_predicates = set()
        for action in self.domain_pddl.actions:
            for formula in [action.precondition, action.effect]:
                all_used_predicates.update(self._extract_formula_predicate_names(formula))
        undeclared_predicates = all_used_predicates.difference(predicate_names)
        assert len(undeclared_predicates) == 0, (f"Undeclared predicates found: {undeclared_predicates}."
                                                 f"You must declare all predicates before using them.")

    def _extract_formula_predicate_names(self, formula):
        predicate_names = set()

        # Equality comparisons are valid PDDL atoms but not user-defined predicates.
        if formula is None:
            return predicate_names

        # pddl.logic.predicates.EqualTo (and similar logic predicates) are not domain
        # predicates; they express builtin comparisons like (= ?x ?y), so they should
        # not be treated as undeclared user symbols.
        if (
            type(formula).__module__.startswith("pddl.logic.predicates")
            and not isinstance(formula, Predicate)
        ):
            return predicate_names

        if isinstance(formula, Predicate):
            return {formula.name}

        if hasattr(formula, 'operands'):
            operands = getattr(formula, 'operands', ())
            for operand in operands:
                predicate_names.update(self._extract_formula_predicate_names(operand))
            return predicate_names

        if hasattr(formula, 'argument'):
            return self._extract_formula_predicate_names(formula.argument)

        logging.warning(f"Could not extract predicate names from formula {formula}.")
        return predicate_names


class ProblemPDDLObj:
    def __init__(self, problem_pddl):
        self.problem_pddl = problem_pddl

    @staticmethod
    def from_pddl_str(problem_pddl):
        return ProblemPDDLObj(ProblemParser()(problem_pddl))

    def goal_count(self):
        return len(self.problem_pddl.goal.operands)

    def init_count(self):
        return len(self.problem_pddl.init)


def get_problem_pddl_empty_goal(problem_pddl: str):
    try:
        problem_parsed = ProblemParser()(problem_pddl)
        problem_parsed._goal = And()
        return problem_to_string(problem_parsed)
    except Exception as exc:
        # ProblemParser can reject some valid disjunctive goals (or ...).
        # For random-walk preparation we only need a syntactically valid
        # problem with an empty goal, so apply a structural goal replacement.
        if not _is_known_disjunctive_goal_parser_limitation(exc):
            raise
        replaced = _replace_problem_goal_with_empty_and(problem_pddl)
        if not _basic_problem_pddl_sanity(replaced):
            raise
        return replaced


def get_problem_pddl_empty_goal_and_init(problem_pddl: str):
    problem_parsed = ProblemParser()(get_problem_pddl_empty_goal(problem_pddl))
    problem_parsed._goal = And()
    problem_parsed._init = set()
    problem_str = problem_to_string(problem_parsed)
    return problem_str


def get_problem_object_names(problem_pddl: str) -> set[str]:
    return _extract_typed_section_names(problem_pddl, ':objects')


def get_problem_object_template_mismatches(problem_pddl: str, problem_template_pddl: str) -> dict[str, list[str]]:
    problem_objects = get_problem_object_names(problem_pddl)
    template_objects = get_problem_object_names(problem_template_pddl)
    return {
        'missing_objects': sorted(template_objects - problem_objects),
        'extra_objects': sorted(problem_objects - template_objects),
    }


def _extract_domain_predicate_names(domain_pddl: str) -> set[str]:
    cleaned = _strip_pddl_comments(domain_pddl)
    start = cleaned.lower().find('(:predicates')
    if start < 0:
        return set()

    depth = 0
    section_end = None
    for idx in range(start, len(cleaned)):
        ch = cleaned[idx]
        if ch == '(':
            if depth == 0:
                section_start = idx
            depth += 1
        elif ch == ')':
            depth -= 1
            if depth == 0:
                section_end = idx
                break

    if section_end is None or section_start is None:
        return set()

    section = cleaned[section_start:section_end + 1]
    names = re.findall(r"\(\s*([A-Za-z_][A-Za-z0-9_-]*)", section)
    return {name.lower() for name in names}


def get_problem_undeclared_symbol_references(problem_pddl: str, domain_pddl: Optional[str] = None) -> list[str]:
    declared_symbols = set(get_problem_object_names(problem_pddl))
    declared_symbols.update(_extract_typed_section_names(problem_pddl, ':constants'))
    if domain_pddl is not None:
        declared_symbols.update(_extract_typed_section_names(domain_pddl, ':constants'))

    predicate_names: set[str] = set()
    if domain_pddl is not None:
        try:
            domain_parsed = DomainParser()(domain_pddl)
            predicate_names = {
                predicate.name.lower()
                for predicate in getattr(domain_parsed, 'predicates', [])
                if hasattr(predicate, 'name')
            }
        except Exception:
            predicate_names = _extract_domain_predicate_names(domain_pddl)

    symbol_names: set[str] = set()

    try:
        parsed_problem = ProblemParser()(get_problem_pddl_empty_goal(problem_pddl))
        for atom in getattr(parsed_problem, 'init', []):
            for term in getattr(atom, 'terms', []):
                if hasattr(term, 'name'):
                    symbol_names.add(term.name.lower())
    except Exception:
        init_section = _extract_balanced_section_text(problem_pddl, ':init')
        symbol_names.update(_extract_symbol_candidates_from_section(init_section))

    goal_section = _extract_balanced_section_text(problem_pddl, ':goal')
    symbol_names.update(_extract_symbol_candidates_from_section(goal_section))

    reserved_tokens = {
        'and', 'or', 'not', 'forall', 'exists', 'when', 'imply', 'implies',
        'define', 'problem', 'domain', 'init', 'goal', 'objects', 'constants',
        'requirements', 'types', 'action', 'parameters', 'precondition', 'effect',
        'metric', 'increase', 'decrease', 'assign', 'scale-up', 'scale-down', '=',
    }
    undeclared = sorted(
        {
            symbol for symbol in symbol_names
            if symbol not in reserved_tokens
            and symbol not in predicate_names
            and symbol not in declared_symbols
            and not symbol.startswith('?')
        }
    )
    return undeclared


def _replace_problem_goal_with_empty_and(problem_pddl: str) -> str:
    lowered = problem_pddl.lower()
    goal_start = lowered.find('(:goal')
    if goal_start < 0:
        raise ValueError("Problem PDDL is missing (:goal ...) section.")

    depth = 0
    goal_end = -1
    for idx in range(goal_start, len(problem_pddl)):
        ch = problem_pddl[idx]
        if ch == '(':
            depth += 1
        elif ch == ')':
            depth -= 1
            if depth == 0:
                goal_end = idx
                break

    if goal_end < 0:
        raise ValueError("Could not find matching ')' for problem (:goal ...) section.")

    replacement = "(:goal\n    (and)\n  )"
    return problem_pddl[:goal_start] + replacement + problem_pddl[goal_end + 1:]


def validate_problem_pddl(problem_pddl, domain_pddl: Optional[str] = None):
    try:
        ProblemParser()(problem_pddl)
        if domain_pddl is not None:
            collisions = get_problem_object_domain_constant_collisions(problem_pddl, domain_pddl)
            if collisions:
                raise ValueError(
                    "Problem declares domain constants as objects: "
                    + ", ".join(collisions)
                )
        return True
    except Exception as exc:
        # ProblemParser is stricter than Fast Downward for some goal forms.
        # Canonical tasks can include disjunctive goals (or ...), so keep a
        # conservative structural fallback in that case.
        if not _is_known_disjunctive_goal_parser_limitation(exc):
            raise
        if not _basic_problem_pddl_sanity(problem_pddl):
            raise
        if domain_pddl is not None:
            collisions = get_problem_object_domain_constant_collisions(problem_pddl, domain_pddl)
            if collisions:
                raise ValueError(
                    "Problem declares domain constants as objects: "
                    + ", ".join(collisions)
                )
        logging.info(
            "Accepted problem PDDL with disjunctive goal via fallback validation: %s",
            exc,
        )
        return True


def _is_known_disjunctive_goal_parser_limitation(exc: Exception) -> bool:
    if exc.__class__.__name__ != 'UnexpectedToken':
        return False
    msg = str(exc).lower()
    return "domain__name', 'or'" in msg or ("'or'" in msg and "goal" in msg)


def _basic_problem_pddl_sanity(problem_pddl: str) -> bool:
    text = problem_pddl.strip()
    lower = text.lower()
    if not lower.startswith('(define'):
        return False
    required_sections = ('(:domain', '(:init', '(:goal')
    if any(section not in lower for section in required_sections):
        return False

    depth = 0
    for ch in text:
        if ch == '(':
            depth += 1
        elif ch == ')':
            depth -= 1
            if depth < 0:
                return False
    return depth == 0


def get_problem_object_domain_constant_collisions(problem_pddl: str, domain_pddl: str) -> List[str]:
    problem_objects = _extract_typed_section_names(problem_pddl, ':objects')
    domain_constants = _extract_typed_section_names(domain_pddl, ':constants')
    collisions = sorted(problem_objects.intersection(domain_constants))
    return collisions


def _extract_typed_section_names(pddl_text: str, section_name: str) -> set[str]:
    cleaned = _strip_pddl_comments(pddl_text)
    match = re.search(rf"\({re.escape(section_name)}\b(.*?)\)", cleaned, flags=re.IGNORECASE | re.DOTALL)
    if match is None:
        return set()
    section_body = match.group(1)
    tokens = re.findall(r"[^\s()]+", section_body)

    names: list[str] = []
    skip_type_token = False
    for token in tokens:
        token = token.strip()
        if not token:
            continue
        if token == '-':
            skip_type_token = True
            continue
        if skip_type_token:
            skip_type_token = False
            continue
        names.append(token.lower())
    return set(names)


def _strip_pddl_comments(pddl_text: str) -> str:
    return "\n".join(line.split(';')[0] for line in pddl_text.splitlines())


def _extract_balanced_section_text(pddl_text: str, section_name: str) -> str:
    cleaned = _strip_pddl_comments(pddl_text)
    lower = cleaned.lower()
    start = lower.find(f'({section_name}')
    if start < 0:
        return ""

    depth = 0
    for idx in range(start, len(cleaned)):
        ch = cleaned[idx]
        if ch == '(':
            depth += 1
        elif ch == ')':
            depth -= 1
            if depth == 0:
                return cleaned[start:idx + 1]
    return cleaned[start:]


def _extract_symbol_candidates_from_section(section_text: str) -> set[str]:
    if not section_text:
        return set()
    tokens = re.findall(r"[A-Za-z_][A-Za-z0-9_\-]*", section_text)
    return {token.lower() for token in tokens}


def extract_atom_arguments(atom_str):
    """
    not contains(shot3, ingredient1)
    """
    is_not = atom_str.strip().startswith('not ')
    atom_name = atom_str.split('(')[0].split()[-1]
    args = atom_str.split('(')[1].split(')')[0].split(',')
    args_strip = [arg.strip() for arg in args]
    return is_not, atom_name, args_strip