(define (domain aviary_perches)
 (:requirements :strips :typing :action-costs)
 (:types aviary_bird aviary_perch)
 (:predicates 
    (aviary_at-perch ?aviary_bird - aviary_bird) 
    (aviary_at-perch-num ?aviary_bird - aviary_bird ?aviary_perch - aviary_perch)
    (aviary_behind-tail-bird ?aviary_bird ?front-aviary_bird - aviary_bird)
    (aviary_bird-clear ?aviary_bird - aviary_bird) 
    (aviary_perch-clear ?aviary_perch - aviary_perch)
 )

(:functions (aviary_total-cost) - aviary_number)

	(:action move-aviary_perch-to-aviary_perch
		:parameters (?aviary_bird - aviary_bird ?aviary_perchsrc ?aviary_perchdest - aviary_perch)
		:precondition (and 
			(aviary_bird-clear ?aviary_bird)
			(aviary_perch-clear ?aviary_perchdest)
			(aviary_at-perch-num ?aviary_bird ?aviary_perchsrc)
		)
		:effect (and 
			(not (aviary_perch-clear ?aviary_perchdest))
			(aviary_perch-clear ?aviary_perchsrc)
			(aviary_at-perch-num ?aviary_bird ?aviary_perchdest)
			(not (aviary_at-perch-num ?aviary_bird ?aviary_perchsrc))
                        (increase (aviary_total-cost) 1)
		)
	)

	(:action move-aviary_perch-to-aviary_bird
		:parameters (?aviary_bird - aviary_bird ?aviary_perchsrc - aviary_perch ?aviary_birddest - aviary_bird)
		:precondition (and 
			(aviary_bird-clear ?aviary_bird)
			(aviary_bird-clear ?aviary_birddest)
			(aviary_at-perch-num ?aviary_bird ?aviary_perchsrc)
			(aviary_at-perch ?aviary_birddest) 
		)
		:effect (and 
			(not (aviary_bird-clear ?aviary_birddest))
			(aviary_perch-clear ?aviary_perchsrc)
			(aviary_behind-tail-bird ?aviary_bird ?aviary_birddest)
			(not (aviary_at-perch-num ?aviary_bird ?aviary_perchsrc))
			(not (aviary_at-perch ?aviary_bird))
                        (increase (aviary_total-cost) 1)
		)
	)

	(:action move-aviary_bird-to-aviary_perch
		:parameters (?aviary_bird - aviary_bird ?aviary_birdsrc - aviary_bird ?aviary_perchdest - aviary_perch)
		:precondition (and 
			(aviary_bird-clear ?aviary_bird)
			(aviary_perch-clear ?aviary_perchdest)
			(aviary_behind-tail-bird ?aviary_bird ?aviary_birdsrc)
		)
		:effect (and 
			(not (aviary_perch-clear ?aviary_perchdest))
			(aviary_bird-clear ?aviary_birdsrc)
			(aviary_at-perch-num ?aviary_bird ?aviary_perchdest)
			(not (aviary_behind-tail-bird ?aviary_bird ?aviary_birdsrc))
			(aviary_at-perch ?aviary_bird)
                        (increase (aviary_total-cost) 1)
		)
	)

	(:action move-aviary_bird-to-aviary_bird
		:parameters (?aviary_bird - aviary_bird ?aviary_birdsrc - aviary_bird ?aviary_birddest - aviary_bird)
		:precondition (and 
			(aviary_bird-clear ?aviary_bird)
			(aviary_bird-clear ?aviary_birddest)
			(aviary_behind-tail-bird ?aviary_bird ?aviary_birdsrc)
			(aviary_at-perch ?aviary_birddest) 
		)
		:effect (and 
			(not (aviary_bird-clear ?aviary_birddest))
			(aviary_bird-clear ?aviary_birdsrc)
			(aviary_behind-tail-bird ?aviary_bird ?aviary_birddest)
			(not (aviary_behind-tail-bird ?aviary_bird ?aviary_birdsrc))
                        (increase (aviary_total-cost) 1)
		)
	)
)
