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
	weather_weather-balloon4
	weather_sensor-pod8
	weather_sensor-pod9
	weather_infrared1
	weather_image2
	weather_infrared0
	weather_Star0
	weather_GroundStation2
	weather_GroundStation1
	weather_Planet3
	weather_Planet4
	weather_Phenomenon5
	weather_Phenomenon6
	weather_Star7
	weather_Planet8
	weather_Planet9
	weather_Star10
	weather_Star11
	weather_Planet12
	weather_Planet13
	weather_Phenomenon14
	weather_Star15
	weather_Star16
	weather_Planet17
	weather_Star18
	weather_Phenomenon19
	weather_Phenomenon20
	weather_Planet21
	weather_Planet22
	weather_Phenomenon23
	weather_Phenomenon24
	weather_Star25
	weather_Phenomenon26
	weather_Phenomenon27
	weather_Star28
	weather_Planet29
	weather_Phenomenon30
	weather_Phenomenon31
	weather_Phenomenon32
	weather_Planet33
	weather_Planet34
	weather_Planet35
	weather_Star36
	weather_Star37
	weather_Phenomenon38
	weather_Planet39
	weather_Star40
	weather_Star41
	weather_Star42
	weather_Phenomenon43
	weather_Star44
	weather_Planet45
	weather_Planet46
	weather_Phenomenon47
	weather_Phenomenon48
	weather_Planet49
	weather_Planet50
	weather_Planet51
	weather_Phenomenon52
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_GroundStation2)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Planet50)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_image2)
	(weather_supports weather_sensor-pod1 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_image2)
	(weather_supports weather_sensor-pod2 weather_infrared1)
	(weather_supports weather_sensor-pod2 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_Star0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Star7)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_infrared1)
	(weather_supports weather_sensor-pod3 weather_image2)
	(weather_supports weather_sensor-pod3 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_Star0)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_infrared1)
	(weather_supports weather_sensor-pod4 weather_infrared0)
	(weather_supports weather_sensor-pod4 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_GroundStation2)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_infrared1)
	(weather_supports weather_sensor-pod5 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_GroundStation2)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Planet8)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_infrared1)
	(weather_supports weather_sensor-pod6 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_Star0)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_GroundStation1)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Planet12)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_GroundStation2)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_GroundStation1)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Planet8)
	(weather_spectrum weather_infrared1)
	(weather_spectrum weather_image2)
	(weather_spectrum weather_infrared0)
	(weather_wind-sector weather_Star0)
	(weather_wind-sector weather_GroundStation2)
	(weather_wind-sector weather_GroundStation1)
	(weather_wind-sector weather_Planet3)
	(weather_wind-sector weather_Planet4)
	(weather_wind-sector weather_Phenomenon5)
	(weather_wind-sector weather_Phenomenon6)
	(weather_wind-sector weather_Star7)
	(weather_wind-sector weather_Planet8)
	(weather_wind-sector weather_Planet9)
	(weather_wind-sector weather_Star10)
	(weather_wind-sector weather_Star11)
	(weather_wind-sector weather_Planet12)
	(weather_wind-sector weather_Planet13)
	(weather_wind-sector weather_Phenomenon14)
	(weather_wind-sector weather_Star15)
	(weather_wind-sector weather_Star16)
	(weather_wind-sector weather_Planet17)
	(weather_wind-sector weather_Star18)
	(weather_wind-sector weather_Phenomenon19)
	(weather_wind-sector weather_Phenomenon20)
	(weather_wind-sector weather_Planet21)
	(weather_wind-sector weather_Planet22)
	(weather_wind-sector weather_Phenomenon23)
	(weather_wind-sector weather_Phenomenon24)
	(weather_wind-sector weather_Star25)
	(weather_wind-sector weather_Phenomenon26)
	(weather_wind-sector weather_Phenomenon27)
	(weather_wind-sector weather_Star28)
	(weather_wind-sector weather_Planet29)
	(weather_wind-sector weather_Phenomenon30)
	(weather_wind-sector weather_Phenomenon31)
	(weather_wind-sector weather_Phenomenon32)
	(weather_wind-sector weather_Planet33)
	(weather_wind-sector weather_Planet34)
	(weather_wind-sector weather_Planet35)
	(weather_wind-sector weather_Star36)
	(weather_wind-sector weather_Star37)
	(weather_wind-sector weather_Phenomenon38)
	(weather_wind-sector weather_Planet39)
	(weather_wind-sector weather_Star40)
	(weather_wind-sector weather_Star41)
	(weather_wind-sector weather_Star42)
	(weather_wind-sector weather_Phenomenon43)
	(weather_wind-sector weather_Star44)
	(weather_wind-sector weather_Planet45)
	(weather_wind-sector weather_Planet46)
	(weather_wind-sector weather_Phenomenon47)
	(weather_wind-sector weather_Phenomenon48)
	(weather_wind-sector weather_Planet49)
	(weather_wind-sector weather_Planet50)
	(weather_wind-sector weather_Planet51)
	(weather_wind-sector weather_Phenomenon52)
)
(:goal (and
	(weather_facing weather_weather-balloon1 weather_Planet46)
	(weather_facing weather_weather-balloon2 weather_Phenomenon48)
	(weather_have_image weather_Planet3 weather_infrared0)
	(weather_have_image weather_Planet4 weather_infrared0)
	(weather_have_image weather_Phenomenon5 weather_image2)
	(weather_have_image weather_Phenomenon6 weather_infrared0)
	(weather_have_image weather_Star7 weather_infrared0)
	(weather_have_image weather_Planet9 weather_infrared0)
	(weather_have_image weather_Star10 weather_infrared0)
	(weather_have_image weather_Star11 weather_infrared1)
	(weather_have_image weather_Planet13 weather_infrared1)
	(weather_have_image weather_Star18 weather_infrared1)
	(weather_have_image weather_Phenomenon19 weather_infrared0)
	(weather_have_image weather_Planet21 weather_image2)
	(weather_have_image weather_Planet22 weather_image2)
	(weather_have_image weather_Phenomenon23 weather_infrared1)
	(weather_have_image weather_Phenomenon24 weather_infrared1)
	(weather_have_image weather_Star25 weather_image2)
	(weather_have_image weather_Phenomenon26 weather_infrared1)
	(weather_have_image weather_Phenomenon27 weather_infrared0)
	(weather_have_image weather_Star28 weather_infrared1)
	(weather_have_image weather_Planet29 weather_image2)
	(weather_have_image weather_Phenomenon30 weather_image2)
	(weather_have_image weather_Phenomenon31 weather_image2)
	(weather_have_image weather_Phenomenon32 weather_image2)
	(weather_have_image weather_Planet33 weather_infrared0)
	(weather_have_image weather_Planet34 weather_infrared1)
	(weather_have_image weather_Planet35 weather_image2)
	(weather_have_image weather_Star36 weather_infrared1)
	(weather_have_image weather_Star37 weather_infrared1)
	(weather_have_image weather_Phenomenon38 weather_infrared0)
	(weather_have_image weather_Planet39 weather_infrared0)
	(weather_have_image weather_Star40 weather_image2)
	(weather_have_image weather_Star41 weather_image2)
	(weather_have_image weather_Star42 weather_infrared0)
	(weather_have_image weather_Phenomenon43 weather_infrared0)
	(weather_have_image weather_Star44 weather_image2)
	(weather_have_image weather_Planet45 weather_image2)
	(weather_have_image weather_Planet46 weather_image2)
	(weather_have_image weather_Phenomenon47 weather_infrared0)
	(weather_have_image weather_Phenomenon48 weather_infrared1)
	(weather_have_image weather_Planet49 weather_infrared1)
	(weather_have_image weather_Planet50 weather_infrared0)
	(weather_have_image weather_Planet51 weather_image2)
	(weather_have_image weather_Phenomenon52 weather_infrared1)
))

)
