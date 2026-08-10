(define (domain parking)
  (:requirements :strips :typing :action-costs)
  (:types car curb)
  (:predicates)

  (:functions (total-cost) - number)

  (:action move-curb-to-curb
    :parameters (?car - car ?curbsrc ?curbdest - curb)
    :precondition ()
    :effect ()
  )

  (:action move-curb-to-car
    :parameters (?car - car ?curbsrc - curb ?cardest - car)
    :precondition ()
    :effect ()
  )

  (:action move-car-to-curb
    :parameters (?car - car ?carsrc - car ?curbdest - curb)
    :precondition ()
    :effect ()
  )

  (:action move-car-to-car
    :parameters (?car - car ?carsrc - car ?cardest - car)
    :precondition ()
    :effect ()
  )
)