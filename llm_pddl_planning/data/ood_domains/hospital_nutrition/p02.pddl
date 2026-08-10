; med_patient-snack med_task med_with 7 med_patientren and 0.4 med_allergen med_factor 
; med_constant med_factor med_of 1.3
; med_random med_seed: 234324

(define (problem med_prob-dose)
  (:domain hospital_nutrition)
  (:objects
    med_patient1 med_patient2 med_patient3 med_patient4 med_patient5 med_patient6 med_patient7 - med_patient
    med_shell1 med_shell2 med_shell3 med_shell4 med_shell5 med_shell6 med_shell7 - med_shell-portion
    med_compound1 med_compound2 med_compound3 med_compound4 med_compound5 med_compound6 med_compound7 - med_compound-portion
    med_cart1 med_cart2 - med_cart
    med_ward1 med_ward2 med_ward3 - med_place
    med_sandw1 med_sandw2 med_sandw3 med_sandw4 med_sandw5 med_sandw6 med_sandw7 med_sandw8 med_sandw9 med_sandw10 - med_capsule
  )
  (:init
     (at med_cart1 med_pharmacy)
     (at med_cart2 med_pharmacy)
     (med_at_pharmacy_shell med_shell1)
     (med_at_pharmacy_shell med_shell2)
     (med_at_pharmacy_shell med_shell3)
     (med_at_pharmacy_shell med_shell4)
     (med_at_pharmacy_shell med_shell5)
     (med_at_pharmacy_shell med_shell6)
     (med_at_pharmacy_shell med_shell7)
     (med_at_pharmacy_compound med_compound1)
     (med_at_pharmacy_compound med_compound2)
     (med_at_pharmacy_compound med_compound3)
     (med_at_pharmacy_compound med_compound4)
     (med_at_pharmacy_compound med_compound5)
     (med_at_pharmacy_compound med_compound6)
     (med_at_pharmacy_compound med_compound7)
     (med_no_allergen_shell med_shell2)
     (med_no_allergen_shell med_shell6)
     (med_no_allergen_compound med_compound3)
     (med_no_allergen_compound med_compound7)
     (med_sensitive_allergen med_patient1)
     (med_sensitive_allergen med_patient5)
     (med_not_sensitive_allergen med_patient2)
     (med_not_sensitive_allergen med_patient3)
     (med_not_sensitive_allergen med_patient4)
     (med_not_sensitive_allergen med_patient6)
     (med_not_sensitive_allergen med_patient7)
     (med_queued med_patient1 med_ward2)
     (med_queued med_patient2 med_ward1)
     (med_queued med_patient3 med_ward3)
     (med_queued med_patient4 med_ward2)
     (med_queued med_patient5 med_ward1)
     (med_queued med_patient6 med_ward1)
     (med_queued med_patient7 med_ward2)
     (med_notexist med_sandw1)
     (med_notexist med_sandw2)
     (med_notexist med_sandw3)
     (med_notexist med_sandw4)
     (med_notexist med_sandw5)
     (med_notexist med_sandw6)
     (med_notexist med_sandw7)
     (med_notexist med_sandw8)
     (med_notexist med_sandw9)
     (med_notexist med_sandw10)
  )
  (:goal
    (and
     (med_administerd med_patient1)
     (med_administerd med_patient2)
     (med_administerd med_patient3)
     (med_administerd med_patient4)
     (med_administerd med_patient5)
     (med_administerd med_patient6)
     (med_administerd med_patient7)
    )
  )
)
