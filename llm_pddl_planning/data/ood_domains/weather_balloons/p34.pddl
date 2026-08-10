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
	weather_sensor-pod7
	weather_weather-balloon2
	weather_sensor-pod8
	weather_sensor-pod9
	weather_sensor-pod10
	weather_sensor-pod11
	weather_sensor-pod12
	weather_sensor-pod13
	weather_weather-balloon3
	weather_sensor-pod14
	weather_sensor-pod15
	weather_sensor-pod16
	weather_sensor-pod17
	weather_sensor-pod18
	weather_sensor-pod19
	weather_sensor-pod20
	weather_sensor-pod21
	weather_weather-balloon4
	weather_sensor-pod22
	weather_sensor-pod23
	weather_sensor-pod24
	weather_image4
	weather_spectrograph6
	weather_infrared2
	weather_image5
	weather_thermograph1
	weather_infrared7
	weather_spectrograph0
	weather_infrared3
	weather_Star1
	weather_GroundStation4
	weather_Star2
	weather_Star3
	weather_GroundStation0
	weather_Phenomenon5
	weather_Star6
	weather_Phenomenon7
	weather_Phenomenon8
	weather_Planet9
	weather_Star10
	weather_Phenomenon11
	weather_Star12
	weather_Phenomenon13
	weather_Star14
	weather_Planet15
	weather_Star16
	weather_Planet17
	weather_Star18
	weather_Star19
	weather_Phenomenon20
	weather_Planet21
	weather_Planet22
	weather_Star23
	weather_Phenomenon24
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_infrared2)
	(weather_supports weather_sensor-pod0 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_GroundStation0)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_Star3)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_infrared3)
	(weather_supports weather_sensor-pod2 weather_thermograph1)
	(weather_supports weather_sensor-pod2 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_Star1)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Planet21)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_thermograph1)
	(weather_supports weather_sensor-pod3 weather_image5)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_Star1)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_Star3)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_thermograph1)
	(weather_supports weather_sensor-pod5 weather_spectrograph0)
	(weather_supports weather_sensor-pod5 weather_spectrograph6)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_GroundStation4)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_image5)
	(weather_supports weather_sensor-pod6 weather_infrared7)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_Star3)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_spectrograph6)
	(weather_supports weather_sensor-pod7 weather_thermograph1)
	(weather_supports weather_sensor-pod7 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_Star2)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Planet21)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_infrared3)
	(weather_supports weather_sensor-pod8 weather_infrared7)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_Star1)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_Star3)
	(weather_sensor-pod weather_sensor-pod10)
	(weather_supports weather_sensor-pod10 weather_image4)
	(weather_supports weather_sensor-pod10 weather_infrared7)
	(weather_supports weather_sensor-pod10 weather_image5)
	(weather_calibration_storm-cell weather_sensor-pod10 weather_GroundStation4)
	(weather_sensor-pod weather_sensor-pod11)
	(weather_supports weather_sensor-pod11 weather_infrared2)
	(weather_calibration_storm-cell weather_sensor-pod11 weather_Star2)
	(weather_sensor-pod weather_sensor-pod12)
	(weather_supports weather_sensor-pod12 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod12 weather_Star3)
	(weather_sensor-pod weather_sensor-pod13)
	(weather_supports weather_sensor-pod13 weather_infrared3)
	(weather_calibration_storm-cell weather_sensor-pod13 weather_Star2)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod10 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod11 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod12 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod13 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Phenomenon5)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod14)
	(weather_supports weather_sensor-pod14 weather_thermograph1)
	(weather_supports weather_sensor-pod14 weather_infrared2)
	(weather_calibration_storm-cell weather_sensor-pod14 weather_GroundStation4)
	(weather_sensor-pod weather_sensor-pod15)
	(weather_supports weather_sensor-pod15 weather_infrared2)
	(weather_calibration_storm-cell weather_sensor-pod15 weather_Star1)
	(weather_sensor-pod weather_sensor-pod16)
	(weather_supports weather_sensor-pod16 weather_image4)
	(weather_supports weather_sensor-pod16 weather_spectrograph6)
	(weather_calibration_storm-cell weather_sensor-pod16 weather_Star2)
	(weather_sensor-pod weather_sensor-pod17)
	(weather_supports weather_sensor-pod17 weather_image4)
	(weather_supports weather_sensor-pod17 weather_infrared7)
	(weather_supports weather_sensor-pod17 weather_image5)
	(weather_calibration_storm-cell weather_sensor-pod17 weather_GroundStation0)
	(weather_sensor-pod weather_sensor-pod18)
	(weather_supports weather_sensor-pod18 weather_image4)
	(weather_supports weather_sensor-pod18 weather_spectrograph6)
	(weather_calibration_storm-cell weather_sensor-pod18 weather_Star2)
	(weather_sensor-pod weather_sensor-pod19)
	(weather_supports weather_sensor-pod19 weather_infrared3)
	(weather_supports weather_sensor-pod19 weather_infrared7)
	(weather_supports weather_sensor-pod19 weather_spectrograph6)
	(weather_calibration_storm-cell weather_sensor-pod19 weather_Star3)
	(weather_sensor-pod weather_sensor-pod20)
	(weather_supports weather_sensor-pod20 weather_infrared3)
	(weather_supports weather_sensor-pod20 weather_infrared2)
	(weather_calibration_storm-cell weather_sensor-pod20 weather_Star2)
	(weather_sensor-pod weather_sensor-pod21)
	(weather_supports weather_sensor-pod21 weather_infrared2)
	(weather_supports weather_sensor-pod21 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod21 weather_GroundStation4)
	(weather_on_board weather_sensor-pod14 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod15 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod16 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod17 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod18 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod19 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod20 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod21 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Phenomenon20)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod22)
	(weather_supports weather_sensor-pod22 weather_thermograph1)
	(weather_supports weather_sensor-pod22 weather_image5)
	(weather_calibration_storm-cell weather_sensor-pod22 weather_Star2)
	(weather_sensor-pod weather_sensor-pod23)
	(weather_supports weather_sensor-pod23 weather_infrared7)
	(weather_supports weather_sensor-pod23 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod23 weather_Star3)
	(weather_sensor-pod weather_sensor-pod24)
	(weather_supports weather_sensor-pod24 weather_infrared3)
	(weather_supports weather_sensor-pod24 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod24 weather_GroundStation0)
	(weather_on_board weather_sensor-pod22 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod23 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod24 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Star14)
	(weather_spectrum weather_image4)
	(weather_spectrum weather_spectrograph6)
	(weather_spectrum weather_infrared2)
	(weather_spectrum weather_image5)
	(weather_spectrum weather_thermograph1)
	(weather_spectrum weather_infrared7)
	(weather_spectrum weather_spectrograph0)
	(weather_spectrum weather_infrared3)
	(weather_wind-sector weather_Star1)
	(weather_wind-sector weather_GroundStation4)
	(weather_wind-sector weather_Star2)
	(weather_wind-sector weather_Star3)
	(weather_wind-sector weather_GroundStation0)
	(weather_wind-sector weather_Phenomenon5)
	(weather_wind-sector weather_Star6)
	(weather_wind-sector weather_Phenomenon7)
	(weather_wind-sector weather_Phenomenon8)
	(weather_wind-sector weather_Planet9)
	(weather_wind-sector weather_Star10)
	(weather_wind-sector weather_Phenomenon11)
	(weather_wind-sector weather_Star12)
	(weather_wind-sector weather_Phenomenon13)
	(weather_wind-sector weather_Star14)
	(weather_wind-sector weather_Planet15)
	(weather_wind-sector weather_Star16)
	(weather_wind-sector weather_Planet17)
	(weather_wind-sector weather_Star18)
	(weather_wind-sector weather_Star19)
	(weather_wind-sector weather_Phenomenon20)
	(weather_wind-sector weather_Planet21)
	(weather_wind-sector weather_Planet22)
	(weather_wind-sector weather_Star23)
	(weather_wind-sector weather_Phenomenon24)
)
(:goal (and
	(weather_facing weather_weather-balloon0 weather_Planet17)
	(weather_have_image weather_Phenomenon5 weather_infrared7)
	(weather_have_image weather_Phenomenon5 weather_image4)
	(weather_have_image weather_Phenomenon7 weather_thermograph1)
	(weather_have_image weather_Planet9 weather_spectrograph0)
	(weather_have_image weather_Planet9 weather_spectrograph6)
	(weather_have_image weather_Star10 weather_infrared3)
	(weather_have_image weather_Star10 weather_spectrograph6)
	(weather_have_image weather_Phenomenon11 weather_infrared2)
	(weather_have_image weather_Star12 weather_spectrograph6)
	(weather_have_image weather_Star12 weather_thermograph1)
	(weather_have_image weather_Phenomenon13 weather_infrared7)
	(weather_have_image weather_Phenomenon13 weather_infrared2)
	(weather_have_image weather_Star14 weather_infrared2)
	(weather_have_image weather_Planet15 weather_infrared2)
	(weather_have_image weather_Star16 weather_image4)
	(weather_have_image weather_Planet17 weather_image5)
	(weather_have_image weather_Planet17 weather_image4)
	(weather_have_image weather_Star18 weather_infrared2)
	(weather_have_image weather_Star19 weather_infrared3)
	(weather_have_image weather_Star19 weather_thermograph1)
	(weather_have_image weather_Phenomenon20 weather_spectrograph0)
	(weather_have_image weather_Planet21 weather_infrared3)
	(weather_have_image weather_Planet21 weather_image5)
	(weather_have_image weather_Planet22 weather_infrared2)
	(weather_have_image weather_Star23 weather_infrared2)
	(weather_have_image weather_Phenomenon24 weather_spectrograph6)
	(weather_have_image weather_Phenomenon24 weather_image5)
))

)
