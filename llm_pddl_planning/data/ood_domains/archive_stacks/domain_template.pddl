(define (domain archive_stacks)
  (:requirements :strips)
  (:predicates)

  (:action lib_checkout
    :parameters (?lib_ob)
    :precondition ()
    :effect ()
  )

  (:action lib_return
    :parameters (?lib_ob)
    :precondition ()
    :effect ()
  )

  (:action lib_reshelve
    :parameters (?lib_ob ?lib_underob)
    :precondition ()
    :effect ()
  )

  (:action lib_unshelve
    :parameters (?lib_ob ?lib_underob)
    :precondition ()
    :effect ()
  )
)