(define (domain abyssal_expedition)
(:requirements :typing)
(:types abyss_submarine abyss_trench abyss_cargo-bay abyss_sonar abyss_mode abyss_mothership abyss_anomaly)

(:predicates (at ?abyss_x - abyss_submarine ?abyss_y - abyss_trench) 
             (abyss_at_mothership ?abyss_x - abyss_mothership ?abyss_y - abyss_trench)
             (abyss_can_traverse ?abyss_r - abyss_submarine ?abyss_x - abyss_trench ?abyss_y - abyss_trench)
	     (abyss_equipped_for_sediment_analysis ?abyss_r - abyss_submarine)
             (abyss_equipped_for_coral_analysis ?abyss_r - abyss_submarine)
             (abyss_equipped_for_imaging ?abyss_r - abyss_submarine)
             (abyss_empty ?abyss_s - abyss_cargo-bay)
             (abyss_have_coral_analysis ?abyss_r - abyss_submarine ?abyss_w - abyss_trench)
             (abyss_have_sediment_analysis ?abyss_r - abyss_submarine ?abyss_w - abyss_trench)
             (abyss_full ?abyss_s - abyss_cargo-bay)
	     (abyss_tuned ?abyss_c - abyss_sonar ?abyss_r - abyss_submarine) 
	     (abyss_supports ?abyss_c - abyss_sonar ?abyss_m - abyss_mode)
             (abyss_available ?abyss_r - abyss_submarine)
             (abyss_visible ?abyss_w - abyss_trench ?abyss_p - abyss_trench)
             (abyss_have_scan ?abyss_r - abyss_submarine ?abyss_o - abyss_anomaly ?abyss_m - abyss_mode)
             (abyss_uplinkd_sediment_data ?abyss_w - abyss_trench)
             (abyss_uplinkd_coral_data ?abyss_w - abyss_trench)
             (abyss_uplinkd_scan_data ?abyss_o - abyss_anomaly ?abyss_m - abyss_mode)
	     (abyss_at_sediment_specimen ?abyss_w - abyss_trench)
	     (abyss_at_coral_specimen ?abyss_w - abyss_trench)
             (abyss_visible_from ?abyss_o - abyss_anomaly ?abyss_w - abyss_trench)
	     (abyss_cargo-bay_of ?abyss_s - abyss_cargo-bay ?abyss_r - abyss_submarine)
	     (abyss_calibration_target ?abyss_i - abyss_sonar ?abyss_o - abyss_anomaly)
	     (abyss_on_board ?abyss_i - abyss_sonar ?abyss_r - abyss_submarine)
	     (abyss_channel_free ?abyss_l - abyss_mothership)

)

	
(:action abyss_dive
:parameters (?abyss_x - abyss_submarine ?abyss_y - abyss_trench ?abyss_z - abyss_trench) 
:precondition (and (abyss_can_traverse ?abyss_x ?abyss_y ?abyss_z) (abyss_available ?abyss_x) (at ?abyss_x ?abyss_y) 
                (abyss_visible ?abyss_y ?abyss_z)
	    )
:effect (and (not (at ?abyss_x ?abyss_y)) (at ?abyss_x ?abyss_z)
		)
)

(:action abyss_specimen_sediment
:parameters (?abyss_x - abyss_submarine ?abyss_s - abyss_cargo-bay ?abyss_p - abyss_trench)
:precondition (and (at ?abyss_x ?abyss_p) (abyss_at_sediment_specimen ?abyss_p) (abyss_equipped_for_sediment_analysis ?abyss_x) (abyss_cargo-bay_of ?abyss_s ?abyss_x) (abyss_empty ?abyss_s)
		)
:effect (and (not (abyss_empty ?abyss_s)) (abyss_full ?abyss_s) (abyss_have_sediment_analysis ?abyss_x ?abyss_p) (not (abyss_at_sediment_specimen ?abyss_p))
		)
)

(:action abyss_specimen_coral
:parameters (?abyss_x - abyss_submarine ?abyss_s - abyss_cargo-bay ?abyss_p - abyss_trench)
:precondition (and (at ?abyss_x ?abyss_p) (abyss_at_coral_specimen ?abyss_p) (abyss_equipped_for_coral_analysis ?abyss_x) (abyss_cargo-bay_of ?abyss_s ?abyss_x)(abyss_empty ?abyss_s)
		)
:effect (and (not (abyss_empty ?abyss_s)) (abyss_full ?abyss_s) (abyss_have_coral_analysis ?abyss_x ?abyss_p) (not (abyss_at_coral_specimen ?abyss_p))
		)
)

(:action abyss_drop
:parameters (?abyss_x - abyss_submarine ?abyss_y - abyss_cargo-bay)
:precondition (and (abyss_cargo-bay_of ?abyss_y ?abyss_x) (abyss_full ?abyss_y)
		)
:effect (and (not (abyss_full ?abyss_y)) (abyss_empty ?abyss_y)
	)
)

(:action abyss_tune
 :parameters (?abyss_r - abyss_submarine ?abyss_i - abyss_sonar ?abyss_t - abyss_anomaly ?abyss_w - abyss_trench)
 :precondition (and (abyss_equipped_for_imaging ?abyss_r) (abyss_calibration_target ?abyss_i ?abyss_t) (at ?abyss_r ?abyss_w) (abyss_visible_from ?abyss_t ?abyss_w)(abyss_on_board ?abyss_i ?abyss_r)
		)
 :effect (abyss_tuned ?abyss_i ?abyss_r) 
)




(:action abyss_scan-anomaly
 :parameters (?abyss_r - abyss_submarine ?abyss_p - abyss_trench ?abyss_o - abyss_anomaly ?abyss_i - abyss_sonar ?abyss_m - abyss_mode)
 :precondition (and (abyss_tuned ?abyss_i ?abyss_r)
			 (abyss_on_board ?abyss_i ?abyss_r)
                      (abyss_equipped_for_imaging ?abyss_r)
                      (abyss_supports ?abyss_i ?abyss_m)
			  (abyss_visible_from ?abyss_o ?abyss_p)
                     (at ?abyss_r ?abyss_p)
               )
 :effect (and (abyss_have_scan ?abyss_r ?abyss_o ?abyss_m)(not (abyss_tuned ?abyss_i ?abyss_r))
		)
)


(:action abyss_uplink_sediment_data
 :parameters (?abyss_r - abyss_submarine ?abyss_l - abyss_mothership ?abyss_p - abyss_trench ?abyss_x - abyss_trench ?abyss_y - abyss_trench)
 :precondition (and (at ?abyss_r ?abyss_x)(abyss_at_mothership ?abyss_l ?abyss_y)(abyss_have_sediment_analysis ?abyss_r ?abyss_p) 
                   (abyss_visible ?abyss_x ?abyss_y)(abyss_available ?abyss_r)(abyss_channel_free ?abyss_l)
            )
 :effect (and (not (abyss_available ?abyss_r))(not (abyss_channel_free ?abyss_l))(abyss_channel_free ?abyss_l)
		(abyss_uplinkd_sediment_data ?abyss_p)(abyss_available ?abyss_r)
	)
)

(:action abyss_uplink_coral_data
 :parameters (?abyss_r - abyss_submarine ?abyss_l - abyss_mothership ?abyss_p - abyss_trench ?abyss_x - abyss_trench ?abyss_y - abyss_trench)
 :precondition (and (at ?abyss_r ?abyss_x)(abyss_at_mothership ?abyss_l ?abyss_y)(abyss_have_coral_analysis ?abyss_r ?abyss_p)
                   (abyss_visible ?abyss_x ?abyss_y)(abyss_available ?abyss_r)(abyss_channel_free ?abyss_l)
            )
 :effect (and (not (abyss_available ?abyss_r))(not (abyss_channel_free ?abyss_l))(abyss_channel_free ?abyss_l)(abyss_uplinkd_coral_data ?abyss_p)(abyss_available ?abyss_r)
          )
)


(:action abyss_uplink_scan_data
 :parameters (?abyss_r - abyss_submarine ?abyss_l - abyss_mothership ?abyss_o - abyss_anomaly ?abyss_m - abyss_mode ?abyss_x - abyss_trench ?abyss_y - abyss_trench)
 :precondition (and (at ?abyss_r ?abyss_x)(abyss_at_mothership ?abyss_l ?abyss_y)(abyss_have_scan ?abyss_r ?abyss_o ?abyss_m)(abyss_visible ?abyss_x ?abyss_y)(abyss_available ?abyss_r)(abyss_channel_free ?abyss_l)
            )
 :effect (and (not (abyss_available ?abyss_r))(not (abyss_channel_free ?abyss_l))(abyss_channel_free ?abyss_l)(abyss_uplinkd_scan_data ?abyss_o ?abyss_m)(abyss_available ?abyss_r)
          )
)

)
