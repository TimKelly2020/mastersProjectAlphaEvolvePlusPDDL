(define (domain scanalyzer3d)
  (:requirements :typing :action-costs)
  (:types segment car - object)
  (:predicates)

  (:functions (total-cost) - number)

  (:action analyze-2
    :parameters (?s1 ?s2 - segment ?c1 ?c2 - car)
    :precondition ()
    :effect ()
  )

  (:action analyze-4
    :parameters (?s1 ?s2 ?s3 ?s4 - segment ?c1 ?c2 ?c3 ?c4 - car)
    :precondition ()
    :effect ()
  )

  (:action rotate-2
    :parameters (?s1 ?s2 - segment ?c1 ?c2 - car)
    :precondition ()
    :effect ()
  )

  (:action rotate-4
    :parameters (?s1 ?s2 ?s3 ?s4 - segment ?c1 ?c2 ?c3 ?c4 - car)
    :precondition ()
    :effect ()
  )
)