(define (domain zeno-travel)
  (:requirements :strips)
  (:predicates)

  (:action board
    :parameters (?p ?a ?c)
    :precondition ()
    :effect ()
  )

  (:action debark
    :parameters (?p ?a ?c)
    :precondition ()
    :effect ()
  )

  (:action fly
    :parameters (?a ?c1 ?c2 ?l1 ?l2)
    :precondition ()
    :effect ()
  )

  (:action zoom
    :parameters (?a ?c1 ?c2 ?l1 ?l2 ?l3)
    :precondition ()
    :effect ()
  )

  (:action refuel
    :parameters (?a ?c ?l ?l1)
    :precondition ()
    :effect ()
  )
)