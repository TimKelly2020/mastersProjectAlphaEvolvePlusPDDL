(define (problem weather_strips-sat-weather_x-1)
(:domain weather_balloons)
(:objects
	weather_weather-balloon0
	weather_sensor-pod0
	weather_weather-balloon1
	weather_sensor-pod1
	weather_sensor-pod2
	weather_weather-balloon2
	weather_sensor-pod3
	weather_sensor-pod4
	weather_sensor-pod5
	weather_weather-balloon3
	weather_sensor-pod6
	weather_sensor-pod7
	weather_sensor-pod8
	weather_weather-balloon4
	weather_sensor-pod9
	weather_sensor-pod10
	weather_weather-balloon5
	weather_sensor-pod11
	weather_weather-balloon6
	weather_sensor-pod12
	weather_sensor-pod13
	weather_sensor-pod14
	weather_weather-balloon7
	weather_sensor-pod15
	weather_weather-balloon8
	weather_sensor-pod16
	weather_sensor-pod17
	weather_weather-balloon9
	weather_sensor-pod18
	weather_sensor-pod19
	weather_weather-balloon10
	weather_sensor-pod20
	weather_sensor-pod21
	weather_sensor-pod22
	weather_weather-balloon11
	weather_sensor-pod23
	weather_infrared3
	weather_image0
	weather_thermograph1
	weather_image4
	weather_infrared2
	weather_GroundStation2
	weather_GroundStation4
	weather_Star1
	weather_GroundStation0
	weather_Star3
	weather_Planet5
	weather_Planet6
	weather_Planet7
	weather_Star8
	weather_Phenomenon9
	weather_Star10
	weather_Planet11
	weather_Planet12
	weather_Planet13
	weather_Phenomenon14
	weather_Phenomenon15
	weather_Planet16
	weather_Phenomenon17
	weather_Star18
	weather_Phenomenon19
	weather_Phenomenon20
	weather_Star21
	weather_Star22
	weather_Phenomenon23
	weather_Phenomenon24
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_infrared3)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_GroundStation0)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Planet5)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_image0)
	(weather_supports weather_sensor-pod1 weather_infrared2)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_Star3)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_thermograph1)
	(weather_supports weather_sensor-pod2 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_GroundStation0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Planet5)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_infrared3)
	(weather_supports weather_sensor-pod3 weather_infrared2)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_GroundStation4)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_infrared3)
	(weather_supports weather_sensor-pod4 weather_infrared2)
	(weather_supports weather_sensor-pod4 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_GroundStation2)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_GroundStation4)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Star21)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_image0)
	(weather_supports weather_sensor-pod6 weather_infrared2)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_GroundStation2)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_image0)
	(weather_supports weather_sensor-pod7 weather_infrared3)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_GroundStation0)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_infrared2)
	(weather_supports weather_sensor-pod8 weather_image4)
	(weather_supports weather_sensor-pod8 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_GroundStation4)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Star21)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_infrared3)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_Star1)
	(weather_sensor-pod weather_sensor-pod10)
	(weather_supports weather_sensor-pod10 weather_image4)
	(weather_supports weather_sensor-pod10 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod10 weather_Star3)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod10 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Star22)
	(weather_weather-balloon weather_weather-balloon5)
	(weather_sensor-pod weather_sensor-pod11)
	(weather_supports weather_sensor-pod11 weather_infrared2)
	(weather_calibration_storm-cell weather_sensor-pod11 weather_Star1)
	(weather_on_board weather_sensor-pod11 weather_weather-balloon5)
	(weather_battery_avail weather_weather-balloon5)
	(weather_facing weather_weather-balloon5 weather_GroundStation2)
	(weather_weather-balloon weather_weather-balloon6)
	(weather_sensor-pod weather_sensor-pod12)
	(weather_supports weather_sensor-pod12 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod12 weather_GroundStation0)
	(weather_sensor-pod weather_sensor-pod13)
	(weather_supports weather_sensor-pod13 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod13 weather_Star1)
	(weather_sensor-pod weather_sensor-pod14)
	(weather_supports weather_sensor-pod14 weather_thermograph1)
	(weather_supports weather_sensor-pod14 weather_infrared2)
	(weather_calibration_storm-cell weather_sensor-pod14 weather_GroundStation2)
	(weather_on_board weather_sensor-pod12 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod13 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod14 weather_weather-balloon6)
	(weather_battery_avail weather_weather-balloon6)
	(weather_facing weather_weather-balloon6 weather_Phenomenon20)
	(weather_weather-balloon weather_weather-balloon7)
	(weather_sensor-pod weather_sensor-pod15)
	(weather_supports weather_sensor-pod15 weather_image0)
	(weather_supports weather_sensor-pod15 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod15 weather_GroundStation4)
	(weather_on_board weather_sensor-pod15 weather_weather-balloon7)
	(weather_battery_avail weather_weather-balloon7)
	(weather_facing weather_weather-balloon7 weather_Planet12)
	(weather_weather-balloon weather_weather-balloon8)
	(weather_sensor-pod weather_sensor-pod16)
	(weather_supports weather_sensor-pod16 weather_image0)
	(weather_supports weather_sensor-pod16 weather_infrared2)
	(weather_calibration_storm-cell weather_sensor-pod16 weather_Star1)
	(weather_sensor-pod weather_sensor-pod17)
	(weather_supports weather_sensor-pod17 weather_infrared3)
	(weather_calibration_storm-cell weather_sensor-pod17 weather_GroundStation0)
	(weather_on_board weather_sensor-pod16 weather_weather-balloon8)
	(weather_on_board weather_sensor-pod17 weather_weather-balloon8)
	(weather_battery_avail weather_weather-balloon8)
	(weather_facing weather_weather-balloon8 weather_Phenomenon23)
	(weather_weather-balloon weather_weather-balloon9)
	(weather_sensor-pod weather_sensor-pod18)
	(weather_supports weather_sensor-pod18 weather_thermograph1)
	(weather_supports weather_sensor-pod18 weather_infrared2)
	(weather_supports weather_sensor-pod18 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod18 weather_Star1)
	(weather_sensor-pod weather_sensor-pod19)
	(weather_supports weather_sensor-pod19 weather_infrared3)
	(weather_calibration_storm-cell weather_sensor-pod19 weather_GroundStation4)
	(weather_on_board weather_sensor-pod18 weather_weather-balloon9)
	(weather_on_board weather_sensor-pod19 weather_weather-balloon9)
	(weather_battery_avail weather_weather-balloon9)
	(weather_facing weather_weather-balloon9 weather_Phenomenon20)
	(weather_weather-balloon weather_weather-balloon10)
	(weather_sensor-pod weather_sensor-pod20)
	(weather_supports weather_sensor-pod20 weather_infrared2)
	(weather_calibration_storm-cell weather_sensor-pod20 weather_Star1)
	(weather_sensor-pod weather_sensor-pod21)
	(weather_supports weather_sensor-pod21 weather_thermograph1)
	(weather_supports weather_sensor-pod21 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod21 weather_Star1)
	(weather_sensor-pod weather_sensor-pod22)
	(weather_supports weather_sensor-pod22 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod22 weather_GroundStation0)
	(weather_on_board weather_sensor-pod20 weather_weather-balloon10)
	(weather_on_board weather_sensor-pod21 weather_weather-balloon10)
	(weather_on_board weather_sensor-pod22 weather_weather-balloon10)
	(weather_battery_avail weather_weather-balloon10)
	(weather_facing weather_weather-balloon10 weather_Star22)
	(weather_weather-balloon weather_weather-balloon11)
	(weather_sensor-pod weather_sensor-pod23)
	(weather_supports weather_sensor-pod23 weather_infrared2)
	(weather_supports weather_sensor-pod23 weather_image4)
	(weather_supports weather_sensor-pod23 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod23 weather_Star3)
	(weather_on_board weather_sensor-pod23 weather_weather-balloon11)
	(weather_battery_avail weather_weather-balloon11)
	(weather_facing weather_weather-balloon11 weather_Star8)
	(weather_spectrum weather_infrared3)
	(weather_spectrum weather_image0)
	(weather_spectrum weather_thermograph1)
	(weather_spectrum weather_image4)
	(weather_spectrum weather_infrared2)
	(weather_wind-sector weather_GroundStation2)
	(weather_wind-sector weather_GroundStation4)
	(weather_wind-sector weather_Star1)
	(weather_wind-sector weather_GroundStation0)
	(weather_wind-sector weather_Star3)
	(weather_wind-sector weather_Planet5)
	(weather_wind-sector weather_Planet6)
	(weather_wind-sector weather_Planet7)
	(weather_wind-sector weather_Star8)
	(weather_wind-sector weather_Phenomenon9)
	(weather_wind-sector weather_Star10)
	(weather_wind-sector weather_Planet11)
	(weather_wind-sector weather_Planet12)
	(weather_wind-sector weather_Planet13)
	(weather_wind-sector weather_Phenomenon14)
	(weather_wind-sector weather_Phenomenon15)
	(weather_wind-sector weather_Planet16)
	(weather_wind-sector weather_Phenomenon17)
	(weather_wind-sector weather_Star18)
	(weather_wind-sector weather_Phenomenon19)
	(weather_wind-sector weather_Phenomenon20)
	(weather_wind-sector weather_Star21)
	(weather_wind-sector weather_Star22)
	(weather_wind-sector weather_Phenomenon23)
	(weather_wind-sector weather_Phenomenon24)
)
(:goal (and
	(weather_facing weather_weather-balloon1 weather_Star22)
	(weather_facing weather_weather-balloon4 weather_Phenomenon20)
	(weather_facing weather_weather-balloon8 weather_Planet16)
	(weather_have_image weather_Planet5 weather_image0)
	(weather_have_image weather_Planet6 weather_image4)
	(weather_have_image weather_Planet7 weather_image4)
	(weather_have_image weather_Phenomenon9 weather_image4)
	(weather_have_image weather_Star10 weather_thermograph1)
	(weather_have_image weather_Planet11 weather_image4)
	(weather_have_image weather_Planet12 weather_thermograph1)
	(weather_have_image weather_Planet13 weather_infrared3)
	(weather_have_image weather_Phenomenon14 weather_infrared2)
	(weather_have_image weather_Phenomenon15 weather_infrared2)
	(weather_have_image weather_Planet16 weather_infrared2)
	(weather_have_image weather_Phenomenon17 weather_thermograph1)
	(weather_have_image weather_Star18 weather_image4)
	(weather_have_image weather_Star21 weather_thermograph1)
	(weather_have_image weather_Star22 weather_image4)
	(weather_have_image weather_Phenomenon23 weather_infrared3)
	(weather_have_image weather_Phenomenon24 weather_infrared3)
))

)
