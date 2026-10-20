# Copyright (c) 2024-present, Royal Bank of Canada.
# All rights reserved.
#
# This source code is licensed under the license found in the
# LICENSE file in the root directory of this source tree.
#

"""Predicate correspondence between the ground-truth and generated domains.

The generated problem PDDL is a translation of the ground-truth problem, so
its ``:init`` atoms describe the same initial world state with the generated
domain's predicate names over (by construction) the same object names. We
exploit this to infer a target-predicate -> generated-predicate mapping
without asking the LLM for it:

* constant support: the multiset of ground atoms of a predicate in the
  initial state (isomorphism between the two :init sections), and
* relational support: how often the two predicates co-occur on the same
  object tuple across both initial states (handles same-support ties and
  always-empty predicates).

Predicates whose best score falls below ``min_score`` are left unmapped;
atoms over unmapped predicates are excluded from state comparisons and
reported separately, never silently treated as matched.
"""

import logging
from collections import defaultdict
from typing import Dict, List, Optional, Set, Tuple

from pddl.parser.problem import ProblemParser

from pddl_utils import (
    get_problem_pddl_empty_goal,
    get_problem_pddl_empty_goal_and_init,
)

Atom = Tuple[str, Tuple[str, ...]]  # (predicate_name, args)


def _parse_init_atoms(problem_pddl: str) -> List[Atom]:
    """Parse the :init atoms of a problem as (predicate, args) tuples."""
    try:
        problem = ProblemParser()(problem_pddl)
        return [_literal_to_atom(lit) for lit in problem.init]
    except Exception as exc:
        # The pddl parser rejects some valid constructs (e.g. disjunctive
        # goals); the goal is irrelevant here, so retry without it.
        logging.debug("ProblemParser failed (%s); retrying with empty goal.", exc)
        try:
            problem = ProblemParser()(get_problem_pddl_empty_goal(problem_pddl))
            return [_literal_to_atom(lit) for lit in problem.init]
        except Exception:
            logging.warning("Could not parse :init atoms from problem PDDL.")
            return []


def _literal_to_atom(lit) -> Optional[Atom]:
    """Convert a parsed :init literal to (name, args); skip negated/derived."""
    name = getattr(lit, "name", None)
    if name is None:
        # e.g. pddl.logic.base.Not wrapping a predicate
        return None
    terms = getattr(lit, "terms", ())
    return (str(name), tuple(str(t) for t in terms))


def parse_domain_predicate_arities(domain_pddl: str) -> Dict[str, int]:
    """Parse the :predicates section textually: name -> arity.

    Textual parsing (rather than DomainParser) keeps this robust to domain
    variants the parser dislikes; predicates are simple ``(name ?a - type)``
    declarations.
    """
    import re

    cleaned = re.sub(r";[^\n]*", "", domain_pddl)
    start = cleaned.lower().find("(:predicates")
    if start < 0:
        return {}
    depth = 0
    section = []
    for ch in cleaned[start:]:
        if ch == "(":
            depth += 1
        elif ch == ")":
            depth -= 1
        section.append(ch)
        if depth == 0:
            break
    text = "".join(section)

    arities: Dict[str, int] = {}
    depth = 0
    current = []
    for ch in text[len("(:predicates"):]:
        if ch == "(":
            if depth > 0 and current:
                _record_predicate(current, arities)
            current = []
            depth += 1
        elif ch == ")":
            if depth > 0:
                _record_predicate(current, arities)
            current = []
            depth -= 1
        elif depth > 0:
            current.append(ch)
    return arities


def _record_predicate(chars: List[str], arities: Dict[str, int]):
    tokens = "".join(chars).split()
    if not tokens:
        return
    name = tokens[0]
    arity = sum(1 for t in tokens if t.startswith("?"))
    if name:
        arities[name] = arity


def _supports(atoms: List[Atom]) -> Dict[str, Set[Tuple[str, ...]]]:
    supports: Dict[str, Set[Tuple[str, ...]]] = defaultdict(set)
    for name, args in atoms:
        supports[name].add(args)
    return supports


