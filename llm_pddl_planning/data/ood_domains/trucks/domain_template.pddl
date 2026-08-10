(define (domain Trucks)
  (:requirements :typing :adl)
  (:types truckarea time location locatable - object
          truck package - locatable)
  (:predicates)

  (:action load
    :parameters (?p - package ?t - truck ?a1 - truckarea ?l - location)
    :precondition ()
    :effect ()
  )

  (:action unload
    :parameters (?p - package ?t - truck ?a1 - truckarea ?l - location)
    :precondition ()
    :effect ()
  )

  (:action drive
    :parameters (?t - truck ?from ?to - location ?t1 ?t2 - time)
    :precondition ()
    :effect ()
  )

  (:action deliver
    :parameters (?p - package ?l - location ?t1 ?t2 - time)
    :precondition ()
    :effect ()
  )
)