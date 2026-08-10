(define (domain arcade_questnight)
  (:requirements :strips)
  (:predicates)

  (:action rewind-arcade_quest-2
    :parameters ()
    :precondition ()
    :effect ()
  )

  (:action rewind-arcade_quest
    :parameters ()
    :precondition ()
    :effect ()
  )

  (:action arcade_reset-timer
    :parameters ()
    :precondition ()
    :effect ()
  )

  (:action get-arcade_tokens
    :parameters (?arcade_x)
    :precondition ()
    :effect ()
  )

  (:action get-arcade_boost
    :parameters (?arcade_x)
    :precondition ()
    :effect ()
  )

  (:action arcade_collect-soda-orb
    :parameters (?arcade_x)
    :precondition ()
    :effect ()
  )

  (:action get-arcade_amber-snack
    :parameters (?arcade_x)
    :precondition ()
    :effect ()
  )

  (:action get-arcade_rune-crisps
    :parameters (?arcade_x)
    :precondition ()
    :effect ()
  )
)