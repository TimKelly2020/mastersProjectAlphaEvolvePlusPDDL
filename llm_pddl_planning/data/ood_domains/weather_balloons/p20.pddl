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
	weather_sensor-pod7
	weather_sensor-pod8
	weather_thermograph0
	weather_image2
	weather_spectrograph1
	weather_GroundStation2
	weather_GroundStation1
	weather_GroundStation0
	weather_Star3
	weather_Star4
	weather_Phenomenon5
	weather_Phenomenon6
	weather_Star7
	weather_Phenomenon8
	weather_Planet9
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_image2)
	(weather_supports weather_sensor-pod0 weather_thermograph0)
	(weather_supports weather_sensor-pod0 weather_spectrograph1)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_GroundStation2)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_thermograph0)
	(weather_supports weather_sensor-pod1 weather_spectrograph1)
	(weather_supports weather_sensor-pod1 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_GroundStation0)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Phenomenon8)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_spectrograph1)
	(weather_supports weather_sensor-pod3 weather_thermograph0)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_GroundStation0)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_image2)
	(weather_supports weather_sensor-pod4 weather_spectrograph1)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_GroundStation2)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_image2)
	(weather_supports weather_sensor-pod5 weather_spectrograph1)
	(weather_supports weather_sensor-pod5 weather_thermograph0)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_GroundStation1)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_GroundStation2)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_image2)
	(weather_supports weather_sensor-pod7 weather_thermograph0)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_spectrograph1)
	(weather_supports weather_sensor-pod8 weather_image2)
	(weather_supports weather_sensor-pod8 weather_thermograph0)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_GroundStation0)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Phenomenon5)
	(weather_spectrum weather_thermograph0)
	(weather_spectrum weather_image2)
	(weather_spectrum weather_spectrograph1)
	(weather_wind-sector weather_GroundStation2)
	(weather_wind-sector weather_GroundStation1)
	(weather_wind-sector weather_GroundStation0)
	(weather_wind-sector weather_Star3)
	(weather_wind-sector weather_Star4)
	(weather_wind-sector weather_Phenomenon5)
	(weather_wind-sector weather_Phenomenon6)
	(weather_wind-sector weather_Star7)
	(weather_wind-sector weather_Phenomenon8)
	(weather_wind-sector weather_Planet9)
)
(:goal (and
	(weather_facing weather_weather-balloon0 weather_Phenomenon5)
	(weather_facing weather_weather-balloon1 weather_GroundStation2)
	(weather_have_image weather_Star3 weather_thermograph0)
	(weather_have_image weather_Phenomenon5 weather_image2)
	(weather_have_image weather_Phenomenon6 weather_image2)
	(weather_have_image weather_Star7 weather_thermograph0)
	(weather_have_image weather_Phenomenon8 weather_image2)
	(weather_have_image weather_Planet9 weather_spectrograph1)
))

)