def infer_predicate_mapping(
    target_domain_pddl: str,
    gen_domain_pddl: str,
    target_problem_pddl: str,
    gen_problem_pddl: str,
    min_score: float = 0.3,
) -> Dict[str, str]:
    """Infer target-predicate -> gen-predicate mapping from :init evidence.

    Returns a dict; predicates with insufficient evidence are omitted.
    """
    target_arities = parse_domain_predicate_arities(target_domain_pddl)
    gen_arities = parse_domain_predicate_arities(gen_domain_pddl)
    target_supports = _supports(_parse_init_atoms(target_problem_pddl))
    gen_supports = _supports(_parse_init_atoms(gen_problem_pddl))

    mapping: Dict[str, str] = {}
    for t_name, t_arity in target_arities.items():
        t_sup = target_supports.get(t_name, set())
        best_gen, best_score = None, 0.0
        for g_name, g_arity in gen_arities.items():
            if g_arity != t_arity:
                continue
            g_sup = gen_supports.get(g_name, set())
            if len(t_sup) != len(g_sup):
                continue
            if t_sup == g_sup:
                # Identical ground support: perfect structural match.
                score = 1.0
            elif t_sup and g_sup:
                inter = len(t_sup & g_sup)
                union = len(t_sup | g_sup)
                score = inter / union if union else 0.0
            else:
                # Both empty in :init: no evidence beyond arity; weak signal.
                score = 0.1
            if score > best_score:
                best_gen, best_score = g_name, score
        if best_gen is not None and best_score >= min_score:
            mapping[t_name] = best_gen
        else:
            logging.debug(
                "Predicate mapping: no confident match for target predicate %s (best=%s, score=%.2f)",
                t_name, best_gen, best_score,
            )
    return mapping


def translate_state_to_target(
    gen_state_atoms: List[str], mapping: Dict[str, str]
) -> Tuple[Set[str], Set[str]]:
    """Translate generated-domain atoms to target-predicate atoms.

    Returns (translated_atoms, unmapped_atoms): ``translated_atoms`` are
    canonical "(pred arg1 arg2)" strings using *target* predicate names;
    ``unmapped_atoms`` are gen atoms whose predicate has no mapping.
    """
    gen_to_target = {g: t for t, g in mapping.items()}
    translated: Set[str] = set()
    unmapped: Set[str] = set()
    for atom_str in gen_state_atoms:
        parsed = _parse_state_atom(atom_str)
        if parsed is None:
            continue
        name, args = parsed
        target_name = gen_to_target.get(name)
        if target_name is None:
            unmapped.add(atom_str)
        else:
            translated.add(_format_atom(target_name, args))
    return translated, unmapped


def normalize_target_state(state_atoms: List[str]) -> Set[str]:
    """Canonicalize ground-truth state atoms to "(pred arg1 arg2)" strings."""
    normalized: Set[str] = set()
    for atom_str in state_atoms:
        parsed = _parse_state_atom(atom_str)
        if parsed is None:
            continue
        name, args = parsed
        normalized.add(_format_atom(name, args))
    return normalized


def _parse_state_atom(atom_str: str) -> Optional[Tuple[str, Tuple[str, ...]]]:
    text = atom_str.strip()
    if not text:
        return None
    if text.lower().startswith("not"):
        # Closed-world states should not contain explicit negations; skip.
        return None
    if "(" in text:
        name = text.split("(", 1)[0].strip()
        args_part = text.split("(", 1)[1].rstrip(")").strip()
        # Fast Downward prints ground atoms as 'pred(a, b)'; traces may also
        # hold PDDL-style '(pred a b)'. Accept both separators.
        args = tuple(a.strip() for a in args_part.replace(",", " ").split() if a.strip())
        return name, args
    parts = text.split()
    if not parts:
        return None
    return parts[0], tuple(parts[1:])


def _format_atom(name: str, args: Tuple[str, ...]) -> str:
    return f"({name}{' ' if args else ''}{' '.join(args)})"
