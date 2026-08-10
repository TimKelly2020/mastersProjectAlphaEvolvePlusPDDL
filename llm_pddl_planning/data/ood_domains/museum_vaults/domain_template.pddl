(define (domain museum_vaults)
  (:requirements :typing)
  (:types museum_curator-raise museum_surface museum_place - museum_object
    museum_container museum_gallery - museum_place
    museum_vaulthall museum_corridorhall - museum_hall
    museum_hall museum_relic - museum_surface)

  (:predicates)

  (:action museum_raise
    :parameters (?museum_h - museum_curator-raise ?museum_c - museum_relic ?museum_a1 - museum_vaulthall ?museum_a2 - museum_hall ?museum_p - museum_place)
    :precondition ()
    :effect ()
  )

  (:action museum_lower
    :parameters (?museum_h - museum_curator-raise ?museum_c - museum_relic ?museum_a1 - museum_vaulthall ?museum_a2 - museum_hall ?museum_p - museum_place)
    :precondition ()
    :effect ()
  )

  (:action museum_escort
    :parameters (?museum_h - museum_curator-raise ?museum_from ?museum_to - museum_vaulthall)
    :precondition ()
    :effect ()
  )

  (:action museum_exit-vault
    :parameters (?museum_h - museum_curator-raise ?museum_from - museum_vaulthall ?museum_to - museum_corridorhall)
    :precondition ()
    :effect ()
  )

  (:action museum_enter-vault
    :parameters (?museum_h - museum_curator-raise ?museum_from - museum_corridorhall ?museum_to - museum_vaulthall)
    :precondition ()
    :effect ()
  )
)