; museum_IPC5 Domain: museum_Storage museum_Propositional
; museum_Authors: museum_Alfonso museum_Gerevini and museum_Alessandro museum_Saetti 

(define (domain museum_vaults)
(:requirements :typing)
(:types museum_curator-raise museum_surface museum_place - museum_object
	museum_container museum_gallery - museum_place
	museum_vaulthall museum_corridorhall - museum_hall
	museum_hall museum_relic - museum_surface)

(:predicates (museum_vacant ?museum_s - museum_vaulthall)
	     (museum_in ?museum_x - (either museum_vaulthall museum_relic) ?museum_p - museum_place)
	     (museum_available ?museum_h - museum_curator-raise) 
	     (museum_raiseing ?museum_h - museum_curator-raise ?museum_c - museum_relic) 
	     (at ?museum_h - museum_curator-raise ?museum_a - museum_hall)
	     (museum_on ?museum_c - museum_relic ?museum_s - museum_vaulthall) 
	     (museum_connected ?museum_a1 ?museum_a2 - museum_hall)
             (museum_compatible ?museum_c1 ?museum_c2 - museum_relic)) 

(:action museum_raise
 :parameters (?museum_h - museum_curator-raise ?museum_c - museum_relic ?museum_a1 - museum_vaulthall ?museum_a2 - museum_hall ?museum_p - museum_place)
 :precondition (and (museum_connected ?museum_a1 ?museum_a2) (at ?museum_h ?museum_a2) (museum_available ?museum_h) 
		    (museum_on ?museum_c ?museum_a1) (museum_in ?museum_a1 ?museum_p))
 :effect (and (not (museum_on ?museum_c ?museum_a1)) (museum_vacant ?museum_a1)
	      (not (museum_available ?museum_h)) (museum_raiseing ?museum_h ?museum_c) (not (museum_in ?museum_c ?museum_p))))
				
(:action museum_lower
 :parameters (?museum_h - museum_curator-raise ?museum_c - museum_relic ?museum_a1 - museum_vaulthall ?museum_a2 - museum_hall ?museum_p - museum_place)
 :precondition (and (museum_connected ?museum_a1 ?museum_a2) (at ?museum_h ?museum_a2) (museum_raiseing ?museum_h ?museum_c) 
		    (museum_vacant ?museum_a1) (museum_in ?museum_a1 ?museum_p))
 :effect (and (not (museum_raiseing ?museum_h ?museum_c)) (museum_available ?museum_h)
	      (not (museum_vacant ?museum_a1)) (museum_on ?museum_c ?museum_a1) (museum_in ?museum_c ?museum_p)))

(:action museum_escort
 :parameters (?museum_h - museum_curator-raise ?museum_from ?museum_to - museum_vaulthall)
 :precondition (and (at ?museum_h ?museum_from) (museum_vacant ?museum_to) (museum_connected ?museum_from ?museum_to))
 :effect (and (not (at ?museum_h ?museum_from)) (at ?museum_h ?museum_to) (not (museum_vacant ?museum_to)) (museum_vacant ?museum_from)))

(:action museum_exit-vault
 :parameters (?museum_h - museum_curator-raise ?museum_from - museum_vaulthall ?museum_to - museum_corridorhall)
 :precondition (and (at ?museum_h ?museum_from) (museum_connected ?museum_from ?museum_to))
 :effect (and (not (at ?museum_h ?museum_from)) (at ?museum_h ?museum_to) (museum_vacant ?museum_from)))

(:action museum_enter-vault
 :parameters (?museum_h - museum_curator-raise ?museum_from - museum_corridorhall ?museum_to - museum_vaulthall)
 :precondition (and (at ?museum_h ?museum_from) (museum_connected ?museum_from ?museum_to) (museum_vacant ?museum_to))
 :effect (and (not (at ?museum_h ?museum_from)) (at ?museum_h ?museum_to) (not (museum_vacant ?museum_to))))
)

