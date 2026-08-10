(define (domain concert_production)
  (:requirements :typing :adl)
  (:types stage_setlist stage_act stage_count)
  (:predicates)

  (:action stage_setup-stage-rig
    :parameters (?stage_p - stage_act ?stage_avail - stage_count)
    :precondition ()
    :effect ()
  )

  (:action stage_perform-act
    :parameters (?stage_p - stage_act ?stage_avail - stage_count)
    :precondition ()
    :effect ()
  )

  (:action start-stage_setlist
    :parameters (?stage_o - stage_setlist ?stage_avail ?new-stage_avail - stage_count)
    :precondition ()
    :effect ()
  )

  (:action ship-stage_setlist
    :parameters (?stage_o - stage_setlist ?stage_avail ?new-stage_avail - stage_count)
    :precondition ()
    :effect ()
  )

  (:action stage_open-new-stack
    :parameters (?stage_open ?stage_new-stage_open - stage_count)
    :precondition ()
    :effect ()
  )
)