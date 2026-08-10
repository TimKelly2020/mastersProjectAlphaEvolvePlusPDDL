(define (domain dragon_transit)
  (:requirements :strips)
  (:predicates)

  (:action wyrm_mount
    :parameters (?wyrm_p ?wyrm_a ?wyrm_c)
    :precondition ()
    :effect ()
  )

  (:action wyrm_dismount
    :parameters (?wyrm_p ?wyrm_a ?wyrm_c)
    :precondition ()
    :effect ()
  )

  (:action wyrm_glide
    :parameters (?wyrm_a ?wyrm_c1 ?wyrm_c2 ?wyrm_l1 ?wyrm_l2)
    :precondition ()
    :effect ()
  )

  (:action wyrm_blink-flight
    :parameters (?wyrm_a ?wyrm_c1 ?wyrm_c2 ?wyrm_l1 ?wyrm_l2 ?wyrm_l3)
    :precondition ()
    :effect ()
  )

  (:action wyrm_channel-mana
    :parameters (?wyrm_a ?wyrm_c ?wyrm_l ?wyrm_l1)
    :precondition ()
    :effect ()
  )
)