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
	weather_weather-balloon2
	weather_sensor-pod5
	weather_sensor-pod6
	weather_weather-balloon3
	weather_sensor-pod7
	weather_sensor-pod8
	weather_sensor-pod9
	weather_weather-balloon4
	weather_sensor-pod10
	weather_sensor-pod11
	weather_weather-balloon5
	weather_sensor-pod12
	weather_sensor-pod13
	weather_weather-balloon6
	weather_sensor-pod14
	weather_sensor-pod15
	weather_weather-balloon7
	weather_sensor-pod16
	weather_sensor-pod17
	weather_sensor-pod18
	weather_weather-balloon8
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
	weather_sensor-pod27
	weather_weather-balloon13
	weather_sensor-pod28
	weather_weather-balloon14
	weather_sensor-pod29
	weather_infrared1
	weather_spectrograph4
	weather_thermograph2
	weather_infrared0
	weather_image3
	weather_GroundStation3
	weather_Star4
	weather_Star2
	weather_Star0
	weather_Star1
	weather_Star5
	weather_Planet6
	weather_Phenomenon7
	weather_Star8
	weather_Phenomenon9
	weather_Star10
	weather_Star11
	weather_Star12
	weather_Planet13
	weather_Planet14
	weather_Phenomenon15
	weather_Planet16
	weather_Star17
	weather_Star18
	weather_Planet19
	weather_Planet20
	weather_Planet21
	weather_Planet22
	weather_Phenomenon23
	weather_Star24
	weather_Star25
	weather_Star26
	weather_Planet27
	weather_Planet28
	weather_Planet29
	weather_Phenomenon30
	weather_Phenomenon31
	weather_Star32
	weather_Phenomenon33
	weather_Phenomenon34
	weather_Planet35
	weather_Star36
	weather_Planet37
	weather_Phenomenon38
	weather_Star39
	weather_Star40
	weather_Phenomenon41
	weather_Phenomenon42
	weather_Planet43
	weather_Phenomenon44
	weather_Star45
	weather_Phenomenon46
	weather_Phenomenon47
	weather_Phenomenon48
	weather_Phenomenon49
	weather_Planet50
	weather_Star51
	weather_Star52
	weather_Star53
	weather_Star54
	weather_Phenomenon55
	weather_Star56
	weather_Star57
	weather_Planet58
	weather_Planet59
	weather_Star60
	weather_Star61
	weather_Phenomenon62
	weather_Phenomenon63
	weather_Planet64
	weather_Star65
	weather_Planet66
	weather_Phenomenon67
	weather_Planet68
	weather_Phenomenon69
	weather_Star70
	weather_Phenomenon71
	weather_Star72
	weather_Phenomenon73
	weather_Planet74
	weather_Planet75
	weather_Phenomenon76
	weather_Star77
	weather_Phenomenon78
	weather_Phenomenon79
	weather_Phenomenon80
	weather_Planet81
	weather_Star82
	weather_Planet83
	weather_Star84
	weather_Planet85
	weather_Phenomenon86
	weather_Phenomenon87
	weather_Planet88
	weather_Star89
	weather_Planet90
	weather_Star91
	weather_Phenomenon92
	weather_Star93
	weather_Planet94
	weather_Star95
	weather_Star96
	weather_Phenomenon97
	weather_Planet98
	weather_Star99
	weather_Phenomenon100
	weather_Star101
	weather_Planet102
	weather_Planet103
	weather_Star104
	weather_Phenomenon105
	weather_Star106
	weather_Planet107
	weather_Planet108
	weather_Planet109
	weather_Planet110
	weather_Star111
	weather_Planet112
	weather_Phenomenon113
	weather_Phenomenon114
	weather_Planet115
	weather_Star116
	weather_Star117
	weather_Planet118
	weather_Phenomenon119
	weather_Phenomenon120
	weather_Phenomenon121
	weather_Phenomenon122
	weather_Star123
	weather_Star124
	weather_Planet125
	weather_Planet126
	weather_Planet127
	weather_Star128
	weather_Phenomenon129
	weather_Phenomenon130
	weather_Star131
	weather_Phenomenon132
	weather_Phenomenon133
	weather_Star134
	weather_Star135
	weather_Star136
	weather_Phenomenon137
	weather_Planet138
	weather_Planet139
	weather_Phenomenon140
	weather_Phenomenon141
	weather_Star142
	weather_Phenomenon143
	weather_Star144
	weather_Phenomenon145
	weather_Phenomenon146
	weather_Planet147
	weather_Phenomenon148
	weather_Phenomenon149
	weather_Star150
	weather_Planet151
	weather_Phenomenon152
	weather_Phenomenon153
	weather_Planet154
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_infrared0)
	(weather_supports weather_sensor-pod0 weather_infrared1)
	(weather_supports weather_sensor-pod0 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_Star4)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_thermograph2)
	(weather_supports weather_sensor-pod1 weather_infrared0)
	(weather_supports weather_sensor-pod1 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_Star2)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_infrared1)
	(weather_supports weather_sensor-pod2 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_Star1)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Planet103)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_infrared0)
	(weather_supports weather_sensor-pod3 weather_thermograph2)
	(weather_supports weather_sensor-pod3 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_GroundStation3)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_spectrograph4)
	(weather_supports weather_sensor-pod4 weather_image3)
	(weather_supports weather_sensor-pod4 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_Star2)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Phenomenon105)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_spectrograph4)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_Star2)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_infrared1)
	(weather_supports weather_sensor-pod6 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_GroundStation3)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Planet94)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_image3)
	(weather_supports weather_sensor-pod7 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_Star2)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_spectrograph4)
	(weather_supports weather_sensor-pod8 weather_thermograph2)
	(weather_supports weather_sensor-pod8 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_Star1)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_infrared1)
	(weather_supports weather_sensor-pod9 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_Star0)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Phenomenon30)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod10)
	(weather_supports weather_sensor-pod10 weather_image3)
	(weather_supports weather_sensor-pod10 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod10 weather_Star4)
	(weather_sensor-pod weather_sensor-pod11)
	(weather_supports weather_sensor-pod11 weather_infrared1)
	(weather_supports weather_sensor-pod11 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod11 weather_GroundStation3)
	(weather_on_board weather_sensor-pod10 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod11 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Phenomenon33)
	(weather_weather-balloon weather_weather-balloon5)
	(weather_sensor-pod weather_sensor-pod12)
	(weather_supports weather_sensor-pod12 weather_infrared0)
	(weather_supports weather_sensor-pod12 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod12 weather_Star2)
	(weather_sensor-pod weather_sensor-pod13)
	(weather_supports weather_sensor-pod13 weather_infrared1)
	(weather_supports weather_sensor-pod13 weather_image3)
	(weather_supports weather_sensor-pod13 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod13 weather_Star2)
	(weather_on_board weather_sensor-pod12 weather_weather-balloon5)
	(weather_on_board weather_sensor-pod13 weather_weather-balloon5)
	(weather_battery_avail weather_weather-balloon5)
	(weather_facing weather_weather-balloon5 weather_Planet125)
	(weather_weather-balloon weather_weather-balloon6)
	(weather_sensor-pod weather_sensor-pod14)
	(weather_supports weather_sensor-pod14 weather_infrared1)
	(weather_supports weather_sensor-pod14 weather_thermograph2)
	(weather_supports weather_sensor-pod14 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod14 weather_Star0)
	(weather_sensor-pod weather_sensor-pod15)
	(weather_supports weather_sensor-pod15 weather_infrared0)
	(weather_supports weather_sensor-pod15 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod15 weather_Star1)
	(weather_on_board weather_sensor-pod14 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod15 weather_weather-balloon6)
	(weather_battery_avail weather_weather-balloon6)
	(weather_facing weather_weather-balloon6 weather_Phenomenon105)
	(weather_weather-balloon weather_weather-balloon7)
	(weather_sensor-pod weather_sensor-pod16)
	(weather_supports weather_sensor-pod16 weather_image3)
	(weather_supports weather_sensor-pod16 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod16 weather_Star2)
	(weather_sensor-pod weather_sensor-pod17)
	(weather_supports weather_sensor-pod17 weather_spectrograph4)
	(weather_supports weather_sensor-pod17 weather_infrared0)
	(weather_supports weather_sensor-pod17 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod17 weather_Star4)
	(weather_sensor-pod weather_sensor-pod18)
	(weather_supports weather_sensor-pod18 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod18 weather_Star0)
	(weather_on_board weather_sensor-pod16 weather_weather-balloon7)
	(weather_on_board weather_sensor-pod17 weather_weather-balloon7)
	(weather_on_board weather_sensor-pod18 weather_weather-balloon7)
	(weather_battery_avail weather_weather-balloon7)
	(weather_facing weather_weather-balloon7 weather_Phenomenon122)
	(weather_weather-balloon weather_weather-balloon8)
	(weather_sensor-pod weather_sensor-pod19)
	(weather_supports weather_sensor-pod19 weather_thermograph2)
	(weather_supports weather_sensor-pod19 weather_infrared0)
	(weather_supports weather_sensor-pod19 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod19 weather_Star1)
	(weather_on_board weather_sensor-pod19 weather_weather-balloon8)
	(weather_battery_avail weather_weather-balloon8)
	(weather_facing weather_weather-balloon8 weather_Phenomenon121)
	(weather_weather-balloon weather_weather-balloon9)
	(weather_sensor-pod weather_sensor-pod20)
	(weather_supports weather_sensor-pod20 weather_image3)
	(weather_supports weather_sensor-pod20 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod20 weather_Star1)
	(weather_sensor-pod weather_sensor-pod21)
	(weather_supports weather_sensor-pod21 weather_infrared1)
	(weather_supports weather_sensor-pod21 weather_image3)
	(weather_supports weather_sensor-pod21 weather_spectrograph4)
	(weather_calibration_storm-cell weather_sensor-pod21 weather_Star4)
	(weather_sensor-pod weather_sensor-pod22)
	(weather_supports weather_sensor-pod22 weather_spectrograph4)
	(weather_supports weather_sensor-pod22 weather_thermograph2)
	(weather_supports weather_sensor-pod22 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod22 weather_Star0)
	(weather_on_board weather_sensor-pod20 weather_weather-balloon9)
	(weather_on_board weather_sensor-pod21 weather_weather-balloon9)
	(weather_on_board weather_sensor-pod22 weather_weather-balloon9)
	(weather_battery_avail weather_weather-balloon9)
	(weather_facing weather_weather-balloon9 weather_Phenomenon129)
	(weather_weather-balloon weather_weather-balloon10)
	(weather_sensor-pod weather_sensor-pod23)
	(weather_supports weather_sensor-pod23 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod23 weather_Star2)
	(weather_sensor-pod weather_sensor-pod24)
	(weather_supports weather_sensor-pod24 weather_spectrograph4)
	(weather_supports weather_sensor-pod24 weather_image3)
	(weather_supports weather_sensor-pod24 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod24 weather_Star1)
	(weather_on_board weather_sensor-pod23 weather_weather-balloon10)
	(weather_on_board weather_sensor-pod24 weather_weather-balloon10)
	(weather_battery_avail weather_weather-balloon10)
	(weather_facing weather_weather-balloon10 weather_Planet28)
	(weather_weather-balloon weather_weather-balloon11)
	(weather_sensor-pod weather_sensor-pod25)
	(weather_supports weather_sensor-pod25 weather_infrared1)
	(weather_supports weather_sensor-pod25 weather_infrared0)
	(weather_supports weather_sensor-pod25 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod25 weather_Star2)
	(weather_on_board weather_sensor-pod25 weather_weather-balloon11)
	(weather_battery_avail weather_weather-balloon11)
	(weather_facing weather_weather-balloon11 weather_Planet81)
	(weather_weather-balloon weather_weather-balloon12)
	(weather_sensor-pod weather_sensor-pod26)
	(weather_supports weather_sensor-pod26 weather_infrared0)
	(weather_supports weather_sensor-pod26 weather_spectrograph4)
	(weather_supports weather_sensor-pod26 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod26 weather_Star1)
	(weather_sensor-pod weather_sensor-pod27)
	(weather_supports weather_sensor-pod27 weather_thermograph2)
	(weather_supports weather_sensor-pod27 weather_spectrograph4)
	(weather_calibration_storm-cell weather_sensor-pod27 weather_Star0)
	(weather_on_board weather_sensor-pod26 weather_weather-balloon12)
	(weather_on_board weather_sensor-pod27 weather_weather-balloon12)
	(weather_battery_avail weather_weather-balloon12)
	(weather_facing weather_weather-balloon12 weather_Planet14)
	(weather_weather-balloon weather_weather-balloon13)
	(weather_sensor-pod weather_sensor-pod28)
	(weather_supports weather_sensor-pod28 weather_infrared0)
	(weather_supports weather_sensor-pod28 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod28 weather_Star1)
	(weather_on_board weather_sensor-pod28 weather_weather-balloon13)
	(weather_battery_avail weather_weather-balloon13)
	(weather_facing weather_weather-balloon13 weather_Phenomenon9)
	(weather_weather-balloon weather_weather-balloon14)
	(weather_sensor-pod weather_sensor-pod29)
	(weather_supports weather_sensor-pod29 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod29 weather_Star1)
	(weather_on_board weather_sensor-pod29 weather_weather-balloon14)
	(weather_battery_avail weather_weather-balloon14)
	(weather_facing weather_weather-balloon14 weather_Star2)
	(weather_spectrum weather_infrared1)
	(weather_spectrum weather_spectrograph4)
	(weather_spectrum weather_thermograph2)
	(weather_spectrum weather_infrared0)
	(weather_spectrum weather_image3)
	(weather_wind-sector weather_GroundStation3)
	(weather_wind-sector weather_Star4)
	(weather_wind-sector weather_Star2)
	(weather_wind-sector weather_Star0)
	(weather_wind-sector weather_Star1)
	(weather_wind-sector weather_Star5)
	(weather_wind-sector weather_Planet6)
	(weather_wind-sector weather_Phenomenon7)
	(weather_wind-sector weather_Star8)
	(weather_wind-sector weather_Phenomenon9)
	(weather_wind-sector weather_Star10)
	(weather_wind-sector weather_Star11)
	(weather_wind-sector weather_Star12)
	(weather_wind-sector weather_Planet13)
	(weather_wind-sector weather_Planet14)
	(weather_wind-sector weather_Phenomenon15)
	(weather_wind-sector weather_Planet16)
	(weather_wind-sector weather_Star17)
	(weather_wind-sector weather_Star18)
	(weather_wind-sector weather_Planet19)
	(weather_wind-sector weather_Planet20)
	(weather_wind-sector weather_Planet21)
	(weather_wind-sector weather_Planet22)
	(weather_wind-sector weather_Phenomenon23)
	(weather_wind-sector weather_Star24)
	(weather_wind-sector weather_Star25)
	(weather_wind-sector weather_Star26)
	(weather_wind-sector weather_Planet27)
	(weather_wind-sector weather_Planet28)
	(weather_wind-sector weather_Planet29)
	(weather_wind-sector weather_Phenomenon30)
	(weather_wind-sector weather_Phenomenon31)
	(weather_wind-sector weather_Star32)
	(weather_wind-sector weather_Phenomenon33)
	(weather_wind-sector weather_Phenomenon34)
	(weather_wind-sector weather_Planet35)
	(weather_wind-sector weather_Star36)
	(weather_wind-sector weather_Planet37)
	(weather_wind-sector weather_Phenomenon38)
	(weather_wind-sector weather_Star39)
	(weather_wind-sector weather_Star40)
	(weather_wind-sector weather_Phenomenon41)
	(weather_wind-sector weather_Phenomenon42)
	(weather_wind-sector weather_Planet43)
	(weather_wind-sector weather_Phenomenon44)
	(weather_wind-sector weather_Star45)
	(weather_wind-sector weather_Phenomenon46)
	(weather_wind-sector weather_Phenomenon47)
	(weather_wind-sector weather_Phenomenon48)
	(weather_wind-sector weather_Phenomenon49)
	(weather_wind-sector weather_Planet50)
	(weather_wind-sector weather_Star51)
	(weather_wind-sector weather_Star52)
	(weather_wind-sector weather_Star53)
	(weather_wind-sector weather_Star54)
	(weather_wind-sector weather_Phenomenon55)
	(weather_wind-sector weather_Star56)
	(weather_wind-sector weather_Star57)
	(weather_wind-sector weather_Planet58)
	(weather_wind-sector weather_Planet59)
	(weather_wind-sector weather_Star60)
	(weather_wind-sector weather_Star61)
	(weather_wind-sector weather_Phenomenon62)
	(weather_wind-sector weather_Phenomenon63)
	(weather_wind-sector weather_Planet64)
	(weather_wind-sector weather_Star65)
	(weather_wind-sector weather_Planet66)
	(weather_wind-sector weather_Phenomenon67)
	(weather_wind-sector weather_Planet68)
	(weather_wind-sector weather_Phenomenon69)
	(weather_wind-sector weather_Star70)
	(weather_wind-sector weather_Phenomenon71)
	(weather_wind-sector weather_Star72)
	(weather_wind-sector weather_Phenomenon73)
	(weather_wind-sector weather_Planet74)
	(weather_wind-sector weather_Planet75)
	(weather_wind-sector weather_Phenomenon76)
	(weather_wind-sector weather_Star77)
	(weather_wind-sector weather_Phenomenon78)
	(weather_wind-sector weather_Phenomenon79)
	(weather_wind-sector weather_Phenomenon80)
	(weather_wind-sector weather_Planet81)
	(weather_wind-sector weather_Star82)
	(weather_wind-sector weather_Planet83)
	(weather_wind-sector weather_Star84)
	(weather_wind-sector weather_Planet85)
	(weather_wind-sector weather_Phenomenon86)
	(weather_wind-sector weather_Phenomenon87)
	(weather_wind-sector weather_Planet88)
	(weather_wind-sector weather_Star89)
	(weather_wind-sector weather_Planet90)
	(weather_wind-sector weather_Star91)
	(weather_wind-sector weather_Phenomenon92)
	(weather_wind-sector weather_Star93)
	(weather_wind-sector weather_Planet94)
	(weather_wind-sector weather_Star95)
	(weather_wind-sector weather_Star96)
	(weather_wind-sector weather_Phenomenon97)
	(weather_wind-sector weather_Planet98)
	(weather_wind-sector weather_Star99)
	(weather_wind-sector weather_Phenomenon100)
	(weather_wind-sector weather_Star101)
	(weather_wind-sector weather_Planet102)
	(weather_wind-sector weather_Planet103)
	(weather_wind-sector weather_Star104)
	(weather_wind-sector weather_Phenomenon105)
	(weather_wind-sector weather_Star106)
	(weather_wind-sector weather_Planet107)
	(weather_wind-sector weather_Planet108)
	(weather_wind-sector weather_Planet109)
	(weather_wind-sector weather_Planet110)
	(weather_wind-sector weather_Star111)
	(weather_wind-sector weather_Planet112)
	(weather_wind-sector weather_Phenomenon113)
	(weather_wind-sector weather_Phenomenon114)
	(weather_wind-sector weather_Planet115)
	(weather_wind-sector weather_Star116)
	(weather_wind-sector weather_Star117)
	(weather_wind-sector weather_Planet118)
	(weather_wind-sector weather_Phenomenon119)
	(weather_wind-sector weather_Phenomenon120)
	(weather_wind-sector weather_Phenomenon121)
	(weather_wind-sector weather_Phenomenon122)
	(weather_wind-sector weather_Star123)
	(weather_wind-sector weather_Star124)
	(weather_wind-sector weather_Planet125)
	(weather_wind-sector weather_Planet126)
	(weather_wind-sector weather_Planet127)
	(weather_wind-sector weather_Star128)
	(weather_wind-sector weather_Phenomenon129)
	(weather_wind-sector weather_Phenomenon130)
	(weather_wind-sector weather_Star131)
	(weather_wind-sector weather_Phenomenon132)
	(weather_wind-sector weather_Phenomenon133)
	(weather_wind-sector weather_Star134)
	(weather_wind-sector weather_Star135)
	(weather_wind-sector weather_Star136)
	(weather_wind-sector weather_Phenomenon137)
	(weather_wind-sector weather_Planet138)
	(weather_wind-sector weather_Planet139)
	(weather_wind-sector weather_Phenomenon140)
	(weather_wind-sector weather_Phenomenon141)
	(weather_wind-sector weather_Star142)
	(weather_wind-sector weather_Phenomenon143)
	(weather_wind-sector weather_Star144)
	(weather_wind-sector weather_Phenomenon145)
	(weather_wind-sector weather_Phenomenon146)
	(weather_wind-sector weather_Planet147)
	(weather_wind-sector weather_Phenomenon148)
	(weather_wind-sector weather_Phenomenon149)
	(weather_wind-sector weather_Star150)
	(weather_wind-sector weather_Planet151)
	(weather_wind-sector weather_Phenomenon152)
	(weather_wind-sector weather_Phenomenon153)
	(weather_wind-sector weather_Planet154)
)
(:goal (and
	(weather_facing weather_weather-balloon4 weather_Phenomenon31)
	(weather_facing weather_weather-balloon5 weather_Phenomenon148)
	(weather_facing weather_weather-balloon9 weather_Star0)
	(weather_have_image weather_Star5 weather_image3)
	(weather_have_image weather_Planet6 weather_infrared1)
	(weather_have_image weather_Phenomenon7 weather_infrared1)
	(weather_have_image weather_Star8 weather_image3)
	(weather_have_image weather_Star10 weather_thermograph2)
	(weather_have_image weather_Star11 weather_infrared1)
	(weather_have_image weather_Planet13 weather_spectrograph4)
	(weather_have_image weather_Planet14 weather_thermograph2)
	(weather_have_image weather_Phenomenon15 weather_infrared0)
	(weather_have_image weather_Planet16 weather_image3)
	(weather_have_image weather_Star17 weather_infrared0)
	(weather_have_image weather_Planet20 weather_infrared1)
	(weather_have_image weather_Planet21 weather_image3)
	(weather_have_image weather_Planet22 weather_thermograph2)
	(weather_have_image weather_Phenomenon23 weather_infrared0)
	(weather_have_image weather_Star24 weather_thermograph2)
	(weather_have_image weather_Star25 weather_thermograph2)
	(weather_have_image weather_Star26 weather_infrared1)
	(weather_have_image weather_Planet27 weather_spectrograph4)
	(weather_have_image weather_Planet28 weather_infrared1)
	(weather_have_image weather_Phenomenon30 weather_image3)
	(weather_have_image weather_Phenomenon31 weather_infrared1)
	(weather_have_image weather_Star32 weather_thermograph2)
	(weather_have_image weather_Phenomenon33 weather_spectrograph4)
	(weather_have_image weather_Phenomenon34 weather_image3)
	(weather_have_image weather_Planet35 weather_spectrograph4)
	(weather_have_image weather_Star36 weather_spectrograph4)
	(weather_have_image weather_Phenomenon38 weather_infrared1)
	(weather_have_image weather_Star39 weather_image3)
	(weather_have_image weather_Star40 weather_infrared1)
	(weather_have_image weather_Phenomenon41 weather_spectrograph4)
	(weather_have_image weather_Phenomenon42 weather_thermograph2)
	(weather_have_image weather_Phenomenon44 weather_image3)
	(weather_have_image weather_Star45 weather_image3)
	(weather_have_image weather_Phenomenon46 weather_infrared0)
	(weather_have_image weather_Phenomenon47 weather_infrared0)
	(weather_have_image weather_Phenomenon48 weather_infrared0)
	(weather_have_image weather_Phenomenon49 weather_infrared1)
	(weather_have_image weather_Planet50 weather_infrared1)
	(weather_have_image weather_Star51 weather_spectrograph4)
	(weather_have_image weather_Star54 weather_infrared1)
	(weather_have_image weather_Phenomenon55 weather_infrared1)
	(weather_have_image weather_Star56 weather_image3)
	(weather_have_image weather_Planet58 weather_spectrograph4)
	(weather_have_image weather_Planet59 weather_infrared1)
	(weather_have_image weather_Star60 weather_image3)
	(weather_have_image weather_Phenomenon62 weather_spectrograph4)
	(weather_have_image weather_Phenomenon63 weather_spectrograph4)
	(weather_have_image weather_Planet64 weather_infrared0)
	(weather_have_image weather_Planet66 weather_image3)
	(weather_have_image weather_Phenomenon67 weather_image3)
	(weather_have_image weather_Phenomenon69 weather_infrared0)
	(weather_have_image weather_Phenomenon71 weather_image3)
	(weather_have_image weather_Star72 weather_infrared1)
	(weather_have_image weather_Phenomenon73 weather_thermograph2)
	(weather_have_image weather_Planet74 weather_infrared0)
	(weather_have_image weather_Planet75 weather_infrared0)
	(weather_have_image weather_Phenomenon76 weather_image3)
	(weather_have_image weather_Star77 weather_infrared1)
	(weather_have_image weather_Phenomenon78 weather_spectrograph4)
	(weather_have_image weather_Phenomenon79 weather_image3)
	(weather_have_image weather_Phenomenon80 weather_image3)
	(weather_have_image weather_Planet81 weather_spectrograph4)
	(weather_have_image weather_Star82 weather_infrared1)
	(weather_have_image weather_Planet83 weather_infrared0)
	(weather_have_image weather_Star84 weather_spectrograph4)
	(weather_have_image weather_Planet85 weather_infrared0)
	(weather_have_image weather_Phenomenon87 weather_thermograph2)
	(weather_have_image weather_Planet88 weather_thermograph2)
	(weather_have_image weather_Star89 weather_infrared1)
	(weather_have_image weather_Planet90 weather_spectrograph4)
	(weather_have_image weather_Star91 weather_spectrograph4)
	(weather_have_image weather_Phenomenon92 weather_thermograph2)
	(weather_have_image weather_Star93 weather_infrared1)
	(weather_have_image weather_Planet94 weather_thermograph2)
	(weather_have_image weather_Star95 weather_infrared1)
	(weather_have_image weather_Star96 weather_infrared1)
	(weather_have_image weather_Phenomenon97 weather_spectrograph4)
	(weather_have_image weather_Planet98 weather_thermograph2)
	(weather_have_image weather_Star99 weather_thermograph2)
	(weather_have_image weather_Phenomenon100 weather_spectrograph4)
	(weather_have_image weather_Star101 weather_image3)
	(weather_have_image weather_Planet102 weather_infrared0)
	(weather_have_image weather_Planet103 weather_image3)
	(weather_have_image weather_Star104 weather_thermograph2)
	(weather_have_image weather_Phenomenon105 weather_infrared0)
	(weather_have_image weather_Star106 weather_spectrograph4)
	(weather_have_image weather_Planet107 weather_image3)
	(weather_have_image weather_Planet108 weather_infrared1)
	(weather_have_image weather_Planet109 weather_image3)
	(weather_have_image weather_Planet110 weather_image3)
	(weather_have_image weather_Star111 weather_infrared0)
	(weather_have_image weather_Planet112 weather_spectrograph4)
	(weather_have_image weather_Phenomenon113 weather_image3)
	(weather_have_image weather_Phenomenon114 weather_infrared0)
	(weather_have_image weather_Planet115 weather_infrared1)
	(weather_have_image weather_Star116 weather_spectrograph4)
	(weather_have_image weather_Star117 weather_infrared0)
	(weather_have_image weather_Phenomenon119 weather_thermograph2)
	(weather_have_image weather_Phenomenon120 weather_thermograph2)
	(weather_have_image weather_Phenomenon121 weather_spectrograph4)
	(weather_have_image weather_Phenomenon122 weather_thermograph2)
	(weather_have_image weather_Star123 weather_spectrograph4)
	(weather_have_image weather_Star124 weather_image3)
	(weather_have_image weather_Planet125 weather_spectrograph4)
	(weather_have_image weather_Planet126 weather_spectrograph4)
	(weather_have_image weather_Planet127 weather_spectrograph4)
	(weather_have_image weather_Star128 weather_thermograph2)
	(weather_have_image weather_Phenomenon129 weather_infrared0)
	(weather_have_image weather_Star131 weather_infrared0)
	(weather_have_image weather_Phenomenon132 weather_infrared1)
	(weather_have_image weather_Phenomenon133 weather_image3)
	(weather_have_image weather_Star134 weather_image3)
	(weather_have_image weather_Star136 weather_thermograph2)
	(weather_have_image weather_Phenomenon137 weather_infrared1)
	(weather_have_image weather_Planet138 weather_spectrograph4)
	(weather_have_image weather_Planet139 weather_image3)
	(weather_have_image weather_Phenomenon140 weather_infrared0)
	(weather_have_image weather_Star142 weather_spectrograph4)
	(weather_have_image weather_Phenomenon143 weather_infrared1)
	(weather_have_image weather_Star144 weather_thermograph2)
	(weather_have_image weather_Phenomenon145 weather_infrared0)
	(weather_have_image weather_Planet147 weather_spectrograph4)
	(weather_have_image weather_Phenomenon148 weather_spectrograph4)
	(weather_have_image weather_Phenomenon149 weather_infrared1)
	(weather_have_image weather_Star150 weather_infrared0)
	(weather_have_image weather_Planet151 weather_infrared0)
	(weather_have_image weather_Phenomenon152 weather_infrared0)
	(weather_have_image weather_Phenomenon153 weather_infrared1)
	(weather_have_image weather_Planet154 weather_infrared1)
))

)
