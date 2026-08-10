(define (domain hiking)
  (:requirements :strips :equality :typing)
  (:types car tent person couple place)
  (:predicates)

  (:action put_down
    :parameters (?x1 - person ?x2 - place ?x3 - tent)
    :precondition ()
    :effect ()
  )

  (:action put_up
    :parameters (?x1 - person ?x2 - place ?x3 - tent)
    :precondition ()
    :effect ()
  )

  (:action drive_passenger
    :parameters (?x1 - person ?x2 - place ?x3 - place ?x4 - car ?x5 - person)
    :precondition ()
    :effect ()
  )

  (:action drive
    :parameters (?x1 - person ?x2 - place ?x3 - place ?x4 - car)
    :precondition ()
    :effect ()
  )

  (:action drive_tent
    :parameters (?x1 - person ?x2 - place ?x3 - place ?x4 - car ?x5 - tent)
    :precondition ()
    :effect ()
  )

  (:action drive_tent_passenger
    :parameters (?x1 - person ?x2 - place ?x3 - place ?x4 - car ?x5 - tent ?x6 - person)
    :precondition ()
    :effect ()
  )

  (:action walk_together
    :parameters (?x1 - tent ?x2 - place ?x3 - person ?x4 - place ?x5 - person ?x6 - couple)
    :precondition ()
    :effect ()
  )
)