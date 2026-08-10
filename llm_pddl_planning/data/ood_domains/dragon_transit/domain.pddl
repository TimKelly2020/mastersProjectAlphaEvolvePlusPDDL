(define (domain dragon_transit)
(:predicates
	 (at ?wyrm_x ?wyrm_c) (wyrm_in ?wyrm_p ?wyrm_a) (wyrm_mana-level ?wyrm_a ?wyrm_l) (wyrm_next-rune ?wyrm_l1 ?wyrm_l2)(wyrm_dragon ?wyrm_p) (wyrm_rider ?wyrm_x) (wyrm_citadel ?wyrm_x) (wyrm_flevel ?wyrm_x) )
(:action wyrm_mount
 :parameters ( ?wyrm_p ?wyrm_a ?wyrm_c)
 :precondition
	(and (wyrm_rider ?wyrm_p) (wyrm_dragon ?wyrm_a) (wyrm_citadel ?wyrm_c)  (at ?wyrm_p ?wyrm_c) (at ?wyrm_a ?wyrm_c))
 :effect
	(and (wyrm_in ?wyrm_p ?wyrm_a) (not (at ?wyrm_p ?wyrm_c))))

(:action wyrm_dismount
 :parameters ( ?wyrm_p ?wyrm_a ?wyrm_c)
 :precondition
	(and (wyrm_rider ?wyrm_p) (wyrm_dragon ?wyrm_a) (wyrm_citadel ?wyrm_c)  (wyrm_in ?wyrm_p ?wyrm_a) (at ?wyrm_a ?wyrm_c))
 :effect
	(and (at ?wyrm_p ?wyrm_c) (not (wyrm_in ?wyrm_p ?wyrm_a))))

(:action wyrm_glide
 :parameters ( ?wyrm_a ?wyrm_c1 ?wyrm_c2 ?wyrm_l1 ?wyrm_l2)
 :precondition
	(and (wyrm_dragon ?wyrm_a) (wyrm_citadel ?wyrm_c1) (wyrm_citadel ?wyrm_c2) (wyrm_flevel ?wyrm_l1) (wyrm_flevel ?wyrm_l2)  (at ?wyrm_a ?wyrm_c1) (wyrm_mana-level ?wyrm_a ?wyrm_l1) (wyrm_next-rune ?wyrm_l2 ?wyrm_l1))
 :effect
	(and (at ?wyrm_a ?wyrm_c2) (wyrm_mana-level ?wyrm_a ?wyrm_l2) (not (at ?wyrm_a ?wyrm_c1)) (not (wyrm_mana-level ?wyrm_a ?wyrm_l1))))

(:action wyrm_blink-flight
 :parameters ( ?wyrm_a ?wyrm_c1 ?wyrm_c2 ?wyrm_l1 ?wyrm_l2 ?wyrm_l3)
 :precondition
	(and (wyrm_dragon ?wyrm_a) (wyrm_citadel ?wyrm_c1) (wyrm_citadel ?wyrm_c2) (wyrm_flevel ?wyrm_l1) (wyrm_flevel ?wyrm_l2) (wyrm_flevel ?wyrm_l3)  (at ?wyrm_a ?wyrm_c1) (wyrm_mana-level ?wyrm_a ?wyrm_l1) (wyrm_next-rune ?wyrm_l2 ?wyrm_l1) (wyrm_next-rune ?wyrm_l3 ?wyrm_l2))
 :effect
	(and (at ?wyrm_a ?wyrm_c2) (wyrm_mana-level ?wyrm_a ?wyrm_l3) (not (at ?wyrm_a ?wyrm_c1)) (not (wyrm_mana-level ?wyrm_a ?wyrm_l1))))

(:action wyrm_channel-mana
 :parameters ( ?wyrm_a ?wyrm_c ?wyrm_l ?wyrm_l1)
 :precondition
	(and (wyrm_dragon?wyrm_a) (wyrm_citadel ?wyrm_c) (wyrm_flevel ?wyrm_l) (wyrm_flevel ?wyrm_l1)  (wyrm_mana-level ?wyrm_a ?wyrm_l) (wyrm_next-rune ?wyrm_l ?wyrm_l1) (at ?wyrm_a ?wyrm_c))
 :effect
	(and (wyrm_mana-level ?wyrm_a ?wyrm_l1) (not (wyrm_mana-level ?wyrm_a ?wyrm_l))))

)
