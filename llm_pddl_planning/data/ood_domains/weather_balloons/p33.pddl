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
	weather_sensor-pod6
	weather_weather-balloon2
	weather_sensor-pod7
	weather_sensor-pod8
	weather_sensor-pod9
	weather_weather-balloon3
	weather_sensor-pod10
	weather_sensor-pod11
	weather_weather-balloon4
	weather_sensor-pod12
	weather_image1
	weather_thermograph3
	weather_thermograph0
	weather_thermograph2
	weather_thermograph4
	weather_GroundStation2
	weather_Star4
	weather_Star0
	weather_Star1
	weather_Star3
	weather_Phenomenon5
	weather_Planet6
	weather_Planet7
	weather_Star8
	weather_Star9
	weather_Star10
	weather_Planet11
	weather_Phenomenon12
	weather_Phenomenon13
	weather_Planet14
	weather_Star15
	weather_Phenomenon16
	weather_Phenomenon17
	weather_Phenomenon18
	weather_Planet19
	weather_Planet20
	weather_Phenomenon21
	weather_Star22
	weather_Planet23
	weather_Phenomenon24
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_thermograph4)
	(weather_supports weather_sensor-pod0 weather_thermograph0)
	(weather_supports weather_sensor-pod0 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_Star4)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_thermograph3)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_Star0)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_Star4)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Star8)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_thermograph3)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_Star1)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_Star1)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_thermograph3)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_Star3)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_thermograph2)
	(weather_supports weather_sensor-pod6 weather_thermograph0)
	(weather_supports weather_sensor-pod6 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_Star0)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Phenomenon21)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_thermograph0)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_Star3)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_thermograph4)
	(weather_supports weather_sensor-pod8 weather_thermograph3)
	(weather_supports weather_sensor-pod8 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_Star3)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_thermograph2)
	(weather_supports weather_sensor-pod9 weather_thermograph3)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_Star1)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Star4)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod10)
	(weather_supports weather_sensor-pod10 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod10 weather_Star3)
	(weather_sensor-pod weather_sensor-pod11)
	(weather_supports weather_sensor-pod11 weather_thermograph2)
	(weather_supports weather_sensor-pod11 weather_thermograph4)
	(weather_supports weather_sensor-pod11 weather_thermograph0)
	(weather_calibration_storm-cell weather_sensor-pod11 weather_Star1)
	(weather_on_board weather_sensor-pod10 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod11 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Phenomenon16)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod12)
	(weather_supports weather_sensor-pod12 weather_thermograph4)
	(weather_calibration_storm-cell weather_sensor-pod12 weather_Star3)
	(weather_on_board weather_sensor-pod12 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Phenomenon18)
	(weather_spectrum weather_image1)
	(weather_spectrum weather_thermograph3)
	(weather_spectrum weather_thermograph0)
	(weather_spectrum weather_thermograph2)
	(weather_spectrum weather_thermograph4)
	(weather_wind-sector weather_GroundStation2)
	(weather_wind-sector weather_Star4)
	(weather_wind-sector weather_Star0)
	(weather_wind-sector weather_Star1)
	(weather_wind-sector weather_Star3)
	(weather_wind-sector weather_Phenomenon5)
	(weather_wind-sector weather_Planet6)
	(weather_wind-sector weather_Planet7)
	(weather_wind-sector weather_Star8)
	(weather_wind-sector weather_Star9)
	(weather_wind-sector weather_Star10)
	(weather_wind-sector weather_Planet11)
	(weather_wind-sector weather_Phenomenon12)
	(weather_wind-sector weather_Phenomenon13)
	(weather_wind-sector weather_Planet14)
	(weather_wind-sector weather_Star15)
	(weather_wind-sector weather_Phenomenon16)
	(weather_wind-sector weather_Phenomenon17)
	(weather_wind-sector weather_Phenomenon18)
	(weather_wind-sector weather_Planet19)
	(weather_wind-sector weather_Planet20)
	(weather_wind-sector weather_Phenomenon21)
	(weather_wind-sector weather_Star22)
	(weather_wind-sector weather_Planet23)
	(weather_wind-sector weather_Phenomenon24)
)
(:goal (and
	(weather_have_image weather_Phenomenon5 weather_thermograph4)
	(weather_have_image weather_Planet7 weather_image1)
	(weather_have_image weather_Star8 weather_thermograph3)
	(weather_have_image weather_Star9 weather_image1)
	(weather_have_image weather_Star10 weather_image1)
	(weather_have_image weather_Phenomenon13 weather_thermograph2)
	(weather_have_image weather_Star15 weather_thermograph2)
	(weather_have_image weather_Phenomenon17 weather_thermograph4)
	(weather_have_image weather_Phenomenon18 weather_image1)
	(weather_have_image weather_Planet19 weather_thermograph2)
	(weather_have_image weather_Planet20 weather_thermograph4)
	(weather_have_image weather_Phenomenon21 weather_image1)
	(weather_have_image weather_Star22 weather_thermograph3)
))

)
