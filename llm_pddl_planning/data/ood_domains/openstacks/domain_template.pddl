(define (domain openstacks-sequencedstrips)
  (:requirements :typing :adl)
  (:types order product count)
  (:predicates)

  (:action setup-machine
    :parameters (?p - product ?avail - count)
    :precondition ()
    :effect ()
  )

  (:action make-product
    :parameters (?p - product ?avail - count)
    :precondition ()
    :effect ()
  )

  (:action start-order
    :parameters (?o - order ?avail ?new-avail - count)
    :precondition ()
    :effect ()
  )

  (:action ship-order
    :parameters (?o - order ?avail ?new-avail - count)
    :precondition ()
    :effect ()
  )

  (:action open-new-stack
    :parameters (?open ?new-open - count)
    :precondition ()
    :effect ()
  )
)