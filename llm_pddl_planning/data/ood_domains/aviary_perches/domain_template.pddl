(define (domain aviary_perches)
  (:requirements :strips :typing :action-costs)
  (:types aviary_bird aviary_perch)
  (:predicates)

  (:functions (aviary_total-cost) - number)

  (:action move-aviary_perch-to-aviary_perch
    :parameters (?aviary_bird - aviary_bird ?aviary_perchsrc ?aviary_perchdest - aviary_perch)
    :precondition ()
    :effect ()
  )

  (:action move-aviary_perch-to-aviary_bird
    :parameters (?aviary_bird - aviary_bird ?aviary_perchsrc - aviary_perch ?aviary_birddest - aviary_bird)
    :precondition ()
    :effect ()
  )

  (:action move-aviary_bird-to-aviary_perch
    :parameters (?aviary_bird - aviary_bird ?aviary_birdsrc - aviary_bird ?aviary_perchdest - aviary_perch)
    :precondition ()
    :effect ()
  )

  (:action move-aviary_bird-to-aviary_bird
    :parameters (?aviary_bird - aviary_bird ?aviary_birdsrc - aviary_bird ?aviary_birddest - aviary_bird)
    :precondition ()
    :effect ()
  )
)