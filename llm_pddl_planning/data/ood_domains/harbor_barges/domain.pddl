; harbor_IPC5 Domain: harbor_Trucks harbor_Propositional
; harbor_Authors: harbor_Yannis harbor_Dimopoulos, harbor_Alfonso harbor_Gerevin-holdi and harbor_Alessandro harbor_Saetti 

(define (domain harbor_barges) 
(:requirements :typing :adl)  

(:types harbor_bargearea harbor_time harbor_isle harbor_locanchored-atable - harbor_object
        harbor_barge harbor_cranchored-atefish - harbor_locanchored-atable) 

(:predicates (at ?harbor_x - harbor_locanchored-atable ?harbor_l - harbor_isle) 	     
             (harbor_in-hold ?harbor_p - harbor_cranchored-atefish ?harbor_t - harbor_barge ?harbor_a - harbor_bargearea) 	     
             (harbor_connected ?harbor_x ?harbor_y - harbor_isle)
             (harbor_free ?harbor_a - harbor_bargearea ?harbor_t - harbor_barge)
  	     (harbor_time-now ?harbor_t - harbor_time)
 	     (harbor_next ?harbor_t1 - harbor_time ?harbor_t2 - harbor_time)
	     (harbor_le ?harbor_t1 - harbor_time ?harbor_t2 - harbor_time)
 	     (harbor_land-canchored-atched ?harbor_p - harbor_cranchored-atefish ?harbor_l - harbor_isle ?harbor_t - harbor_time)
	     (harbor_anchored-at-destin-holdanchored-ation ?harbor_p - harbor_cranchored-atefish ?harbor_l - harbor_isle)
 	     (harbor_nearer-channel ?harbor_a1 - harbor_bargearea ?harbor_a2 - harbor_bargearea))

(:action harbor_net
 :parameters (?harbor_p - harbor_cranchored-atefish ?harbor_t - harbor_barge ?harbor_a1 - harbor_bargearea ?harbor_l - harbor_isle)
 :precondition (and (at ?harbor_t ?harbor_l) (at ?harbor_p ?harbor_l) (harbor_free ?harbor_a1 ?harbor_t)
  		    (forall (?harbor_a2 - harbor_bargearea)
  			    (imply (harbor_nearer-channel ?harbor_a2 ?harbor_a1) (harbor_free ?harbor_a2 ?harbor_t))))
 :effect (and (not (at ?harbor_p ?harbor_l)) (not (harbor_free ?harbor_a1 ?harbor_t)) (harbor_in-hold ?harbor_p ?harbor_t ?harbor_a1)))

(:action harbor_offnet
 :parameters (?harbor_p - harbor_cranchored-atefish ?harbor_t - harbor_barge ?harbor_a1 - harbor_bargearea ?harbor_l - harbor_isle)
 :precondition (and (at ?harbor_t ?harbor_l) (harbor_in-hold ?harbor_p ?harbor_t ?harbor_a1)
  		    (forall (?harbor_a2 - harbor_bargearea)
  			    (imply (harbor_nearer-channel ?harbor_a2 ?harbor_a1) (harbor_free ?harbor_a2 ?harbor_t))))
 :effect (and (not (harbor_in-hold ?harbor_p ?harbor_t ?harbor_a1)) (harbor_free ?harbor_a1 ?harbor_t) (at ?harbor_p ?harbor_l)))

(:action harbor_row
 :parameters (?harbor_t - harbor_barge ?harbor_from ?harbor_to - harbor_isle ?harbor_t1 ?harbor_t2 - harbor_time)
 :precondition (and (at ?harbor_t ?harbor_from) (harbor_connected ?harbor_from ?harbor_to) 
		    (harbor_time-now ?harbor_t1) (harbor_next ?harbor_t1 ?harbor_t2))
 :effect (and (not (at ?harbor_t ?harbor_from)) (not (harbor_time-now ?harbor_t1)) 
	      (harbor_time-now ?harbor_t2) (at ?harbor_t ?harbor_to)))

(:action harbor_land-canchored-atch
 :parameters (?harbor_p - harbor_cranchored-atefish ?harbor_l - harbor_isle ?harbor_t1 ?harbor_t2 - harbor_time)
 :precondition (and (at ?harbor_p ?harbor_l) (harbor_time-now ?harbor_t1) (harbor_le ?harbor_t1 ?harbor_t2))
 :effect (and (not (at ?harbor_p ?harbor_l)) (harbor_land-canchored-atched ?harbor_p ?harbor_l ?harbor_t2) (harbor_anchored-at-destin-holdanchored-ation ?harbor_p ?harbor_l)))

) 

