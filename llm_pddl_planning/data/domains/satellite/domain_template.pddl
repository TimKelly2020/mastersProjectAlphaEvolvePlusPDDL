(define (domain satellite)
  (:requirements :equality :strips)
  (:predicates)

  (:action turn_to
    :parameters (?s ?d_new ?d_prev)
    :precondition ()
    :effect ()
  )

  (:action switch_on
    :parameters (?i ?s)
    :precondition ()
    :effect ()
  )

  (:action switch_off
    :parameters (?i ?s)
    :precondition ()
    :effect ()
  )

  (:action calibrate
    :parameters (?s ?i ?d)
    :precondition ()
    :effect ()
  )

  (:action take_image
    :parameters (?s ?d ?i ?m)
    :precondition ()
    :effect ()
  )
)