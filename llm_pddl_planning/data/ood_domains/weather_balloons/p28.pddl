(define (problem weather_strips-sat-weather_x-1)
(:domain weather_balloons)
(:objects
	weather_weather-balloon0
	weather_sensor-pod0
	weather_sensor-pod1
	weather_weather-balloon1
	weather_sensor-pod2
	weather_weather-balloon2
	weather_sensor-pod3
	weather_sensor-pod4
	weather_weather-balloon3
	weather_sensor-pod5
	weather_weather-balloon4
	weather_sensor-pod6
	weather_sensor-pod7
	weather_sensor-pod8
	weather_image4
	weather_thermograph1
	weather_thermograph0
	weather_thermograph2
	weather_image3
	weather_GroundStation2
	weather_Star1
	weather_Star4
	weather_Star0
	weather_GroundStation3
	weather_Phenomenon5
	weather_Planet6
	weather_Planet7
	weather_Planet8
	weather_Planet9
	weather_Planet10
	weather_Planet11
	weather_Phenomenon12
	weather_Planet13
	weather_Star14
	weather_Planet15
	weather_Planet16
	weather_Planet17
	weather_Phenomenon18
	weather_Star19
	weather_Planet20
	weather_Star21
	weather_Star22
	weather_Planet23
	weather_Planet24
	weather_Planet25
	weather_Star26
	weather_Phenomenon27
	weather_Planet28
	weather_Planet29
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_GroundStation3)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_thermograph1)
	(weather_supports weather_sensor-pod1 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_GroundStation3)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Star19)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_thermograph0)
	(weather_supports weather_sensor-pod2 weather_image4)
	(weather_supports weather_sensor-pod2 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_GroundStation3)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Planet17)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_image4)
	(weather_supports weather_sensor-pod3 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_Star1)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_GroundStation3)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Planet7)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_thermograph1)
	(weather_supports weather_sensor-pod5 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_GroundStation3)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Star4)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_image3)
	(weather_supports weather_sensor-pod6 weather_thermograph1)
	(weather_supports weather_sensor-pod6 weather_thermograph0)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_Star4)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_thermograph2)
	(weather_supports weather_sensor-pod7 weather_thermograph0)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_Star0)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_image3)
	(weather_supports weather_sensor-pod8 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_GroundStation3)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Phenomenon5)
	(weather_spectrum weather_image4)
	(weather_spectrum weather_thermograph1)
	(weather_spectrum weather_thermograph0)
	(weather_spectrum weather_thermograph2)
	(weather_spectrum weather_image3)
	(weather_wind-sector weather_GroundStation2)
	(weather_wind-sector weather_Star1)
	(weather_wind-sector weather_Star4)
	(weather_wind-sector weather_Star0)
	(weather_wind-sector weather_GroundStation3)
	(weather_wind-sector weather_Phenomenon5)
	(weather_wind-sector weather_Planet6)
	(weather_wind-sector weather_Planet7)
	(weather_wind-sector weather_Planet8)
	(weather_wind-sector weather_Planet9)
	(weather_wind-sector weather_Planet10)
	(weather_wind-sector weather_Planet11)
	(weather_wind-sector weather_Phenomenon12)
	(weather_wind-sector weather_Planet13)
	(weather_wind-sector weather_Star14)
	(weather_wind-sector weather_Planet15)
	(weather_wind-sector weather_Planet16)
	(weather_wind-sector weather_Planet17)
	(weather_wind-sector weather_Phenomenon18)
	(weather_wind-sector weather_Star19)
	(weather_wind-sector weather_Planet20)
	(weather_wind-sector weather_Star21)
	(weather_wind-sector weather_Star22)
	(weather_wind-sector weather_Planet23)
	(weather_wind-sector weather_Planet24)
	(weather_wind-sector weather_Planet25)
	(weather_wind-sector weather_Star26)
	(weather_wind-sector weather_Phenomenon27)
	(weather_wind-sector weather_Planet28)
	(weather_wind-sector weather_Planet29)
)
(:goal (and
	(weather_facing weather_weather-balloon1 weather_Phenomenon5)
	(weather_facing weather_weather-balloon2 weather_Planet11)
	(weather_facing weather_weather-balloon4 weather_Planet11)
	(weather_have_image weather_Phenomenon5 weather_thermograph1)
	(weather_have_image weather_Planet6 weather_image4)
	(weather_have_image weather_Planet7 weather_image3)
	(weather_have_image weather_Planet8 weather_image3)
	(weather_have_image weather_Planet9 weather_thermograph0)
	(weather_have_image weather_Planet10 weather_thermograph1)
	(weather_have_image weather_Planet11 weather_thermograph2)
	(weather_have_image weather_Phenomenon12 weather_image3)
	(weather_have_image weather_Planet13 weather_thermograph1)
	(weather_have_image weather_Star14 weather_image3)
	(weather_have_image weather_Planet15 weather_thermograph0)
	(weather_have_image weather_Planet16 weather_image3)
	(weather_have_image weather_Planet17 weather_image4)
	(weather_have_image weather_Phenomenon18 weather_image3)
	(weather_have_image weather_Star19 weather_thermograph0)
	(weather_have_image weather_Star21 weather_thermograph1)
	(weather_have_image weather_Star22 weather_image4)
	(weather_have_image weather_Planet23 weather_thermograph1)
	(weather_have_image weather_Planet24 weather_thermograph2)
	(weather_have_image weather_Planet25 weather_thermograph1)
	(weather_have_image weather_Star26 weather_thermograph0)
	(weather_have_image weather_Phenomenon27 weather_thermograph1)
	(weather_have_image weather_Planet28 weather_thermograph2)
	(weather_have_image weather_Planet29 weather_thermograph0)
))

)
