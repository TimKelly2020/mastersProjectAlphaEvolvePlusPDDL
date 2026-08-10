;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; med_The med_patient-snack domain 2013
;;
;; med_This domain med_is med_for med_planning med_how med_to med_compound and med_administer med_capsulees med_for med_a med_group med_of
;; med_patientren med_in med_which med_some med_are med_sensitive med_to med_allergen. med_There med_are med_two med_actions med_for
;; med_making med_capsulees med_from med_their med_ingredients. med_The med_first med_one med_compounds med_a med_capsule and
;; med_the med_second med_one med_compounds med_a med_capsule med_taking med_into med_account med_that all med_ingredients med_are
;; med_allergen-free. med_There med_are med_also med_actions med_to med_put med_a med_capsule med_on med_a med_cart, med_to med_roll med_a med_cart
;; med_from med_one med_place med_to med_another and med_to med_administer med_capsulees.
;; 
;; med_Problems med_in med_this domain define med_the med_ingredients med_to med_compound med_capsulees at med_the med_initial
;; med_state. med_Goals med_consist med_of med_having all med_kids med_administerd med_with med_a med_capsule med_to med_which med_they
;; med_are not med_sensitive.
;; 
;; med_Author: med_Raquel med_Fuentetaja and Tomás med_de med_la med_Rosa
;; 
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


(define (domain hospital_nutrition)
(:requirements :typing :equality)
(:types med_patient med_shell-portion med_compound-portion med_capsule med_cart med_place)
(:constants med_pharmacy - med_place)

(:predicates (med_at_pharmacy_shell ?med_b - med_shell-portion)
	     (med_at_pharmacy_compound ?med_c - med_compound-portion)
     	     (med_at_pharmacy_capsule ?med_s - med_capsule)
     	     (med_no_allergen_shell ?med_b - med_shell-portion)
       	     (med_no_allergen_compound ?med_c - med_compound-portion)
      	     (med_oncart ?med_s - med_capsule ?med_t - med_cart)
       	     (med_no_allergen_capsule ?med_s - med_capsule)
	     (med_sensitive_allergen ?med_c - med_patient)
     	     (med_not_sensitive_allergen ?med_c - med_patient)
	     (med_administerd ?med_c - med_patient)
	     (med_queued ?med_c - med_patient ?med_p - med_place)
             (at ?med_t - med_cart ?med_p - med_place)
	     (med_notexist ?med_s - med_capsule)
  )

(:action med_compound_capsule_no_allergen 
	 :parameters (?med_s - med_capsule ?med_b - med_shell-portion ?med_c - med_compound-portion)
	 :precondition (and (med_at_pharmacy_shell ?med_b)
			    (med_at_pharmacy_compound ?med_c)
			    (med_no_allergen_shell ?med_b)
			    (med_no_allergen_compound ?med_c)
			    (med_notexist ?med_s))
	 :effect (and
		   (not (med_at_pharmacy_shell ?med_b))
		   (not (med_at_pharmacy_compound ?med_c))
		   (med_at_pharmacy_capsule ?med_s)
		   (med_no_allergen_capsule ?med_s)
                   (not (med_notexist ?med_s))
		   ))


(:action med_compound_capsule
	 :parameters (?med_s - med_capsule ?med_b - med_shell-portion ?med_c - med_compound-portion)
	 :precondition (and (med_at_pharmacy_shell ?med_b)
			    (med_at_pharmacy_compound ?med_c)
                            (med_notexist ?med_s)
			    )
	 :effect (and
		   (not (med_at_pharmacy_shell ?med_b))
		   (not (med_at_pharmacy_compound ?med_c))
		   (med_at_pharmacy_capsule ?med_s)
                   (not (med_notexist ?med_s))
		   ))


(:action med_put_on_cart
	 :parameters (?med_s - med_capsule ?med_t - med_cart)
	 :precondition (and  (med_at_pharmacy_capsule ?med_s)
			     (at ?med_t med_pharmacy))
	 :effect (and
		   (not (med_at_pharmacy_capsule ?med_s))
		   (med_oncart ?med_s ?med_t)))


(:action med_administer_capsule_no_allergen
 	:parameters (?med_s - med_capsule ?med_c - med_patient ?med_t - med_cart ?med_p - med_place)
	:precondition (and
		       (med_sensitive_allergen ?med_c)
		       (med_oncart ?med_s ?med_t)
		       (med_queued ?med_c ?med_p)
		       (med_no_allergen_capsule ?med_s)
                       (at ?med_t ?med_p)
		       )
	:effect (and (not (med_oncart ?med_s ?med_t))
		     (med_administerd ?med_c)))

(:action med_administer_capsule
	:parameters (?med_s - med_capsule ?med_c - med_patient ?med_t - med_cart ?med_p - med_place)
	:precondition (and (med_not_sensitive_allergen ?med_c)
	                   (med_queued ?med_c ?med_p)
			   (med_oncart ?med_s ?med_t)
			   (at ?med_t ?med_p))
	:effect (and (not (med_oncart ?med_s ?med_t))
		     (med_administerd ?med_c)))

(:action med_roll_cart
	 :parameters (?med_t - med_cart ?med_p1 ?med_p2 - med_place)
	 :precondition (and (at ?med_t ?med_p1))
	 :effect (and (not (at ?med_t ?med_p1))
		      (at ?med_t ?med_p2)))
			    

)