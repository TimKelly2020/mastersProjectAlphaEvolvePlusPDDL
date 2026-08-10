(define (domain mythic_relics)
  (:requirements :strips)
  (:predicates)

  (:action myth_bcarried-ind-wyrm
    :parameters (?myth_obj ?myth_wyrm ?myth_loc)
    :precondition ()
    :effect ()
  )

  (:action load-myth_gryphon
    :parameters (?myth_obj ?myth_gryphon ?myth_loc)
    :precondition ()
    :effect ()
  )

  (:action unload-myth_wyrm
    :parameters (?myth_obj ?myth_wyrm ?myth_loc)
    :precondition ()
    :effect ()
  )

  (:action unload-myth_gryphon
    :parameters (?myth_obj ?myth_gryphon ?myth_loc)
    :precondition ()
    :effect ()
  )

  (:action myth_prowl-wyrm
    :parameters (?myth_wyrm ?myth_loc-from ?myth_loc-to ?myth_kcarried-ingdom)
    :precondition ()
    :effect ()
  )

  (:action fly-myth_gryphon
    :parameters (?myth_gryphon ?myth_loc-from ?myth_loc-to)
    :precondition ()
    :effect ()
  )
)