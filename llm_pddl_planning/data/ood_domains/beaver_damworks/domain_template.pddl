(define (domain beaver_damworks)
  (:requirements :typing :negative-preconditions)
  (:types
    dam_numb - dam_object
    dam_position - dam_object
  )
  (:predicates)

  (:action dam_waddle
    :parameters (?dam_from - dam_position ?dam_to - dam_position ?dam_h - dam_numb)
    :precondition ()
    :effect ()
  )

  (:action dam_waddle-up
    :parameters (?dam_from - dam_position ?dam_hfrom - dam_numb ?dam_to - dam_position ?dam_hto - dam_numb)
    :precondition ()
    :effect ()
  )

  (:action dam_waddle-down
    :parameters (?dam_from - dam_position ?dam_hfrom - dam_numb ?dam_to - dam_position ?dam_hto - dam_numb)
    :precondition ()
    :effect ()
  )

  (:action dam_place-log
    :parameters (?dam_rpos - dam_position ?dam_bpos - dam_position ?dam_hbefore - dam_numb ?dam_hafter - dam_numb)
    :precondition ()
    :effect ()
  )

  (:action dam_pull-log
    :parameters (?dam_rpos - dam_position ?dam_bpos - dam_position ?dam_hbefore - dam_numb ?dam_hafter - dam_numb)
    :precondition ()
    :effect ()
  )

  (:action dam_cut-log
    :parameters (?dam_p - dam_position)
    :precondition ()
    :effect ()
  )

  (:action dam_discard-log
    :parameters (?dam_p - dam_position)
    :precondition ()
    :effect ()
  )
)