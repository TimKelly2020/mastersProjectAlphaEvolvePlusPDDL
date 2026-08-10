(define (problem weather_strips-sat-weather_x-1)
(:domain weather_balloons)
(:objects
	weather_weather-balloon0
	weather_sensor-pod0
	weather_weather-balloon1
	weather_sensor-pod1
	weather_sensor-pod2
	weather_sensor-pod3
	weather_weather-balloon2
	weather_sensor-pod4
	weather_sensor-pod5
	weather_sensor-pod6
	weather_weather-balloon3
	weather_sensor-pod7
	weather_weather-balloon4
	weather_sensor-pod8
	weather_thermograph2
	weather_image3
	weather_infrared1
	weather_spectrograph4
	weather_infrared0
	weather_Star1
	weather_Star4
	weather_Star0
	weather_GroundStation3
	weather_Star2
	weather_Star5
	weather_Planet6
	weather_Phenomenon7
	weather_Star8
	weather_Phenomenon9
	weather_Star10
	weather_Star11
	weather_Star12
	weather_Planet13
	weather_Planet14
	weather_Phenomenon15
	weather_Planet16
	weather_Star17
	weather_Star18
	weather_Planet19
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_spectrograph4)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_Star0)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Star8)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_infrared0)
	(weather_supports weather_sensor-pod1 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_GroundStation3)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_infrared1)
	(weather_supports weather_sensor-pod2 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_Star2)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_spectrograph4)
	(weather_supports weather_sensor-pod3 weather_infrared1)
	(weather_supports weather_sensor-pod3 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_Star0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_GroundStation3)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_infrared1)
	(weather_supports weather_sensor-pod4 weather_image3)
	(weather_supports weather_sensor-pod4 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_Star2)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_thermograph2)
	(weather_supports weather_sensor-pod5 weather_spectrograph4)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_Star0)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_GroundStation3)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Star4)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_Star2)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Phenomenon9)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_infrared0)
	(weather_supports weather_sensor-pod8 weather_spectrograph4)
	(weather_supports weather_sensor-pod8 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_Star2)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Phenomenon9)
	(weather_spectrum weather_thermograph2)
	(weather_spectrum weather_image3)
	(weather_spectrum weather_infrared1)
	(weather_spectrum weather_spectrograph4)
	(weather_spectrum weather_infrared0)
	(weather_wind-sector weather_Star1)
	(weather_wind-sector weather_Star4)
	(weather_wind-sector weather_Star0)
	(weather_wind-sector weather_GroundStation3)
	(weather_wind-sector weather_Star2)
	(weather_wind-sector weather_Star5)
	(weather_wind-sector weather_Planet6)
	(weather_wind-sector weather_Phenomenon7)
	(weather_wind-sector weather_Star8)
	(weather_wind-sector weather_Phenomenon9)
	(weather_wind-sector weather_Star10)
	(weather_wind-sector weather_Star11)
	(weather_wind-sector weather_Star12)
	(weather_wind-sector weather_Planet13)
	(weather_wind-sector weather_Planet14)
	(weather_wind-sector weather_Phenomenon15)
	(weather_wind-sector weather_Planet16)
	(weather_wind-sector weather_Star17)
	(weather_wind-sector weather_Star18)
	(weather_wind-sector weather_Planet19)
)
(:goal (and
	(weather_facing weather_weather-balloon0 weather_Phenomenon9)
	(weather_facing weather_weather-balloon1 weather_Star4)
	(weather_facing weather_weather-balloon4 weather_Star11)
	(weather_have_image weather_Star5 weather_image3)
	(weather_have_image weather_Planet6 weather_infrared1)
	(weather_have_image weather_Phenomenon7 weather_infrared1)
	(weather_have_image weather_Star8 weather_image3)
	(weather_have_image weather_Star10 weather_thermograph2)
	(weather_have_image weather_Star11 weather_infrared1)
	(weather_have_image weather_Planet13 weather_spectrograph4)
	(weather_have_image weather_Planet14 weather_thermograph2)
	(weather_have_image weather_Phenomenon15 weather_infrared0)
	(weather_have_image weather_Planet16 weather_image3)
	(weather_have_image weather_Star17 weather_infrared0)
))

)
