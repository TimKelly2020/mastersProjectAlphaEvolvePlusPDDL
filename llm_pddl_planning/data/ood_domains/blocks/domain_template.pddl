(define (domain BLOCKS)
  (:requirements :strips)
  (:predicates (on ?x ?y) (ontable ?x) (clear ?x) (handempty) (holding ?x))
  (:action pick-up
    :parameters (?x)
    :precondition ()
    :effect ())
  (:action put-down
    :parameters (?x)
    :precondition ()
    :effect ())
  (:action stack
    :parameters (?x ?y)
    :precondition ()
    :effect ())
  (:action unstack
    :parameters (?x ?y)
    :precondition ()
    :effect ())
)
