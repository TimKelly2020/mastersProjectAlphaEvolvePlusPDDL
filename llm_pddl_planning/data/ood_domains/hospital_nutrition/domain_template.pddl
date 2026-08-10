(define (domain hospital_nutrition)
  (:requirements :typing :equality)
  (:types med_patient med_shell-portion med_compound-portion med_capsule med_cart med_place)
  (:constants med_pharmacy - med_place)

  (:predicates)

  (:action med_compound_capsule_no_allergen
    :parameters (?med_s - med_capsule ?med_b - med_shell-portion ?med_c - med_compound-portion)
    :precondition ()
    :effect ()
  )

  (:action med_compound_capsule
    :parameters (?med_s - med_capsule ?med_b - med_shell-portion ?med_c - med_compound-portion)
    :precondition ()
    :effect ()
  )

  (:action med_put_on_cart
    :parameters (?med_s - med_capsule ?med_t - med_cart)
    :precondition ()
    :effect ()
  )

  (:action med_administer_capsule_no_allergen
    :parameters (?med_s - med_capsule ?med_c - med_patient ?med_t - med_cart ?med_p - med_place)
    :precondition ()
    :effect ()
  )

  (:action med_administer_capsule
    :parameters (?med_s - med_capsule ?med_c - med_patient ?med_t - med_cart ?med_p - med_place)
    :precondition ()
    :effect ()
  )

  (:action med_roll_cart
    :parameters (?med_t - med_cart ?med_p1 ?med_p2 - med_place)
    :precondition ()
    :effect ()
  )
)