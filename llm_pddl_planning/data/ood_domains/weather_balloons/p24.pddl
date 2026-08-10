(define (problem weather_strips-sat-weather_x-1)
(:domain weather_balloons)
(:objects
	weather_weather-balloon0
	weather_sensor-pod0
	weather_sensor-pod1
	weather_sensor-pod2
	weather_weather-balloon1
	weather_sensor-pod3
	weather_sensor-pod4
	weather_sensor-pod5
	weather_weather-balloon2
	weather_sensor-pod6
	weather_weather-balloon3
	weather_sensor-pod7
	weather_weather-balloon4
	weather_sensor-pod8
	weather_sensor-pod9
	weather_sensor-pod10
	weather_spectrograph0
	weather_image3
	weather_image4
	weather_infrared1
	weather_image2
	weather_Star4
	weather_Star3
	weather_GroundStation1
	weather_Star0
	weather_Star2
	weather_Planet5
	weather_Phenomenon6
	weather_Phenomenon7
	weather_Phenomenon8
	weather_Star9
	weather_Planet10
	weather_Planet11
	weather_Phenomenon12
	weather_Phenomenon13
	weather_Star14
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_infrared1)
	(weather_supports weather_sensor-pod0 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_Star3)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_image4)
	(weather_supports weather_sensor-pod1 weather_image2)
	(weather_supports weather_sensor-pod1 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_Star4)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_Star2)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Star0)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_image2)
	(weather_supports weather_sensor-pod3 weather_image3)
	(weather_supports weather_sensor-pod3 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_Star2)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_image3)
	(weather_supports weather_sensor-pod4 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_Star3)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_image4)
	(weather_supports weather_sensor-pod5 weather_infrared1)
	(weather_supports weather_sensor-pod5 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_Star3)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Planet11)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_image2)
	(weather_supports weather_sensor-pod6 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_Star2)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Phenomenon6)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_image3)
	(weather_supports weather_sensor-pod7 weather_spectrograph0)
	(weather_supports weather_sensor-pod7 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_Star0)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Planet10)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_image4)
	(weather_supports weather_sensor-pod8 weather_infrared1)
	(weather_supports weather_sensor-pod8 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_Star0)
	(weather_sensor-pod weather_sensor-pod10)
	(weather_supports weather_sensor-pod10 weather_image2)
	(weather_supports weather_sensor-pod10 weather_infrared1)
	(weather_supports weather_sensor-pod10 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod10 weather_Star2)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod10 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Star9)
	(weather_spectrum weather_spectrograph0)
	(weather_spectrum weather_image3)
	(weather_spectrum weather_image4)
	(weather_spectrum weather_infrared1)
	(weather_spectrum weather_image2)
	(weather_wind-sector weather_Star4)
	(weather_wind-sector weather_Star3)
	(weather_wind-sector weather_GroundStation1)
	(weather_wind-sector weather_Star0)
	(weather_wind-sector weather_Star2)
	(weather_wind-sector weather_Planet5)
	(weather_wind-sector weather_Phenomenon6)
	(weather_wind-sector weather_Phenomenon7)
	(weather_wind-sector weather_Phenomenon8)
	(weather_wind-sector weather_Star9)
	(weather_wind-sector weather_Planet10)
	(weather_wind-sector weather_Planet11)
	(weather_wind-sector weather_Phenomenon12)
	(weather_wind-sector weather_Phenomenon13)
	(weather_wind-sector weather_Star14)
)
(:goal (and
	(weather_facing weather_weather-balloon0 weather_Phenomenon7)
	(weather_facing weather_weather-balloon3 weather_Star9)
	(weather_facing weather_weather-balloon4 weather_Planet5)
	(weather_have_image weather_Planet5 weather_image2)
	(weather_have_image weather_Phenomenon6 weather_image3)
	(weather_have_image weather_Phenomenon7 weather_infrared1)
	(weather_have_image weather_Phenomenon8 weather_image2)
	(weather_have_image weather_Star9 weather_image3)
	(weather_have_image weather_Planet10 weather_image4)
	(weather_have_image weather_Planet11 weather_spectrograph0)
	(weather_have_image weather_Phenomenon12 weather_image3)
	(weather_have_image weather_Phenomenon13 weather_spectrograph0)
	(weather_have_image weather_Star14 weather_image4)
))

)
