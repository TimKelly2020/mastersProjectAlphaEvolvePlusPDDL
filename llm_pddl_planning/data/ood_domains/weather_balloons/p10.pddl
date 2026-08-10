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
	weather_weather-balloon2
	weather_sensor-pod6
	weather_weather-balloon3
	weather_sensor-pod7
	weather_sensor-pod8
	weather_weather-balloon4
	weather_sensor-pod9
	weather_sensor-pod10
	weather_weather-balloon5
	weather_sensor-pod11
	weather_sensor-pod12
	weather_sensor-pod13
	weather_weather-balloon6
	weather_sensor-pod14
	weather_weather-balloon7
	weather_sensor-pod15
	weather_sensor-pod16
	weather_weather-balloon8
	weather_sensor-pod17
	weather_sensor-pod18
	weather_sensor-pod19
	weather_weather-balloon9
	weather_sensor-pod20
	weather_sensor-pod21
	weather_sensor-pod22
	weather_weather-balloon10
	weather_sensor-pod23
	weather_sensor-pod24
	weather_weather-balloon11
	weather_sensor-pod25
	weather_weather-balloon12
	weather_sensor-pod26
	weather_weather-balloon13
	weather_sensor-pod27
	weather_weather-balloon14
	weather_sensor-pod28
	weather_sensor-pod29
	weather_sensor-pod30
	weather_spectrograph1
	weather_infrared3
	weather_image4
	weather_infrared0
	weather_image2
	weather_Star4
	weather_Star2
	weather_Star1
	weather_GroundStation3
	weather_Star0
	weather_Planet5
	weather_Star6
	weather_Star7
	weather_Phenomenon8
	weather_Planet9
	weather_Planet10
	weather_Star11
	weather_Star12
	weather_Phenomenon13
	weather_Phenomenon14
	weather_Star15
	weather_Star16
	weather_Planet17
	weather_Phenomenon18
	weather_Star19
	weather_Phenomenon20
	weather_Star21
	weather_Star22
	weather_Star23
	weather_Star24
	weather_Phenomenon25
	weather_Star26
	weather_Planet27
	weather_Planet28
	weather_Planet29
	weather_Planet30
	weather_Planet31
	weather_Planet32
	weather_Star33
	weather_Planet34
	weather_Star35
	weather_Phenomenon36
	weather_Star37
	weather_Phenomenon38
	weather_Phenomenon39
	weather_Star40
	weather_Phenomenon41
	weather_Phenomenon42
	weather_Planet43
	weather_Planet44
	weather_Planet45
	weather_Star46
	weather_Phenomenon47
	weather_Phenomenon48
	weather_Planet49
	weather_Star50
	weather_Planet51
	weather_Star52
	weather_Phenomenon53
	weather_Star54
	weather_Planet55
	weather_Phenomenon56
	weather_Planet57
	weather_Phenomenon58
	weather_Planet59
	weather_Planet60
	weather_Star61
	weather_Phenomenon62
	weather_Star63
	weather_Star64
	weather_Star65
	weather_Phenomenon66
	weather_Planet67
	weather_Planet68
	weather_Planet69
	weather_Phenomenon70
	weather_Phenomenon71
	weather_Star72
	weather_Planet73
	weather_Planet74
	weather_Star75
	weather_Planet76
	weather_Star77
	weather_Planet78
	weather_Star79
	weather_Phenomenon80
	weather_Planet81
	weather_Planet82
	weather_Star83
	weather_Planet84
	weather_Phenomenon85
	weather_Star86
	weather_Planet87
	weather_Planet88
	weather_Planet89
	weather_Phenomenon90
	weather_Phenomenon91
	weather_Star92
	weather_Planet93
	weather_Phenomenon94
	weather_Planet95
	weather_Planet96
	weather_Phenomenon97
	weather_Phenomenon98
	weather_Planet99
	weather_Phenomenon100
	weather_Phenomenon101
	weather_Planet102
	weather_Planet103
	weather_Planet104
	weather_Star105
	weather_Star106
	weather_Star107
	weather_Phenomenon108
	weather_Phenomenon109
	weather_Phenomenon110
	weather_Star111
	weather_Planet112
	weather_Phenomenon113
	weather_Planet114
	weather_Star115
	weather_Phenomenon116
	weather_Phenomenon117
	weather_Phenomenon118
	weather_Phenomenon119
	weather_Phenomenon120
	weather_Planet121
	weather_Star122
	weather_Phenomenon123
	weather_Planet124
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_Star2)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_image2)
	(weather_supports weather_sensor-pod1 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_Star1)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_infrared3)
	(weather_supports weather_sensor-pod2 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_GroundStation3)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Star24)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_image2)
	(weather_supports weather_sensor-pod3 weather_infrared0)
	(weather_supports weather_sensor-pod3 weather_infrared3)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_Star1)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_infrared0)
	(weather_supports weather_sensor-pod4 weather_image2)
	(weather_supports weather_sensor-pod4 weather_spectrograph1)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_Star4)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_Star4)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Star72)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_GroundStation3)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Phenomenon71)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_Star0)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_image4)
	(weather_supports weather_sensor-pod8 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_Star4)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Planet10)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_Star1)
	(weather_sensor-pod weather_sensor-pod10)
	(weather_supports weather_sensor-pod10 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod10 weather_Star1)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod10 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Star86)
	(weather_weather-balloon weather_weather-balloon5)
	(weather_sensor-pod weather_sensor-pod11)
	(weather_supports weather_sensor-pod11 weather_image4)
	(weather_supports weather_sensor-pod11 weather_infrared0)
	(weather_supports weather_sensor-pod11 weather_spectrograph1)
	(weather_calibration_storm-cell weather_sensor-pod11 weather_Star2)
	(weather_sensor-pod weather_sensor-pod12)
	(weather_supports weather_sensor-pod12 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod12 weather_GroundStation3)
	(weather_sensor-pod weather_sensor-pod13)
	(weather_supports weather_sensor-pod13 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod13 weather_Star2)
	(weather_on_board weather_sensor-pod11 weather_weather-balloon5)
	(weather_on_board weather_sensor-pod12 weather_weather-balloon5)
	(weather_on_board weather_sensor-pod13 weather_weather-balloon5)
	(weather_battery_avail weather_weather-balloon5)
	(weather_facing weather_weather-balloon5 weather_Star37)
	(weather_weather-balloon weather_weather-balloon6)
	(weather_sensor-pod weather_sensor-pod14)
	(weather_supports weather_sensor-pod14 weather_infrared3)
	(weather_supports weather_sensor-pod14 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod14 weather_Star4)
	(weather_on_board weather_sensor-pod14 weather_weather-balloon6)
	(weather_battery_avail weather_weather-balloon6)
	(weather_facing weather_weather-balloon6 weather_Planet95)
	(weather_weather-balloon weather_weather-balloon7)
	(weather_sensor-pod weather_sensor-pod15)
	(weather_supports weather_sensor-pod15 weather_infrared3)
	(weather_calibration_storm-cell weather_sensor-pod15 weather_Star4)
	(weather_sensor-pod weather_sensor-pod16)
	(weather_supports weather_sensor-pod16 weather_infrared3)
	(weather_calibration_storm-cell weather_sensor-pod16 weather_GroundStation3)
	(weather_on_board weather_sensor-pod15 weather_weather-balloon7)
	(weather_on_board weather_sensor-pod16 weather_weather-balloon7)
	(weather_battery_avail weather_weather-balloon7)
	(weather_facing weather_weather-balloon7 weather_Phenomenon20)
	(weather_weather-balloon weather_weather-balloon8)
	(weather_sensor-pod weather_sensor-pod17)
	(weather_supports weather_sensor-pod17 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod17 weather_Star1)
	(weather_sensor-pod weather_sensor-pod18)
	(weather_supports weather_sensor-pod18 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod18 weather_Star2)
	(weather_sensor-pod weather_sensor-pod19)
	(weather_supports weather_sensor-pod19 weather_spectrograph1)
	(weather_calibration_storm-cell weather_sensor-pod19 weather_Star1)
	(weather_on_board weather_sensor-pod17 weather_weather-balloon8)
	(weather_on_board weather_sensor-pod18 weather_weather-balloon8)
	(weather_on_board weather_sensor-pod19 weather_weather-balloon8)
	(weather_battery_avail weather_weather-balloon8)
	(weather_facing weather_weather-balloon8 weather_Star115)
	(weather_weather-balloon weather_weather-balloon9)
	(weather_sensor-pod weather_sensor-pod20)
	(weather_supports weather_sensor-pod20 weather_image4)
	(weather_supports weather_sensor-pod20 weather_infrared0)
	(weather_supports weather_sensor-pod20 weather_spectrograph1)
	(weather_calibration_storm-cell weather_sensor-pod20 weather_Star4)
	(weather_sensor-pod weather_sensor-pod21)
	(weather_supports weather_sensor-pod21 weather_infrared3)
	(weather_supports weather_sensor-pod21 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod21 weather_Star0)
	(weather_sensor-pod weather_sensor-pod22)
	(weather_supports weather_sensor-pod22 weather_spectrograph1)
	(weather_supports weather_sensor-pod22 weather_infrared0)
	(weather_supports weather_sensor-pod22 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod22 weather_Star4)
	(weather_on_board weather_sensor-pod20 weather_weather-balloon9)
	(weather_on_board weather_sensor-pod21 weather_weather-balloon9)
	(weather_on_board weather_sensor-pod22 weather_weather-balloon9)
	(weather_battery_avail weather_weather-balloon9)
	(weather_facing weather_weather-balloon9 weather_Planet124)
	(weather_weather-balloon weather_weather-balloon10)
	(weather_sensor-pod weather_sensor-pod23)
	(weather_supports weather_sensor-pod23 weather_infrared3)
	(weather_supports weather_sensor-pod23 weather_infrared0)
	(weather_supports weather_sensor-pod23 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod23 weather_Star2)
	(weather_sensor-pod weather_sensor-pod24)
	(weather_supports weather_sensor-pod24 weather_image4)
	(weather_supports weather_sensor-pod24 weather_infrared3)
	(weather_supports weather_sensor-pod24 weather_spectrograph1)
	(weather_calibration_storm-cell weather_sensor-pod24 weather_Star2)
	(weather_on_board weather_sensor-pod23 weather_weather-balloon10)
	(weather_on_board weather_sensor-pod24 weather_weather-balloon10)
	(weather_battery_avail weather_weather-balloon10)
	(weather_facing weather_weather-balloon10 weather_Planet93)
	(weather_weather-balloon weather_weather-balloon11)
	(weather_sensor-pod weather_sensor-pod25)
	(weather_supports weather_sensor-pod25 weather_spectrograph1)
	(weather_calibration_storm-cell weather_sensor-pod25 weather_GroundStation3)
	(weather_on_board weather_sensor-pod25 weather_weather-balloon11)
	(weather_battery_avail weather_weather-balloon11)
	(weather_facing weather_weather-balloon11 weather_Planet17)
	(weather_weather-balloon weather_weather-balloon12)
	(weather_sensor-pod weather_sensor-pod26)
	(weather_supports weather_sensor-pod26 weather_infrared0)
	(weather_supports weather_sensor-pod26 weather_infrared3)
	(weather_calibration_storm-cell weather_sensor-pod26 weather_GroundStation3)
	(weather_on_board weather_sensor-pod26 weather_weather-balloon12)
	(weather_battery_avail weather_weather-balloon12)
	(weather_facing weather_weather-balloon12 weather_Star63)
	(weather_weather-balloon weather_weather-balloon13)
	(weather_sensor-pod weather_sensor-pod27)
	(weather_supports weather_sensor-pod27 weather_infrared3)
	(weather_supports weather_sensor-pod27 weather_image2)
	(weather_supports weather_sensor-pod27 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod27 weather_Star1)
	(weather_on_board weather_sensor-pod27 weather_weather-balloon13)
	(weather_battery_avail weather_weather-balloon13)
	(weather_facing weather_weather-balloon13 weather_Star92)
	(weather_weather-balloon weather_weather-balloon14)
	(weather_sensor-pod weather_sensor-pod28)
	(weather_supports weather_sensor-pod28 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod28 weather_Star0)
	(weather_sensor-pod weather_sensor-pod29)
	(weather_supports weather_sensor-pod29 weather_image2)
	(weather_supports weather_sensor-pod29 weather_infrared0)
	(weather_supports weather_sensor-pod29 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod29 weather_GroundStation3)
	(weather_sensor-pod weather_sensor-pod30)
	(weather_supports weather_sensor-pod30 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod30 weather_Star0)
	(weather_on_board weather_sensor-pod28 weather_weather-balloon14)
	(weather_on_board weather_sensor-pod29 weather_weather-balloon14)
	(weather_on_board weather_sensor-pod30 weather_weather-balloon14)
	(weather_battery_avail weather_weather-balloon14)
	(weather_facing weather_weather-balloon14 weather_Phenomenon85)
	(weather_spectrum weather_spectrograph1)
	(weather_spectrum weather_infrared3)
	(weather_spectrum weather_image4)
	(weather_spectrum weather_infrared0)
	(weather_spectrum weather_image2)
	(weather_wind-sector weather_Star4)
	(weather_wind-sector weather_Star2)
	(weather_wind-sector weather_Star1)
	(weather_wind-sector weather_GroundStation3)
	(weather_wind-sector weather_Star0)
	(weather_wind-sector weather_Planet5)
	(weather_wind-sector weather_Star6)
	(weather_wind-sector weather_Star7)
	(weather_wind-sector weather_Phenomenon8)
	(weather_wind-sector weather_Planet9)
	(weather_wind-sector weather_Planet10)
	(weather_wind-sector weather_Star11)
	(weather_wind-sector weather_Star12)
	(weather_wind-sector weather_Phenomenon13)
	(weather_wind-sector weather_Phenomenon14)
	(weather_wind-sector weather_Star15)
	(weather_wind-sector weather_Star16)
	(weather_wind-sector weather_Planet17)
	(weather_wind-sector weather_Phenomenon18)
	(weather_wind-sector weather_Star19)
	(weather_wind-sector weather_Phenomenon20)
	(weather_wind-sector weather_Star21)
	(weather_wind-sector weather_Star22)
	(weather_wind-sector weather_Star23)
	(weather_wind-sector weather_Star24)
	(weather_wind-sector weather_Phenomenon25)
	(weather_wind-sector weather_Star26)
	(weather_wind-sector weather_Planet27)
	(weather_wind-sector weather_Planet28)
	(weather_wind-sector weather_Planet29)
	(weather_wind-sector weather_Planet30)
	(weather_wind-sector weather_Planet31)
	(weather_wind-sector weather_Planet32)
	(weather_wind-sector weather_Star33)
	(weather_wind-sector weather_Planet34)
	(weather_wind-sector weather_Star35)
	(weather_wind-sector weather_Phenomenon36)
	(weather_wind-sector weather_Star37)
	(weather_wind-sector weather_Phenomenon38)
	(weather_wind-sector weather_Phenomenon39)
	(weather_wind-sector weather_Star40)
	(weather_wind-sector weather_Phenomenon41)
	(weather_wind-sector weather_Phenomenon42)
	(weather_wind-sector weather_Planet43)
	(weather_wind-sector weather_Planet44)
	(weather_wind-sector weather_Planet45)
	(weather_wind-sector weather_Star46)
	(weather_wind-sector weather_Phenomenon47)
	(weather_wind-sector weather_Phenomenon48)
	(weather_wind-sector weather_Planet49)
	(weather_wind-sector weather_Star50)
	(weather_wind-sector weather_Planet51)
	(weather_wind-sector weather_Star52)
	(weather_wind-sector weather_Phenomenon53)
	(weather_wind-sector weather_Star54)
	(weather_wind-sector weather_Planet55)
	(weather_wind-sector weather_Phenomenon56)
	(weather_wind-sector weather_Planet57)
	(weather_wind-sector weather_Phenomenon58)
	(weather_wind-sector weather_Planet59)
	(weather_wind-sector weather_Planet60)
	(weather_wind-sector weather_Star61)
	(weather_wind-sector weather_Phenomenon62)
	(weather_wind-sector weather_Star63)
	(weather_wind-sector weather_Star64)
	(weather_wind-sector weather_Star65)
	(weather_wind-sector weather_Phenomenon66)
	(weather_wind-sector weather_Planet67)
	(weather_wind-sector weather_Planet68)
	(weather_wind-sector weather_Planet69)
	(weather_wind-sector weather_Phenomenon70)
	(weather_wind-sector weather_Phenomenon71)
	(weather_wind-sector weather_Star72)
	(weather_wind-sector weather_Planet73)
	(weather_wind-sector weather_Planet74)
	(weather_wind-sector weather_Star75)
	(weather_wind-sector weather_Planet76)
	(weather_wind-sector weather_Star77)
	(weather_wind-sector weather_Planet78)
	(weather_wind-sector weather_Star79)
	(weather_wind-sector weather_Phenomenon80)
	(weather_wind-sector weather_Planet81)
	(weather_wind-sector weather_Planet82)
	(weather_wind-sector weather_Star83)
	(weather_wind-sector weather_Planet84)
	(weather_wind-sector weather_Phenomenon85)
	(weather_wind-sector weather_Star86)
	(weather_wind-sector weather_Planet87)
	(weather_wind-sector weather_Planet88)
	(weather_wind-sector weather_Planet89)
	(weather_wind-sector weather_Phenomenon90)
	(weather_wind-sector weather_Phenomenon91)
	(weather_wind-sector weather_Star92)
	(weather_wind-sector weather_Planet93)
	(weather_wind-sector weather_Phenomenon94)
	(weather_wind-sector weather_Planet95)
	(weather_wind-sector weather_Planet96)
	(weather_wind-sector weather_Phenomenon97)
	(weather_wind-sector weather_Phenomenon98)
	(weather_wind-sector weather_Planet99)
	(weather_wind-sector weather_Phenomenon100)
	(weather_wind-sector weather_Phenomenon101)
	(weather_wind-sector weather_Planet102)
	(weather_wind-sector weather_Planet103)
	(weather_wind-sector weather_Planet104)
	(weather_wind-sector weather_Star105)
	(weather_wind-sector weather_Star106)
	(weather_wind-sector weather_Star107)
	(weather_wind-sector weather_Phenomenon108)
	(weather_wind-sector weather_Phenomenon109)
	(weather_wind-sector weather_Phenomenon110)
	(weather_wind-sector weather_Star111)
	(weather_wind-sector weather_Planet112)
	(weather_wind-sector weather_Phenomenon113)
	(weather_wind-sector weather_Planet114)
	(weather_wind-sector weather_Star115)
	(weather_wind-sector weather_Phenomenon116)
	(weather_wind-sector weather_Phenomenon117)
	(weather_wind-sector weather_Phenomenon118)
	(weather_wind-sector weather_Phenomenon119)
	(weather_wind-sector weather_Phenomenon120)
	(weather_wind-sector weather_Planet121)
	(weather_wind-sector weather_Star122)
	(weather_wind-sector weather_Phenomenon123)
	(weather_wind-sector weather_Planet124)
)
(:goal (and
	(weather_facing weather_weather-balloon1 weather_Star0)
	(weather_facing weather_weather-balloon2 weather_Star61)
	(weather_facing weather_weather-balloon4 weather_Phenomenon123)
	(weather_facing weather_weather-balloon5 weather_Phenomenon80)
	(weather_facing weather_weather-balloon9 weather_Phenomenon14)
	(weather_facing weather_weather-balloon14 weather_Planet124)
	(weather_have_image weather_Planet5 weather_image4)
	(weather_have_image weather_Star6 weather_infrared3)
	(weather_have_image weather_Star7 weather_image4)
	(weather_have_image weather_Phenomenon8 weather_image4)
	(weather_have_image weather_Planet9 weather_infrared0)
	(weather_have_image weather_Planet10 weather_infrared3)
	(weather_have_image weather_Star12 weather_image4)
	(weather_have_image weather_Phenomenon13 weather_image4)
	(weather_have_image weather_Phenomenon14 weather_spectrograph1)
	(weather_have_image weather_Star15 weather_spectrograph1)
	(weather_have_image weather_Star16 weather_image2)
	(weather_have_image weather_Planet17 weather_infrared3)
	(weather_have_image weather_Phenomenon18 weather_image4)
	(weather_have_image weather_Star19 weather_infrared3)
	(weather_have_image weather_Phenomenon20 weather_image4)
	(weather_have_image weather_Star21 weather_image4)
	(weather_have_image weather_Star22 weather_image4)
	(weather_have_image weather_Star23 weather_image2)
	(weather_have_image weather_Star24 weather_image2)
	(weather_have_image weather_Phenomenon25 weather_image4)
	(weather_have_image weather_Planet28 weather_image4)
	(weather_have_image weather_Planet29 weather_image4)
	(weather_have_image weather_Planet30 weather_infrared3)
	(weather_have_image weather_Planet31 weather_infrared3)
	(weather_have_image weather_Planet32 weather_spectrograph1)
	(weather_have_image weather_Star33 weather_infrared3)
	(weather_have_image weather_Planet34 weather_image4)
	(weather_have_image weather_Star35 weather_image2)
	(weather_have_image weather_Star37 weather_image2)
	(weather_have_image weather_Phenomenon38 weather_image4)
	(weather_have_image weather_Phenomenon39 weather_spectrograph1)
	(weather_have_image weather_Star40 weather_infrared3)
	(weather_have_image weather_Phenomenon41 weather_spectrograph1)
	(weather_have_image weather_Phenomenon42 weather_spectrograph1)
	(weather_have_image weather_Planet44 weather_infrared3)
	(weather_have_image weather_Planet45 weather_infrared0)
	(weather_have_image weather_Star46 weather_image4)
	(weather_have_image weather_Phenomenon47 weather_infrared3)
	(weather_have_image weather_Phenomenon48 weather_image4)
	(weather_have_image weather_Planet49 weather_infrared0)
	(weather_have_image weather_Star50 weather_infrared3)
	(weather_have_image weather_Planet51 weather_infrared0)
	(weather_have_image weather_Star52 weather_infrared3)
	(weather_have_image weather_Star54 weather_spectrograph1)
	(weather_have_image weather_Planet55 weather_spectrograph1)
	(weather_have_image weather_Phenomenon56 weather_infrared3)
	(weather_have_image weather_Planet57 weather_image4)
	(weather_have_image weather_Planet59 weather_image4)
	(weather_have_image weather_Planet60 weather_infrared3)
	(weather_have_image weather_Star61 weather_image2)
	(weather_have_image weather_Phenomenon62 weather_infrared3)
	(weather_have_image weather_Star63 weather_infrared3)
	(weather_have_image weather_Star64 weather_image4)
	(weather_have_image weather_Star65 weather_image2)
	(weather_have_image weather_Planet67 weather_infrared3)
	(weather_have_image weather_Planet68 weather_image4)
	(weather_have_image weather_Planet69 weather_spectrograph1)
	(weather_have_image weather_Phenomenon70 weather_infrared0)
	(weather_have_image weather_Phenomenon71 weather_image4)
	(weather_have_image weather_Star72 weather_image4)
	(weather_have_image weather_Planet73 weather_spectrograph1)
	(weather_have_image weather_Planet74 weather_image4)
	(weather_have_image weather_Star75 weather_infrared3)
	(weather_have_image weather_Planet76 weather_image2)
	(weather_have_image weather_Star77 weather_infrared0)
	(weather_have_image weather_Planet78 weather_spectrograph1)
	(weather_have_image weather_Star79 weather_image4)
	(weather_have_image weather_Phenomenon80 weather_image4)
	(weather_have_image weather_Planet81 weather_image4)
	(weather_have_image weather_Star83 weather_image4)
	(weather_have_image weather_Planet84 weather_infrared0)
	(weather_have_image weather_Phenomenon85 weather_spectrograph1)
	(weather_have_image weather_Star86 weather_image2)
	(weather_have_image weather_Planet87 weather_image4)
	(weather_have_image weather_Planet88 weather_infrared0)
	(weather_have_image weather_Planet89 weather_infrared0)
	(weather_have_image weather_Phenomenon90 weather_infrared0)
	(weather_have_image weather_Phenomenon91 weather_infrared3)
	(weather_have_image weather_Star92 weather_infrared0)
	(weather_have_image weather_Planet93 weather_infrared0)
	(weather_have_image weather_Phenomenon94 weather_infrared3)
	(weather_have_image weather_Planet95 weather_infrared3)
	(weather_have_image weather_Planet96 weather_spectrograph1)
	(weather_have_image weather_Phenomenon97 weather_infrared3)
	(weather_have_image weather_Phenomenon98 weather_image4)
	(weather_have_image weather_Planet99 weather_image4)
	(weather_have_image weather_Phenomenon100 weather_infrared3)
	(weather_have_image weather_Phenomenon101 weather_spectrograph1)
	(weather_have_image weather_Planet102 weather_infrared0)
	(weather_have_image weather_Planet103 weather_image4)
	(weather_have_image weather_Planet104 weather_spectrograph1)
	(weather_have_image weather_Star105 weather_image2)
	(weather_have_image weather_Star106 weather_infrared0)
	(weather_have_image weather_Star107 weather_infrared3)
	(weather_have_image weather_Phenomenon108 weather_infrared3)
	(weather_have_image weather_Phenomenon109 weather_image2)
	(weather_have_image weather_Phenomenon110 weather_image2)
	(weather_have_image weather_Star111 weather_image4)
	(weather_have_image weather_Planet112 weather_infrared0)
	(weather_have_image weather_Phenomenon113 weather_spectrograph1)
	(weather_have_image weather_Planet114 weather_infrared3)
	(weather_have_image weather_Star115 weather_image2)
	(weather_have_image weather_Phenomenon116 weather_spectrograph1)
	(weather_have_image weather_Phenomenon117 weather_infrared3)
	(weather_have_image weather_Phenomenon119 weather_image4)
	(weather_have_image weather_Phenomenon120 weather_infrared0)
	(weather_have_image weather_Planet121 weather_infrared3)
	(weather_have_image weather_Star122 weather_image2)
))

)
