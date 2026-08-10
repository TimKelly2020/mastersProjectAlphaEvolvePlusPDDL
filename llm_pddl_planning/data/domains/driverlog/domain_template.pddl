(define (domain driverlog)
  (:requirements :strips)
  (:predicates)

  (:action LOAD-TRUCK
    :parameters (?obj ?truck ?loc)
    :precondition ()
    :effect ()
  )

  (:action UNLOAD-TRUCK
    :parameters (?obj ?truck ?loc)
    :precondition ()
    :effect ()
  )

  (:action BOARD-TRUCK
    :parameters (?driver ?truck ?loc)
    :precondition ()
    :effect ()
  )

  (:action DISEMBARK-TRUCK
    :parameters (?driver ?truck ?loc)
    :precondition ()
    :effect ()
  )

  (:action DRIVE-TRUCK
    :parameters (?truck ?loc-from ?loc-to ?driver)
    :precondition ()
    :effect ()
  )

  (:action WALK
    :parameters (?driver ?loc-from ?loc-to)
    :precondition ()
    :effect ()
  )
)