(define (domain library_stacks)
  (:requirements :strips)
  (:predicates)

  (:action lib_pick-up
    :parameters (?lib_x)
    :precondition ()
    :effect ()
  )

  (:action lib_put-down
    :parameters (?lib_x)
    :precondition ()
    :effect ()
  )

  (:action lib_reshelve
    :parameters (?lib_x ?lib_y)
    :precondition ()
    :effect ()
  )

  (:action lib_unshelve
    :parameters (?lib_x ?lib_y)
    :precondition ()
    :effect ()
  )
)