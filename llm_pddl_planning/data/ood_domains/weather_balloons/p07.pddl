(define (problem weather_strips-sat-weather_x-1)
(:domain weather_balloons)
(:objects
	weather_weather-balloon0
	weather_sensor-pod0
	weather_sensor-pod1
	weather_sensor-pod2
	weather_weather-balloon1
	weather_sensor-pod3
	weather_weather-balloon2
	weather_sensor-pod4
	weather_weather-balloon3
	weather_sensor-pod5
	weather_sensor-pod6
	weather_sensor-pod7
	weather_weather-balloon4
	weather_sensor-pod8
	weather_weather-balloon5
	weather_sensor-pod9
	weather_weather-balloon6
	weather_sensor-pod10
	weather_sensor-pod11
	weather_weather-balloon7
	weather_sensor-pod12
	weather_weather-balloon8
	weather_sensor-pod13
	weather_weather-balloon9
	weather_sensor-pod14
	weather_sensor-pod15
	weather_sensor-pod16
	weather_image3
	weather_image2
	weather_image0
	weather_image1
	weather_GroundStation2
	weather_GroundStation0
	weather_GroundStation4
	weather_Star1
	weather_Star3
	weather_Phenomenon5
	weather_Star6
	weather_Star7
	weather_Planet8
	weather_Planet9
	weather_Planet10
	weather_Planet11
	weather_Planet12
	weather_Phenomenon13
	weather_Star14
	weather_Phenomenon15
	weather_Phenomenon16
	weather_Phenomenon17
	weather_Phenomenon18
	weather_Planet19
	weather_Star20
	weather_Star21
	weather_Planet22
	weather_Phenomenon23
	weather_Star24
	weather_Planet25
	weather_Phenomenon26
	weather_Star27
	weather_Planet28
	weather_Star29
	weather_Planet30
	weather_Star31
	weather_Planet32
	weather_Planet33
	weather_Planet34
	weather_Planet35
	weather_Planet36
	weather_Planet37
	weather_Phenomenon38
	weather_Planet39
	weather_Phenomenon40
	weather_Phenomenon41
	weather_Star42
	weather_Star43
	weather_Planet44
	weather_Planet45
	weather_Planet46
	weather_Star47
	weather_Planet48
	weather_Planet49
	weather_Star50
	weather_Phenomenon51
	weather_Phenomenon52
	weather_Star53
	weather_Phenomenon54
	weather_Planet55
	weather_Phenomenon56
	weather_Phenomenon57
	weather_Star58
	weather_Phenomenon59
	weather_Planet60
	weather_Phenomenon61
	weather_Star62
	weather_Planet63
	weather_Planet64
	weather_Planet65
	weather_Phenomenon66
	weather_Phenomenon67
	weather_Planet68
	weather_Phenomenon69
	weather_Planet70
	weather_Star71
	weather_Star72
	weather_Phenomenon73
	weather_Star74
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_image0)
	(weather_supports weather_sensor-pod0 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_GroundStation0)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_image1)
	(weather_supports weather_sensor-pod1 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_GroundStation2)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_image3)
	(weather_supports weather_sensor-pod2 weather_image1)
	(weather_supports weather_sensor-pod2 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_GroundStation0)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Phenomenon16)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_image1)
	(weather_supports weather_sensor-pod3 weather_image3)
	(weather_supports weather_sensor-pod3 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_GroundStation4)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Star50)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_Star1)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Phenomenon52)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_image0)
	(weather_supports weather_sensor-pod5 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_GroundStation2)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_GroundStation4)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_GroundStation2)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Phenomenon13)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_GroundStation2)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Star14)
	(weather_weather-balloon weather_weather-balloon5)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_GroundStation0)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon5)
	(weather_battery_avail weather_weather-balloon5)
	(weather_facing weather_weather-balloon5 weather_Planet30)
	(weather_weather-balloon weather_weather-balloon6)
	(weather_sensor-pod weather_sensor-pod10)
	(weather_supports weather_sensor-pod10 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod10 weather_Star1)
	(weather_sensor-pod weather_sensor-pod11)
	(weather_supports weather_sensor-pod11 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod11 weather_Star3)
	(weather_on_board weather_sensor-pod10 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod11 weather_weather-balloon6)
	(weather_battery_avail weather_weather-balloon6)
	(weather_facing weather_weather-balloon6 weather_Star3)
	(weather_weather-balloon weather_weather-balloon7)
	(weather_sensor-pod weather_sensor-pod12)
	(weather_supports weather_sensor-pod12 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod12 weather_GroundStation4)
	(weather_on_board weather_sensor-pod12 weather_weather-balloon7)
	(weather_battery_avail weather_weather-balloon7)
	(weather_facing weather_weather-balloon7 weather_GroundStation4)
	(weather_weather-balloon weather_weather-balloon8)
	(weather_sensor-pod weather_sensor-pod13)
	(weather_supports weather_sensor-pod13 weather_image3)
	(weather_supports weather_sensor-pod13 weather_image1)
	(weather_supports weather_sensor-pod13 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod13 weather_Star1)
	(weather_on_board weather_sensor-pod13 weather_weather-balloon8)
	(weather_battery_avail weather_weather-balloon8)
	(weather_facing weather_weather-balloon8 weather_Planet37)
	(weather_weather-balloon weather_weather-balloon9)
	(weather_sensor-pod weather_sensor-pod14)
	(weather_supports weather_sensor-pod14 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod14 weather_Star1)
	(weather_sensor-pod weather_sensor-pod15)
	(weather_supports weather_sensor-pod15 weather_image0)
	(weather_supports weather_sensor-pod15 weather_image1)
	(weather_supports weather_sensor-pod15 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod15 weather_Star1)
	(weather_sensor-pod weather_sensor-pod16)
	(weather_supports weather_sensor-pod16 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod16 weather_Star3)
	(weather_on_board weather_sensor-pod14 weather_weather-balloon9)
	(weather_on_board weather_sensor-pod15 weather_weather-balloon9)
	(weather_on_board weather_sensor-pod16 weather_weather-balloon9)
	(weather_battery_avail weather_weather-balloon9)
	(weather_facing weather_weather-balloon9 weather_Planet9)
	(weather_spectrum weather_image3)
	(weather_spectrum weather_image2)
	(weather_spectrum weather_image0)
	(weather_spectrum weather_image1)
	(weather_wind-sector weather_GroundStation2)
	(weather_wind-sector weather_GroundStation0)
	(weather_wind-sector weather_GroundStation4)
	(weather_wind-sector weather_Star1)
	(weather_wind-sector weather_Star3)
	(weather_wind-sector weather_Phenomenon5)
	(weather_wind-sector weather_Star6)
	(weather_wind-sector weather_Star7)
	(weather_wind-sector weather_Planet8)
	(weather_wind-sector weather_Planet9)
	(weather_wind-sector weather_Planet10)
	(weather_wind-sector weather_Planet11)
	(weather_wind-sector weather_Planet12)
	(weather_wind-sector weather_Phenomenon13)
	(weather_wind-sector weather_Star14)
	(weather_wind-sector weather_Phenomenon15)
	(weather_wind-sector weather_Phenomenon16)
	(weather_wind-sector weather_Phenomenon17)
	(weather_wind-sector weather_Phenomenon18)
	(weather_wind-sector weather_Planet19)
	(weather_wind-sector weather_Star20)
	(weather_wind-sector weather_Star21)
	(weather_wind-sector weather_Planet22)
	(weather_wind-sector weather_Phenomenon23)
	(weather_wind-sector weather_Star24)
	(weather_wind-sector weather_Planet25)
	(weather_wind-sector weather_Phenomenon26)
	(weather_wind-sector weather_Star27)
	(weather_wind-sector weather_Planet28)
	(weather_wind-sector weather_Star29)
	(weather_wind-sector weather_Planet30)
	(weather_wind-sector weather_Star31)
	(weather_wind-sector weather_Planet32)
	(weather_wind-sector weather_Planet33)
	(weather_wind-sector weather_Planet34)
	(weather_wind-sector weather_Planet35)
	(weather_wind-sector weather_Planet36)
	(weather_wind-sector weather_Planet37)
	(weather_wind-sector weather_Phenomenon38)
	(weather_wind-sector weather_Planet39)
	(weather_wind-sector weather_Phenomenon40)
	(weather_wind-sector weather_Phenomenon41)
	(weather_wind-sector weather_Star42)
	(weather_wind-sector weather_Star43)
	(weather_wind-sector weather_Planet44)
	(weather_wind-sector weather_Planet45)
	(weather_wind-sector weather_Planet46)
	(weather_wind-sector weather_Star47)
	(weather_wind-sector weather_Planet48)
	(weather_wind-sector weather_Planet49)
	(weather_wind-sector weather_Star50)
	(weather_wind-sector weather_Phenomenon51)
	(weather_wind-sector weather_Phenomenon52)
	(weather_wind-sector weather_Star53)
	(weather_wind-sector weather_Phenomenon54)
	(weather_wind-sector weather_Planet55)
	(weather_wind-sector weather_Phenomenon56)
	(weather_wind-sector weather_Phenomenon57)
	(weather_wind-sector weather_Star58)
	(weather_wind-sector weather_Phenomenon59)
	(weather_wind-sector weather_Planet60)
	(weather_wind-sector weather_Phenomenon61)
	(weather_wind-sector weather_Star62)
	(weather_wind-sector weather_Planet63)
	(weather_wind-sector weather_Planet64)
	(weather_wind-sector weather_Planet65)
	(weather_wind-sector weather_Phenomenon66)
	(weather_wind-sector weather_Phenomenon67)
	(weather_wind-sector weather_Planet68)
	(weather_wind-sector weather_Phenomenon69)
	(weather_wind-sector weather_Planet70)
	(weather_wind-sector weather_Star71)
	(weather_wind-sector weather_Star72)
	(weather_wind-sector weather_Phenomenon73)
	(weather_wind-sector weather_Star74)
)
(:goal (and
	(weather_facing weather_weather-balloon2 weather_Planet19)
	(weather_have_image weather_Phenomenon5 weather_image0)
	(weather_have_image weather_Star6 weather_image1)
	(weather_have_image weather_Star7 weather_image0)
	(weather_have_image weather_Planet8 weather_image0)
	(weather_have_image weather_Planet9 weather_image3)
	(weather_have_image weather_Planet10 weather_image0)
	(weather_have_image weather_Planet11 weather_image2)
	(weather_have_image weather_Planet12 weather_image1)
	(weather_have_image weather_Phenomenon13 weather_image3)
	(weather_have_image weather_Star14 weather_image3)
	(weather_have_image weather_Phenomenon15 weather_image3)
	(weather_have_image weather_Phenomenon16 weather_image3)
	(weather_have_image weather_Phenomenon17 weather_image2)
	(weather_have_image weather_Phenomenon18 weather_image0)
	(weather_have_image weather_Planet19 weather_image0)
	(weather_have_image weather_Star20 weather_image0)
	(weather_have_image weather_Star21 weather_image0)
	(weather_have_image weather_Planet22 weather_image3)
	(weather_have_image weather_Phenomenon23 weather_image2)
	(weather_have_image weather_Star24 weather_image3)
	(weather_have_image weather_Planet25 weather_image1)
	(weather_have_image weather_Phenomenon26 weather_image2)
	(weather_have_image weather_Star27 weather_image3)
	(weather_have_image weather_Planet28 weather_image3)
	(weather_have_image weather_Star29 weather_image3)
	(weather_have_image weather_Planet30 weather_image0)
	(weather_have_image weather_Planet32 weather_image0)
	(weather_have_image weather_Planet34 weather_image1)
	(weather_have_image weather_Planet35 weather_image2)
	(weather_have_image weather_Planet36 weather_image2)
	(weather_have_image weather_Planet37 weather_image2)
	(weather_have_image weather_Phenomenon38 weather_image0)
	(weather_have_image weather_Planet39 weather_image0)
	(weather_have_image weather_Phenomenon40 weather_image1)
	(weather_have_image weather_Phenomenon41 weather_image1)
	(weather_have_image weather_Star42 weather_image2)
	(weather_have_image weather_Star43 weather_image2)
	(weather_have_image weather_Planet44 weather_image3)
	(weather_have_image weather_Planet45 weather_image2)
	(weather_have_image weather_Star47 weather_image1)
	(weather_have_image weather_Planet48 weather_image3)
	(weather_have_image weather_Planet49 weather_image3)
	(weather_have_image weather_Star50 weather_image1)
	(weather_have_image weather_Phenomenon51 weather_image0)
	(weather_have_image weather_Phenomenon52 weather_image1)
	(weather_have_image weather_Star53 weather_image0)
	(weather_have_image weather_Phenomenon54 weather_image0)
	(weather_have_image weather_Planet55 weather_image1)
	(weather_have_image weather_Phenomenon57 weather_image1)
	(weather_have_image weather_Phenomenon59 weather_image1)
	(weather_have_image weather_Planet60 weather_image1)
	(weather_have_image weather_Phenomenon61 weather_image3)
	(weather_have_image weather_Star62 weather_image3)
	(weather_have_image weather_Planet63 weather_image2)
	(weather_have_image weather_Planet64 weather_image0)
	(weather_have_image weather_Planet65 weather_image3)
	(weather_have_image weather_Phenomenon66 weather_image0)
	(weather_have_image weather_Phenomenon67 weather_image1)
	(weather_have_image weather_Planet68 weather_image0)
	(weather_have_image weather_Planet70 weather_image0)
	(weather_have_image weather_Star71 weather_image0)
	(weather_have_image weather_Star72 weather_image1)
	(weather_have_image weather_Phenomenon73 weather_image0)
	(weather_have_image weather_Star74 weather_image0)
))

)
