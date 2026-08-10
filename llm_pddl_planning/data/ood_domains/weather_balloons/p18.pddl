(define (problem weather_strips-sat-weather_x-1)
(:domain weather_balloons)
(:objects
	weather_weather-balloon0
	weather_sensor-pod0
	weather_sensor-pod1
	weather_sensor-pod2
	weather_weather-balloon1
	weather_sensor-pod3
	weather_image1
	weather_infrared0
	weather_spectrograph2
	weather_Star1
	weather_Star2
	weather_Star0
	weather_Star3
	weather_Star4
	weather_Phenomenon5
	weather_Phenomenon6
	weather_Phenomenon7
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_spectrograph2)
	(weather_supports weather_sensor-pod0 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_Star1)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_Star2)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_infrared0)
	(weather_supports weather_sensor-pod2 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_Star0)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Star4)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_spectrograph2)
	(weather_supports weather_sensor-pod3 weather_infrared0)
	(weather_supports weather_sensor-pod3 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_Star0)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Star0)
	(weather_spectrum weather_image1)
	(weather_spectrum weather_infrared0)
	(weather_spectrum weather_spectrograph2)
	(weather_wind-sector weather_Star1)
	(weather_wind-sector weather_Star2)
	(weather_wind-sector weather_Star0)
	(weather_wind-sector weather_Star3)
	(weather_wind-sector weather_Star4)
	(weather_wind-sector weather_Phenomenon5)
	(weather_wind-sector weather_Phenomenon6)
	(weather_wind-sector weather_Phenomenon7)
)
(:goal (and
	(weather_facing weather_weather-balloon0 weather_Phenomenon5)
	(weather_have_image weather_Star3 weather_infrared0)
	(weather_have_image weather_Star4 weather_spectrograph2)
	(weather_have_image weather_Phenomenon5 weather_spectrograph2)
	(weather_have_image weather_Phenomenon7 weather_spectrograph2)
))

)
