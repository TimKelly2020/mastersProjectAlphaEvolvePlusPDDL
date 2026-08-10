(define (domain weather_balloons)
(:requirements :equality :strips)
(:predicates
	 (weather_on_board ?weather_i ?weather_s) (weather_supports ?weather_i ?weather_m) (weather_facing ?weather_s ?weather_d) (weather_battery_avail ?weather_s) (weather_battery_on ?weather_i) (weather_zerod ?weather_i) (weather_have_image ?weather_d ?weather_m) (weather_calibration_storm-cell ?weather_i ?weather_d)(weather_weather-balloon ?weather_x) (weather_wind-sector ?weather_x) (weather_sensor-pod ?weather_x) (weather_spectrum ?weather_x) )
(:action weather_drift-to
 :parameters ( ?weather_s ?weather_d_new ?weather_d_prev)
 :precondition
	(and (weather_weather-balloon ?weather_s) (weather_wind-sector ?weather_d_new) (weather_wind-sector ?weather_d_prev)  (weather_facing ?weather_s ?weather_d_prev))
 :effect
	(and (weather_facing ?weather_s ?weather_d_new) (not (weather_facing ?weather_s ?weather_d_prev))))

(:action weather_energize
 :parameters ( ?weather_i ?weather_s)
 :precondition
	(and (weather_sensor-pod ?weather_i) (weather_weather-balloon ?weather_s)  (weather_on_board ?weather_i ?weather_s) (weather_battery_avail ?weather_s))
 :effect
	(and (weather_battery_on ?weather_i) (not (weather_zerod ?weather_i)) (not (weather_battery_avail ?weather_s))))

(:action weather_deenergize
 :parameters ( ?weather_i ?weather_s)
 :precondition
	(and (weather_sensor-pod ?weather_i) (weather_weather-balloon ?weather_s)  (weather_on_board ?weather_i ?weather_s) (weather_battery_on ?weather_i))
 :effect
	(and (weather_battery_avail ?weather_s) (not (weather_battery_on ?weather_i))))

(:action weather_zero
 :parameters ( ?weather_s ?weather_i ?weather_d)
 :precondition
	(and (weather_weather-balloon ?weather_s) (weather_sensor-pod ?weather_i) (weather_wind-sector ?weather_d)  (weather_on_board ?weather_i ?weather_s) (weather_calibration_storm-cell ?weather_i ?weather_d) (weather_facing ?weather_s ?weather_d) (weather_battery_on ?weather_i))
 :effect
	 (weather_zerod ?weather_i))

(:action weather_capture-reading
 :parameters ( ?weather_s ?weather_d ?weather_i ?weather_m)
 :precondition
	(and (weather_weather-balloon ?weather_s) (weather_wind-sector ?weather_d) (weather_sensor-pod ?weather_i) (weather_spectrum ?weather_m)  (weather_zerod ?weather_i) (weather_on_board ?weather_i ?weather_s) (weather_supports ?weather_i ?weather_m) (weather_battery_on ?weather_i) (weather_facing ?weather_s ?weather_d) (weather_battery_on ?weather_i))
 :effect
	 (weather_have_image ?weather_d ?weather_m))

)
