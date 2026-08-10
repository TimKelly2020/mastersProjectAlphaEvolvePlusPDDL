(define (domain evacuation_convoy)
  (:requirements :strips :equality :typing)
  (:types convoy_shuttle convoy_shelter convoy_evacuee convoy_pair convoy_checkpoint )
  (:predicates)

  (:action convoy_pack
    :parameters (?convoy_x1 - convoy_evacuee ?convoy_x2 - convoy_checkpoint ?convoy_x3 - convoy_shelter)
    :precondition ()
    :effect ()
  )

  (:action convoy_put_up
    :parameters (?convoy_x1 - convoy_evacuee ?convoy_x2 - convoy_checkpoint ?convoy_x3 - convoy_shelter)
    :precondition ()
    :effect ()
  )

  (:action convoy_escort_passenger
    :parameters (?convoy_x1 - convoy_evacuee ?convoy_x2 - convoy_checkpoint ?convoy_x3 - convoy_checkpoint ?convoy_x4 - convoy_shuttle ?convoy_x5 - convoy_evacuee)
    :precondition ()
    :effect ()
  )

  (:action convoy_escort
    :parameters (?convoy_x1 - convoy_evacuee ?convoy_x2 - convoy_checkpoint ?convoy_x3 - convoy_checkpoint ?convoy_x4 - convoy_shuttle)
    :precondition ()
    :effect ()
  )

  (:action convoy_escort_shelter
    :parameters (?convoy_x1 - convoy_evacuee ?convoy_x2 - convoy_checkpoint ?convoy_x3 - convoy_checkpoint ?convoy_x4 - convoy_shuttle ?convoy_x5 - convoy_shelter)
    :precondition ()
    :effect ()
  )

  (:action convoy_escort_shelter_passenger
    :parameters (?convoy_x1 - convoy_evacuee ?convoy_x2 - convoy_checkpoint ?convoy_x3 - convoy_checkpoint ?convoy_x4 - convoy_shuttle ?convoy_x5 - convoy_shelter ?convoy_x6 - convoy_evacuee)
    :precondition ()
    :effect ()
  )

  (:action convoy_march_together
    :parameters (?convoy_x1 - convoy_shelter ?convoy_x2 - convoy_checkpoint ?convoy_x3 - convoy_evacuee ?convoy_x4 - convoy_checkpoint ?convoy_x5 - convoy_evacuee ?convoy_x6 - convoy_pair)
    :precondition ()
    :effect ()
  )
)