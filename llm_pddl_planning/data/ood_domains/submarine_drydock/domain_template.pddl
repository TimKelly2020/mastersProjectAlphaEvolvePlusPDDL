(define (domain submarine_drydock)
  (:requirements :strips)
  (:predicates)

  (:action dock_sail
    :parameters (?dock_x ?dock_y ?dock_z)
    :precondition ()
    :effect ()
  )

  (:action dock_hoist-up
    :parameters (?dock_x ?dock_y ?dock_z ?dock_p)
    :precondition ()
    :effect ()
  )

  (:action dock_lower
    :parameters (?dock_x ?dock_y ?dock_z ?dock_p)
    :precondition ()
    :effect ()
  )

  (:action dock_stow
    :parameters (?dock_x ?dock_y ?dock_z ?dock_p)
    :precondition ()
    :effect ()
  )

  (:action dock_unstow
    :parameters (?dock_x ?dock_y ?dock_z ?dock_p)
    :precondition ()
    :effect ()
  )
)