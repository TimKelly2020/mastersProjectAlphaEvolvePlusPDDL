(define (domain logistics)
  (:requirements :strips)
  (:predicates)

  (:action load-truck
    :parameters (?obj ?truck ?loc)
    :precondition ()
    :effect ()
  )

  (:action load-airplane
    :parameters (?obj ?airplane ?loc)
    :precondition ()
    :effect ()
  )

  (:action unload-truck
    :parameters (?obj ?truck ?loc)
    :precondition ()
    :effect ()
  )

  (:action unload-airplane
    :parameters (?obj ?airplane ?loc)
    :precondition ()
    :effect ()
  )

  (:action drive-truck
    :parameters (?truck ?loc-from ?loc-to ?city)
    :precondition ()
    :effect ()
  )

  (:action fly-airplane
    :parameters (?airplane ?loc-from ?loc-to)
    :precondition ()
    :effect ()
  )
)