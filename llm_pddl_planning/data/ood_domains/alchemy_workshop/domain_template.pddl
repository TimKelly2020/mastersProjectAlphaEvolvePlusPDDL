(define (domain alchemy_workshop)
  (:requirements :strips :typing)
  (:types alc_glyph alc_level alc_elixir alc_fountain alc_container - alc_object
          alc_reagent alc_potion - alc_elixir
          alc_vial alc_cauldron - alc_container)
  (:predicates)

  (:action alc_invoke
    :parameters (?alc_h - alc_glyph ?alc_c - alc_container)
    :precondition ()
    :effect ()
  )

  (:action alc_stow
    :parameters (?alc_h - alc_glyph ?alc_c - alc_container)
    :precondition ()
    :effect ()
  )

  (:action alc_infuse-vial
    :parameters (?alc_s - alc_vial ?alc_i - alc_reagent ?alc_h1 ?alc_h2 - alc_glyph ?alc_d - alc_fountain)
    :precondition ()
    :effect ()
  )

  (:action alc_reinfuse-vial
    :parameters (?alc_s - alc_vial ?alc_i - alc_reagent ?alc_h1 ?alc_h2 - alc_glyph ?alc_d - alc_fountain)
    :precondition ()
    :effect ()
  )

  (:action alc_drain-alc_vial
    :parameters (?alc_h - alc_glyph ?alc_p - alc_vial ?alc_b - alc_elixir)
    :precondition ()
    :effect ()
  )

  (:action alc_purify-alc_vial
    :parameters (?alc_s - alc_vial ?alc_b - alc_elixir ?alc_h1 ?alc_h2 - alc_glyph)
    :precondition ()
    :effect ()
  )

  (:action pour-alc_vial-to-alc_purify-alc_cauldron
    :parameters (?alc_s - alc_vial ?alc_i - alc_reagent ?alc_d - alc_cauldron ?alc_h1 - alc_glyph ?alc_l ?alc_l1 - alc_level)
    :precondition ()
    :effect ()
  )

  (:action alc_decant-vial-to-tainted-cauldron
    :parameters (?alc_s - alc_vial ?alc_i - alc_reagent ?alc_d - alc_cauldron ?alc_h1 - alc_glyph ?alc_l ?alc_l1 - alc_level)
    :precondition ()
    :effect ()
  )

  (:action alc_drain-alc_cauldron
    :parameters (?alc_h - alc_glyph ?alc_s - alc_cauldron ?alc_b - alc_potion ?alc_l ?alc_l1 - alc_level)
    :precondition ()
    :effect ()
  )

  (:action alc_purify-alc_cauldron
    :parameters (?alc_h1 ?alc_h2 - alc_glyph ?alc_s - alc_cauldron)
    :precondition ()
    :effect ()
  )

  (:action alc_brew
    :parameters (?alc_b - alc_potion ?alc_d1 ?alc_d2 - alc_reagent ?alc_s - alc_cauldron ?alc_h1 ?alc_h2 - alc_glyph)
    :precondition ()
    :effect ()
  )

  (:action alc_decant-cauldron-to-vial
    :parameters (?alc_b - alc_elixir ?alc_d - alc_vial ?alc_h - alc_glyph ?alc_s - alc_cauldron ?alc_l ?alc_l1 - alc_level)
    :precondition ()
    :effect ()
  )
)