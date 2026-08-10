(define (problem weather_strips-sat-weather_x-1)
(:domain weather_balloons)
(:objects
	weather_weather-balloon0
	weather_sensor-pod0
	weather_weather-balloon1
	weather_sensor-pod1
	weather_sensor-pod2
	weather_infrared0
	weather_infrared1
	weather_thermograph2
	weather_GroundStation1
	weather_Star0
	weather_Star2
	weather_Planet3
	weather_Star4
	weather_Planet5
	weather_Star6
	weather_Star7
	weather_Phenomenon8
	weather_Phenomenon9
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_thermograph2)
	(weather_supports weather_sensor-pod0 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_Star0)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Star6)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_infrared0)
	(weather_supports weather_sensor-pod1 weather_thermograph2)
	(weather_supports weather_sensor-pod1 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_Star2)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_thermograph2)
	(weather_supports weather_sensor-pod2 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_Star2)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Star0)
	(weather_spectrum weather_infrared0)
	(weather_spectrum weather_infrared1)
	(weather_spectrum weather_thermograph2)
	(weather_wind-sector weather_GroundStation1)
	(weather_wind-sector weather_Star0)
	(weather_wind-sector weather_Star2)
	(weather_wind-sector weather_Planet3)
	(weather_wind-sector weather_Star4)
	(weather_wind-sector weather_Planet5)
	(weather_wind-sector weather_Star6)
	(weather_wind-sector weather_Star7)
	(weather_wind-sector weather_Phenomenon8)
	(weather_wind-sector weather_Phenomenon9)
)
(:goal (and
	(weather_facing weather_weather-balloon1 weather_Planet5)
	(weather_have_image weather_Planet3 weather_infrared1)
	(weather_have_image weather_Star4 weather_infrared1)
	(weather_have_image weather_Planet5 weather_thermograph2)
	(weather_have_image weather_Star6 weather_infrared1)
	(weather_have_image weather_Star7 weather_infrared0)
	(weather_have_image weather_Phenomenon8 weather_thermograph2)
	(weather_have_image weather_Phenomenon9 weather_infrared0)
))

)
