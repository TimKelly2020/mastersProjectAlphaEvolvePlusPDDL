(define (domain mounted_couriers)
  (:requirements :strips)
  (:predicates)

  (:action cour_LOAD-cour_TRUCK
    :parameters (?cour_obj ?cour_beast ?cour_loc)
    :precondition ()
    :effect ()
  )

  (:action UNLOAD-cour_TRUCK
    :parameters (?cour_obj ?cour_beast ?cour_loc)
    :precondition ()
    :effect ()
  )

  (:action cour_BOARD-cour_TRUCK
    :parameters (?cour_rider ?cour_beast ?cour_loc)
    :precondition ()
    :effect ()
  )

  (:action cour_DISEMBARK-cour_TRUCK
    :parameters (?cour_rider ?cour_beast ?cour_loc)
    :precondition ()
    :effect ()
  )

  (:action cour_DRIVE-cour_TRUCK
    :parameters (?cour_beast ?cour_loc-from ?cour_loc-to ?cour_rider)
    :precondition ()
    :effect ()
  )

  (:action cour_WALK
    :parameters (?cour_rider ?cour_loc-from ?cour_loc-to)
    :precondition ()
    :effect ()
  )
)