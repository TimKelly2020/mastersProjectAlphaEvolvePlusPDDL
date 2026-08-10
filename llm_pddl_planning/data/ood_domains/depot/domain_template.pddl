(define (domain depot)
  (:requirements :strips)
  (:predicates)

  (:action drive
    :parameters (?x ?y ?z)
    :precondition ()
    :effect ()
  )

  (:action lift
    :parameters (?x ?y ?z ?p)
    :precondition ()
    :effect ()
  )

  (:action drop
    :parameters (?x ?y ?z ?p)
    :precondition ()
    :effect ()
  )

  (:action load
    :parameters (?x ?y ?z ?p)
    :precondition ()
    :effect ()
  )

  (:action unload
    :parameters (?x ?y ?z ?p)
    :precondition ()
    :effect ()
  )
)