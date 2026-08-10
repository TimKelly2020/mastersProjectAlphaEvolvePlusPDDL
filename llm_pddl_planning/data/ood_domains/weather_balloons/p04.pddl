(define (problem weather_strips-sat-weather_x-1)
(:domain weather_balloons)
(:objects
	weather_weather-balloon0
	weather_sensor-pod0
	weather_sensor-pod1
	weather_weather-balloon1
	weather_sensor-pod2
	weather_sensor-pod3
	weather_weather-balloon2
	weather_sensor-pod4
	weather_sensor-pod5
	weather_weather-balloon3
	weather_sensor-pod6
	weather_sensor-pod7
	weather_weather-balloon4
	weather_sensor-pod8
	weather_weather-balloon5
	weather_sensor-pod9
	weather_sensor-pod10
	weather_sensor-pod11
	weather_weather-balloon6
	weather_sensor-pod12
	weather_sensor-pod13
	weather_sensor-pod14
	weather_infrared1
	weather_thermograph2
	weather_infrared0
	weather_Star0
	weather_Star2
	weather_GroundStation1
	weather_Planet3
	weather_Star4
	weather_Planet5
	weather_Star6
	weather_Star7
	weather_Phenomenon8
	weather_Phenomenon9
	weather_Planet10
	weather_Planet11
	weather_Planet12
	weather_Phenomenon13
	weather_Phenomenon14
	weather_Phenomenon15
	weather_Planet16
	weather_Star17
	weather_Planet18
	weather_Planet19
	weather_Phenomenon20
	weather_Planet21
	weather_Star22
	weather_Star23
	weather_Planet24
	weather_Planet25
	weather_Phenomenon26
	weather_Star27
	weather_Planet28
	weather_Planet29
	weather_Star30
	weather_Star31
	weather_Planet32
	weather_Phenomenon33
	weather_Phenomenon34
	weather_Star35
	weather_Planet36
	weather_Star37
	weather_Star38
	weather_Planet39
	weather_Star40
	weather_Planet41
	weather_Planet42
	weather_Phenomenon43
	weather_Planet44
	weather_Phenomenon45
	weather_Phenomenon46
	weather_Phenomenon47
	weather_Planet48
	weather_Planet49
	weather_Planet50
	weather_Phenomenon51
	weather_Phenomenon52
	weather_Star53
	weather_Star54
	weather_Phenomenon55
	weather_Planet56
	weather_Phenomenon57
	weather_Star58
	weather_Star59
	weather_Phenomenon60
	weather_Phenomenon61
	weather_Phenomenon62
	weather_Planet63
	weather_Planet64
	weather_Star65
	weather_Star66
	weather_Planet67
	weather_Planet68
	weather_Phenomenon69
	weather_Star70
	weather_Planet71
	weather_Phenomenon72
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_infrared0)
	(weather_supports weather_sensor-pod0 weather_thermograph2)
	(weather_supports weather_sensor-pod0 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_Star2)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_infrared0)
	(weather_supports weather_sensor-pod1 weather_infrared1)
	(weather_supports weather_sensor-pod1 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_Star0)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Planet21)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_thermograph2)
	(weather_supports weather_sensor-pod2 weather_infrared1)
	(weather_supports weather_sensor-pod2 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_Star0)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_thermograph2)
	(weather_supports weather_sensor-pod3 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_Star0)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Planet10)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_Star2)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_thermograph2)
	(weather_supports weather_sensor-pod5 weather_infrared0)
	(weather_supports weather_sensor-pod5 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_Star2)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Star17)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_thermograph2)
	(weather_supports weather_sensor-pod6 weather_infrared1)
	(weather_supports weather_sensor-pod6 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_GroundStation1)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Phenomenon8)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_thermograph2)
	(weather_supports weather_sensor-pod8 weather_infrared1)
	(weather_supports weather_sensor-pod8 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_Star0)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Planet24)
	(weather_weather-balloon weather_weather-balloon5)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_infrared0)
	(weather_supports weather_sensor-pod9 weather_infrared1)
	(weather_supports weather_sensor-pod9 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_Star0)
	(weather_sensor-pod weather_sensor-pod10)
	(weather_supports weather_sensor-pod10 weather_infrared1)
	(weather_supports weather_sensor-pod10 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod10 weather_Star0)
	(weather_sensor-pod weather_sensor-pod11)
	(weather_supports weather_sensor-pod11 weather_infrared0)
	(weather_supports weather_sensor-pod11 weather_infrared1)
	(weather_supports weather_sensor-pod11 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod11 weather_GroundStation1)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon5)
	(weather_on_board weather_sensor-pod10 weather_weather-balloon5)
	(weather_on_board weather_sensor-pod11 weather_weather-balloon5)
	(weather_battery_avail weather_weather-balloon5)
	(weather_facing weather_weather-balloon5 weather_Planet5)
	(weather_weather-balloon weather_weather-balloon6)
	(weather_sensor-pod weather_sensor-pod12)
	(weather_supports weather_sensor-pod12 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod12 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod13)
	(weather_supports weather_sensor-pod13 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod13 weather_Star2)
	(weather_sensor-pod weather_sensor-pod14)
	(weather_supports weather_sensor-pod14 weather_infrared0)
	(weather_supports weather_sensor-pod14 weather_thermograph2)
	(weather_supports weather_sensor-pod14 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod14 weather_GroundStation1)
	(weather_on_board weather_sensor-pod12 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod13 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod14 weather_weather-balloon6)
	(weather_battery_avail weather_weather-balloon6)
	(weather_facing weather_weather-balloon6 weather_Planet24)
	(weather_spectrum weather_infrared1)
	(weather_spectrum weather_thermograph2)
	(weather_spectrum weather_infrared0)
	(weather_wind-sector weather_Star0)
	(weather_wind-sector weather_Star2)
	(weather_wind-sector weather_GroundStation1)
	(weather_wind-sector weather_Planet3)
	(weather_wind-sector weather_Star4)
	(weather_wind-sector weather_Planet5)
	(weather_wind-sector weather_Star6)
	(weather_wind-sector weather_Star7)
	(weather_wind-sector weather_Phenomenon8)
	(weather_wind-sector weather_Phenomenon9)
	(weather_wind-sector weather_Planet10)
	(weather_wind-sector weather_Planet11)
	(weather_wind-sector weather_Planet12)
	(weather_wind-sector weather_Phenomenon13)
	(weather_wind-sector weather_Phenomenon14)
	(weather_wind-sector weather_Phenomenon15)
	(weather_wind-sector weather_Planet16)
	(weather_wind-sector weather_Star17)
	(weather_wind-sector weather_Planet18)
	(weather_wind-sector weather_Planet19)
	(weather_wind-sector weather_Phenomenon20)
	(weather_wind-sector weather_Planet21)
	(weather_wind-sector weather_Star22)
	(weather_wind-sector weather_Star23)
	(weather_wind-sector weather_Planet24)
	(weather_wind-sector weather_Planet25)
	(weather_wind-sector weather_Phenomenon26)
	(weather_wind-sector weather_Star27)
	(weather_wind-sector weather_Planet28)
	(weather_wind-sector weather_Planet29)
	(weather_wind-sector weather_Star30)
	(weather_wind-sector weather_Star31)
	(weather_wind-sector weather_Planet32)
	(weather_wind-sector weather_Phenomenon33)
	(weather_wind-sector weather_Phenomenon34)
	(weather_wind-sector weather_Star35)
	(weather_wind-sector weather_Planet36)
	(weather_wind-sector weather_Star37)
	(weather_wind-sector weather_Star38)
	(weather_wind-sector weather_Planet39)
	(weather_wind-sector weather_Star40)
	(weather_wind-sector weather_Planet41)
	(weather_wind-sector weather_Planet42)
	(weather_wind-sector weather_Phenomenon43)
	(weather_wind-sector weather_Planet44)
	(weather_wind-sector weather_Phenomenon45)
	(weather_wind-sector weather_Phenomenon46)
	(weather_wind-sector weather_Phenomenon47)
	(weather_wind-sector weather_Planet48)
	(weather_wind-sector weather_Planet49)
	(weather_wind-sector weather_Planet50)
	(weather_wind-sector weather_Phenomenon51)
	(weather_wind-sector weather_Phenomenon52)
	(weather_wind-sector weather_Star53)
	(weather_wind-sector weather_Star54)
	(weather_wind-sector weather_Phenomenon55)
	(weather_wind-sector weather_Planet56)
	(weather_wind-sector weather_Phenomenon57)
	(weather_wind-sector weather_Star58)
	(weather_wind-sector weather_Star59)
	(weather_wind-sector weather_Phenomenon60)
	(weather_wind-sector weather_Phenomenon61)
	(weather_wind-sector weather_Phenomenon62)
	(weather_wind-sector weather_Planet63)
	(weather_wind-sector weather_Planet64)
	(weather_wind-sector weather_Star65)
	(weather_wind-sector weather_Star66)
	(weather_wind-sector weather_Planet67)
	(weather_wind-sector weather_Planet68)
	(weather_wind-sector weather_Phenomenon69)
	(weather_wind-sector weather_Star70)
	(weather_wind-sector weather_Planet71)
	(weather_wind-sector weather_Phenomenon72)
)
(:goal (and
	(weather_facing weather_weather-balloon0 weather_Planet29)
	(weather_facing weather_weather-balloon1 weather_GroundStation1)
	(weather_facing weather_weather-balloon5 weather_Phenomenon69)
	(weather_facing weather_weather-balloon6 weather_Planet68)
	(weather_have_image weather_Planet3 weather_infrared1)
	(weather_have_image weather_Star4 weather_infrared1)
	(weather_have_image weather_Planet5 weather_thermograph2)
	(weather_have_image weather_Star6 weather_infrared1)
	(weather_have_image weather_Star7 weather_infrared0)
	(weather_have_image weather_Phenomenon8 weather_thermograph2)
	(weather_have_image weather_Phenomenon9 weather_infrared0)
	(weather_have_image weather_Planet10 weather_infrared0)
	(weather_have_image weather_Planet11 weather_infrared1)
	(weather_have_image weather_Planet12 weather_thermograph2)
	(weather_have_image weather_Phenomenon14 weather_infrared0)
	(weather_have_image weather_Phenomenon15 weather_infrared0)
	(weather_have_image weather_Planet16 weather_infrared1)
	(weather_have_image weather_Planet18 weather_infrared0)
	(weather_have_image weather_Planet19 weather_infrared0)
	(weather_have_image weather_Phenomenon20 weather_infrared1)
	(weather_have_image weather_Planet21 weather_infrared0)
	(weather_have_image weather_Star22 weather_infrared1)
	(weather_have_image weather_Star23 weather_thermograph2)
	(weather_have_image weather_Planet24 weather_infrared1)
	(weather_have_image weather_Planet25 weather_infrared0)
	(weather_have_image weather_Phenomenon26 weather_thermograph2)
	(weather_have_image weather_Star27 weather_infrared0)
	(weather_have_image weather_Planet28 weather_infrared0)
	(weather_have_image weather_Planet29 weather_infrared0)
	(weather_have_image weather_Star30 weather_infrared1)
	(weather_have_image weather_Planet32 weather_thermograph2)
	(weather_have_image weather_Phenomenon33 weather_infrared0)
	(weather_have_image weather_Phenomenon34 weather_infrared1)
	(weather_have_image weather_Star35 weather_thermograph2)
	(weather_have_image weather_Planet36 weather_infrared0)
	(weather_have_image weather_Star37 weather_thermograph2)
	(weather_have_image weather_Star38 weather_thermograph2)
	(weather_have_image weather_Planet39 weather_infrared1)
	(weather_have_image weather_Star40 weather_thermograph2)
	(weather_have_image weather_Planet41 weather_thermograph2)
	(weather_have_image weather_Planet42 weather_infrared0)
	(weather_have_image weather_Phenomenon43 weather_thermograph2)
	(weather_have_image weather_Planet44 weather_infrared1)
	(weather_have_image weather_Phenomenon45 weather_thermograph2)
	(weather_have_image weather_Phenomenon46 weather_infrared0)
	(weather_have_image weather_Phenomenon47 weather_infrared0)
	(weather_have_image weather_Planet48 weather_thermograph2)
	(weather_have_image weather_Planet49 weather_thermograph2)
	(weather_have_image weather_Planet50 weather_thermograph2)
	(weather_have_image weather_Phenomenon51 weather_thermograph2)
	(weather_have_image weather_Phenomenon52 weather_infrared1)
	(weather_have_image weather_Star53 weather_infrared1)
	(weather_have_image weather_Star54 weather_infrared0)
	(weather_have_image weather_Phenomenon55 weather_thermograph2)
	(weather_have_image weather_Planet56 weather_thermograph2)
	(weather_have_image weather_Phenomenon57 weather_thermograph2)
	(weather_have_image weather_Star58 weather_infrared1)
	(weather_have_image weather_Star59 weather_thermograph2)
	(weather_have_image weather_Phenomenon60 weather_infrared0)
	(weather_have_image weather_Phenomenon61 weather_thermograph2)
	(weather_have_image weather_Phenomenon62 weather_infrared0)
	(weather_have_image weather_Planet63 weather_thermograph2)
	(weather_have_image weather_Planet64 weather_infrared0)
	(weather_have_image weather_Star65 weather_infrared1)
	(weather_have_image weather_Planet67 weather_thermograph2)
	(weather_have_image weather_Planet68 weather_infrared0)
	(weather_have_image weather_Phenomenon69 weather_infrared0)
	(weather_have_image weather_Star70 weather_infrared1)
	(weather_have_image weather_Planet71 weather_infrared1)
	(weather_have_image weather_Phenomenon72 weather_infrared0)
))

)
