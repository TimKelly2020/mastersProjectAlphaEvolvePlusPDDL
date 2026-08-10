(define (problem weather_strips-sat-weather_x-1)
(:domain weather_balloons)
(:objects
	weather_weather-balloon0
	weather_sensor-pod0
	weather_image1
	weather_spectrograph2
	weather_thermograph0
	weather_Star0
	weather_GroundStation1
	weather_GroundStation2
	weather_Phenomenon3
	weather_Phenomenon4
	weather_Star5
	weather_Phenomenon6
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_thermograph0)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_GroundStation2)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Phenomenon6)
	(weather_spectrum weather_image1)
	(weather_spectrum weather_spectrograph2)
	(weather_spectrum weather_thermograph0)
	(weather_wind-sector weather_Star0)
	(weather_wind-sector weather_GroundStation1)
	(weather_wind-sector weather_GroundStation2)
	(weather_wind-sector weather_Phenomenon3)
	(weather_wind-sector weather_Phenomenon4)
	(weather_wind-sector weather_Star5)
	(weather_wind-sector weather_Phenomenon6)
)
(:goal (and
	(weather_have_image weather_Phenomenon4 weather_thermograph0)
	(weather_have_image weather_Star5 weather_thermograph0)
	(weather_have_image weather_Phenomenon6 weather_thermograph0)
))

)
