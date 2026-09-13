import logging

from pddl_utils import PDDLObj


def test_equality_formula_does_not_warn_or_register_as_predicate(caplog):
    domain_pddl = """
(define (domain d)
  (:requirements :strips :equality)
  (:predicates (p ?x ?y))
  (:action a
    :parameters (?x ?y ?z1 ?z2)
    :precondition (= ?z1 ?z2)
    :effect (p ?x ?y)
  )
)
"""
    pddl_obj = PDDLObj.from_pddl_str(domain_pddl, domain_pddl)
    formula = pddl_obj.domain_pddl.actions[0].precondition

    with caplog.at_level(logging.WARNING):
        predicate_names = pddl_obj._extract_formula_predicate_names(formula)

    assert predicate_names == set()
    assert "Could not extract predicate names from formula" not in caplog.text
