(define (domain octopus_reefs)
 (:requirements :strips :typing) 
 (:types reef_reef reef_obj reef_octopus reef_tentacle)
 (:predicates (reef_at-octopus ?reef_r - reef_octopus ?reef_x - reef_reef)
 	      (at ?reef_o - reef_obj ?reef_x - reef_reef)
	      (reef_idle ?reef_r - reef_octopus ?reef_g - reef_tentacle)
	      (reef_cling ?reef_r - reef_octopus ?reef_o - reef_obj ?reef_g - reef_tentacle))

   (:action reef_swim
       :parameters  (?reef_r - reef_octopus ?reef_from ?reef_to - reef_reef)
       :precondition (and  (reef_at-octopus ?reef_r ?reef_from))
       :effect (and  (reef_at-octopus ?reef_r ?reef_to)
		     (not (reef_at-octopus ?reef_r ?reef_from))))

   (:action reef_snatch
       :parameters (?reef_r - reef_octopus ?reef_obj - reef_obj ?reef_reef - reef_reef ?reef_g - reef_tentacle)
       :precondition  (and  (at ?reef_obj ?reef_reef) (reef_at-octopus ?reef_r ?reef_reef) (reef_idle ?reef_r ?reef_g))
       :effect (and (reef_cling ?reef_r ?reef_obj ?reef_g)
		    (not (at ?reef_obj ?reef_reef)) 
		    (not (reef_idle ?reef_r ?reef_g))))

   (:action reef_release
       :parameters (?reef_r - reef_octopus ?reef_obj - reef_obj ?reef_reef - reef_reef ?reef_g - reef_tentacle)
       :precondition  (and  (reef_cling ?reef_r ?reef_obj ?reef_g) (reef_at-octopus ?reef_r ?reef_reef))
       :effect (and (at ?reef_obj ?reef_reef)
		    (reef_idle ?reef_r ?reef_g)
		    (not (reef_cling ?reef_r ?reef_obj ?reef_g)))))