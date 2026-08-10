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
	weather_weather-balloon3
	weather_sensor-pod4
	weather_sensor-pod5
	weather_sensor-pod6
	weather_weather-balloon4
	weather_sensor-pod7
	weather_sensor-pod8
	weather_sensor-pod9
	weather_weather-balloon5
	weather_sensor-pod10
	weather_weather-balloon6
	weather_sensor-pod11
	weather_sensor-pod12
	weather_sensor-pod13
	weather_weather-balloon7
	weather_sensor-pod14
	weather_sensor-pod15
	weather_infrared0
	weather_thermograph3
	weather_spectrograph2
	weather_image1
	weather_thermograph4
	weather_Star1
	weather_GroundStation0
	weather_Star3
	weather_Star4
	weather_GroundStation2
	weather_Phenomenon5
	weather_Planet6
	weather_Planet7
	weather_Star8
	weather_Phenomenon9
	weather_Phenomenon10
	weather_Planet11
	weather_Star12
	weather_Star13
	weather_Planet14
	weather_Star15
	weather_Phenomenon16
	weather_Planet17
	weather_Star18
	weather_Star19
	weather_Planet20
	weather_Planet21
	weather_Planet22
	weather_Planet23
	weather_Planet24
	weather_Phenomenon25
	weather_Planet26
	weather_Phenomenon27
	weather_Phenomenon28
	weather_Planet29
	weather_Planet30
	weather_Phenomenon31
	weather_Planet32
	weather_Planet33
	weather_Star34
	weather_Phenomenon35
	weather_Phenomenon36
	weather_Planet37
	weather_Phenomenon38
	weather_Star39
	weather_Planet40
	weather_Star41
	weather_Phenomenon42
	weather_Phenomenon43
	weather_Planet44
	weather_Star45
	weather_Planet46
	weather_Planet47
	weather_Star48
	weather_Planet49
	weather_Star50
	weather_Star51
	weather_Star52
	weather_Planet53
	weather_Planet54
	weather_Phenomenon55
	weather_Planet56
	weather_Phenomenon57
	weather_Phenomenon58
	weather_Planet59
	weather_Star60
	weather_Planet61
	weather_Star62
	weather_Star63
	weather_Star64
	weather_Phenomenon65
	weather_Star66
	weather_Phenomenon67
	weather_Phenomenon68
	weather_Star69
	weather_Planet70
	weather_Phenomenon71
	weather_Phenomenon72
	weather_Star73
	weather_Phenomenon74
	weather_Planet75
	weather_Star76
	weather_Planet77
	weather_Planet78
	weather_Planet79
	weather_Planet80
	weather_Planet81
	weather_Star82
	weather_Planet83
	weather_Phenomenon84
	weather_Planet85
	weather_Phenomenon86
	weather_Phenomenon87
	weather_Planet88
	weather_Planet89
	weather_Star90
	weather_Phenomenon91
	weather_Planet92
	weather_Planet93
	weather_Planet94
	weather_Star95
	weather_Phenomenon96
	weather_Planet97
	weather_Planet98
	weather_Planet99
	weather_Phenomenon100
	weather_Planet101
	weather_Star102
	weather_Star103
	weather_Phenomenon104
	weather_Planet105
	weather_Star106
	weather_Star107
	weather_Star108
	weather_Star109
	weather_Phenomenon110
	weather_Star111
	weather_Star112
	weather_Star113
	weather_Star114
	weather_Phenomenon115
	weather_Planet116
	weather_Phenomenon117
	weather_Planet118
	weather_Planet119
	weather_Star120
	weather_Phenomenon121
	weather_Planet122
	weather_Phenomenon123
	weather_Phenomenon124
	weather_Planet125
	weather_Star126
	weather_Planet127
	weather_Phenomenon128
	weather_Star129
	weather_Star130
	weather_Phenomenon131
	weather_Star132
	weather_Star133
	weather_Planet134
	weather_Planet135
	weather_Star136
	weather_Phenomenon137
	weather_Planet138
	weather_Planet139
	weather_Phenomenon140
	weather_Planet141
	weather_Phenomenon142
	weather_Planet143
	weather_Star144
	weather_Phenomenon145
	weather_Phenomenon146
	weather_Phenomenon147
	weather_Planet148
	weather_Phenomenon149
	weather_Planet150
	weather_Star151
	weather_Star152
	weather_Phenomenon153
	weather_Planet154
	weather_Star155
	weather_Star156
	weather_Phenomenon157
	weather_Phenomenon158
	weather_Planet159
	weather_Planet160
	weather_Planet161
	weather_Star162
	weather_Planet163
	weather_Planet164
	weather_Star165
	weather_Phenomenon166
	weather_Star167
	weather_Star168
	weather_Star169
	weather_Planet170
	weather_Planet171
	weather_Star172
	weather_Planet173
	weather_Planet174
	weather_Phenomenon175
	weather_Phenomenon176
	weather_Star177
	weather_Planet178
	weather_Planet179
	weather_Phenomenon180
	weather_Star181
	weather_Star182
	weather_Phenomenon183
	weather_Star184
	weather_Star185
	weather_Phenomenon186
	weather_Planet187
	weather_Star188
	weather_Star189
	weather_Phenomenon190
	weather_Planet191
	weather_Star192
	weather_Phenomenon193
	weather_Planet194
	weather_Phenomenon195
	weather_Star196
	weather_Planet197
	weather_Planet198
	weather_Planet199
	weather_Phenomenon200
	weather_Phenomenon201
	weather_Star202
	weather_Phenomenon203
	weather_Star204
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_thermograph4)
	(weather_supports weather_sensor-pod0 weather_spectrograph2)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_Star4)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_thermograph3)
	(weather_supports weather_sensor-pod1 weather_thermograph4)
	(weather_supports weather_sensor-pod1 weather_spectrograph2)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_Star1)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Phenomenon183)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_infrared0)
	(weather_supports weather_sensor-pod2 weather_thermograph4)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_Star1)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Phenomenon96)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_thermograph3)
	(weather_supports weather_sensor-pod3 weather_infrared0)
	(weather_supports weather_sensor-pod3 weather_spectrograph2)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_Star1)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Phenomenon100)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_thermograph4)
	(weather_supports weather_sensor-pod4 weather_spectrograph2)
	(weather_supports weather_sensor-pod4 weather_thermograph3)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_Star4)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_spectrograph2)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_Star3)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_spectrograph2)
	(weather_supports weather_sensor-pod6 weather_image1)
	(weather_supports weather_sensor-pod6 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_Star3)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Planet179)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_thermograph3)
	(weather_supports weather_sensor-pod7 weather_infrared0)
	(weather_supports weather_sensor-pod7 weather_spectrograph2)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_GroundStation2)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_thermograph4)
	(weather_supports weather_sensor-pod8 weather_thermograph3)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_Star4)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_infrared0)
	(weather_supports weather_sensor-pod9 weather_thermograph3)
	(weather_supports weather_sensor-pod9 weather_thermograph4)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_Star3)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Planet46)
	(weather_weather-balloon weather_weather-balloon5)
	(weather_sensor-pod weather_sensor-pod10)
	(weather_supports weather_sensor-pod10 weather_thermograph4)
	(weather_calibration_storm-cell weather_sensor-pod10 weather_GroundStation0)
	(weather_on_board weather_sensor-pod10 weather_weather-balloon5)
	(weather_battery_avail weather_weather-balloon5)
	(weather_facing weather_weather-balloon5 weather_Star106)
	(weather_weather-balloon weather_weather-balloon6)
	(weather_sensor-pod weather_sensor-pod11)
	(weather_supports weather_sensor-pod11 weather_spectrograph2)
	(weather_supports weather_sensor-pod11 weather_thermograph4)
	(weather_supports weather_sensor-pod11 weather_thermograph3)
	(weather_calibration_storm-cell weather_sensor-pod11 weather_Star3)
	(weather_sensor-pod weather_sensor-pod12)
	(weather_supports weather_sensor-pod12 weather_thermograph4)
	(weather_supports weather_sensor-pod12 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod12 weather_GroundStation0)
	(weather_sensor-pod weather_sensor-pod13)
	(weather_supports weather_sensor-pod13 weather_spectrograph2)
	(weather_supports weather_sensor-pod13 weather_thermograph4)
	(weather_calibration_storm-cell weather_sensor-pod13 weather_Star3)
	(weather_on_board weather_sensor-pod11 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod12 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod13 weather_weather-balloon6)
	(weather_battery_avail weather_weather-balloon6)
	(weather_facing weather_weather-balloon6 weather_Star95)
	(weather_weather-balloon weather_weather-balloon7)
	(weather_sensor-pod weather_sensor-pod14)
	(weather_supports weather_sensor-pod14 weather_spectrograph2)
	(weather_supports weather_sensor-pod14 weather_thermograph3)
	(weather_calibration_storm-cell weather_sensor-pod14 weather_Star4)
	(weather_sensor-pod weather_sensor-pod15)
	(weather_supports weather_sensor-pod15 weather_thermograph4)
	(weather_supports weather_sensor-pod15 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod15 weather_GroundStation2)
	(weather_on_board weather_sensor-pod14 weather_weather-balloon7)
	(weather_on_board weather_sensor-pod15 weather_weather-balloon7)
	(weather_battery_avail weather_weather-balloon7)
	(weather_facing weather_weather-balloon7 weather_Star13)
	(weather_spectrum weather_infrared0)
	(weather_spectrum weather_thermograph3)
	(weather_spectrum weather_spectrograph2)
	(weather_spectrum weather_image1)
	(weather_spectrum weather_thermograph4)
	(weather_wind-sector weather_Star1)
	(weather_wind-sector weather_GroundStation0)
	(weather_wind-sector weather_Star3)
	(weather_wind-sector weather_Star4)
	(weather_wind-sector weather_GroundStation2)
	(weather_wind-sector weather_Phenomenon5)
	(weather_wind-sector weather_Planet6)
	(weather_wind-sector weather_Planet7)
	(weather_wind-sector weather_Star8)
	(weather_wind-sector weather_Phenomenon9)
	(weather_wind-sector weather_Phenomenon10)
	(weather_wind-sector weather_Planet11)
	(weather_wind-sector weather_Star12)
	(weather_wind-sector weather_Star13)
	(weather_wind-sector weather_Planet14)
	(weather_wind-sector weather_Star15)
	(weather_wind-sector weather_Phenomenon16)
	(weather_wind-sector weather_Planet17)
	(weather_wind-sector weather_Star18)
	(weather_wind-sector weather_Star19)
	(weather_wind-sector weather_Planet20)
	(weather_wind-sector weather_Planet21)
	(weather_wind-sector weather_Planet22)
	(weather_wind-sector weather_Planet23)
	(weather_wind-sector weather_Planet24)
	(weather_wind-sector weather_Phenomenon25)
	(weather_wind-sector weather_Planet26)
	(weather_wind-sector weather_Phenomenon27)
	(weather_wind-sector weather_Phenomenon28)
	(weather_wind-sector weather_Planet29)
	(weather_wind-sector weather_Planet30)
	(weather_wind-sector weather_Phenomenon31)
	(weather_wind-sector weather_Planet32)
	(weather_wind-sector weather_Planet33)
	(weather_wind-sector weather_Star34)
	(weather_wind-sector weather_Phenomenon35)
	(weather_wind-sector weather_Phenomenon36)
	(weather_wind-sector weather_Planet37)
	(weather_wind-sector weather_Phenomenon38)
	(weather_wind-sector weather_Star39)
	(weather_wind-sector weather_Planet40)
	(weather_wind-sector weather_Star41)
	(weather_wind-sector weather_Phenomenon42)
	(weather_wind-sector weather_Phenomenon43)
	(weather_wind-sector weather_Planet44)
	(weather_wind-sector weather_Star45)
	(weather_wind-sector weather_Planet46)
	(weather_wind-sector weather_Planet47)
	(weather_wind-sector weather_Star48)
	(weather_wind-sector weather_Planet49)
	(weather_wind-sector weather_Star50)
	(weather_wind-sector weather_Star51)
	(weather_wind-sector weather_Star52)
	(weather_wind-sector weather_Planet53)
	(weather_wind-sector weather_Planet54)
	(weather_wind-sector weather_Phenomenon55)
	(weather_wind-sector weather_Planet56)
	(weather_wind-sector weather_Phenomenon57)
	(weather_wind-sector weather_Phenomenon58)
	(weather_wind-sector weather_Planet59)
	(weather_wind-sector weather_Star60)
	(weather_wind-sector weather_Planet61)
	(weather_wind-sector weather_Star62)
	(weather_wind-sector weather_Star63)
	(weather_wind-sector weather_Star64)
	(weather_wind-sector weather_Phenomenon65)
	(weather_wind-sector weather_Star66)
	(weather_wind-sector weather_Phenomenon67)
	(weather_wind-sector weather_Phenomenon68)
	(weather_wind-sector weather_Star69)
	(weather_wind-sector weather_Planet70)
	(weather_wind-sector weather_Phenomenon71)
	(weather_wind-sector weather_Phenomenon72)
	(weather_wind-sector weather_Star73)
	(weather_wind-sector weather_Phenomenon74)
	(weather_wind-sector weather_Planet75)
	(weather_wind-sector weather_Star76)
	(weather_wind-sector weather_Planet77)
	(weather_wind-sector weather_Planet78)
	(weather_wind-sector weather_Planet79)
	(weather_wind-sector weather_Planet80)
	(weather_wind-sector weather_Planet81)
	(weather_wind-sector weather_Star82)
	(weather_wind-sector weather_Planet83)
	(weather_wind-sector weather_Phenomenon84)
	(weather_wind-sector weather_Planet85)
	(weather_wind-sector weather_Phenomenon86)
	(weather_wind-sector weather_Phenomenon87)
	(weather_wind-sector weather_Planet88)
	(weather_wind-sector weather_Planet89)
	(weather_wind-sector weather_Star90)
	(weather_wind-sector weather_Phenomenon91)
	(weather_wind-sector weather_Planet92)
	(weather_wind-sector weather_Planet93)
	(weather_wind-sector weather_Planet94)
	(weather_wind-sector weather_Star95)
	(weather_wind-sector weather_Phenomenon96)
	(weather_wind-sector weather_Planet97)
	(weather_wind-sector weather_Planet98)
	(weather_wind-sector weather_Planet99)
	(weather_wind-sector weather_Phenomenon100)
	(weather_wind-sector weather_Planet101)
	(weather_wind-sector weather_Star102)
	(weather_wind-sector weather_Star103)
	(weather_wind-sector weather_Phenomenon104)
	(weather_wind-sector weather_Planet105)
	(weather_wind-sector weather_Star106)
	(weather_wind-sector weather_Star107)
	(weather_wind-sector weather_Star108)
	(weather_wind-sector weather_Star109)
	(weather_wind-sector weather_Phenomenon110)
	(weather_wind-sector weather_Star111)
	(weather_wind-sector weather_Star112)
	(weather_wind-sector weather_Star113)
	(weather_wind-sector weather_Star114)
	(weather_wind-sector weather_Phenomenon115)
	(weather_wind-sector weather_Planet116)
	(weather_wind-sector weather_Phenomenon117)
	(weather_wind-sector weather_Planet118)
	(weather_wind-sector weather_Planet119)
	(weather_wind-sector weather_Star120)
	(weather_wind-sector weather_Phenomenon121)
	(weather_wind-sector weather_Planet122)
	(weather_wind-sector weather_Phenomenon123)
	(weather_wind-sector weather_Phenomenon124)
	(weather_wind-sector weather_Planet125)
	(weather_wind-sector weather_Star126)
	(weather_wind-sector weather_Planet127)
	(weather_wind-sector weather_Phenomenon128)
	(weather_wind-sector weather_Star129)
	(weather_wind-sector weather_Star130)
	(weather_wind-sector weather_Phenomenon131)
	(weather_wind-sector weather_Star132)
	(weather_wind-sector weather_Star133)
	(weather_wind-sector weather_Planet134)
	(weather_wind-sector weather_Planet135)
	(weather_wind-sector weather_Star136)
	(weather_wind-sector weather_Phenomenon137)
	(weather_wind-sector weather_Planet138)
	(weather_wind-sector weather_Planet139)
	(weather_wind-sector weather_Phenomenon140)
	(weather_wind-sector weather_Planet141)
	(weather_wind-sector weather_Phenomenon142)
	(weather_wind-sector weather_Planet143)
	(weather_wind-sector weather_Star144)
	(weather_wind-sector weather_Phenomenon145)
	(weather_wind-sector weather_Phenomenon146)
	(weather_wind-sector weather_Phenomenon147)
	(weather_wind-sector weather_Planet148)
	(weather_wind-sector weather_Phenomenon149)
	(weather_wind-sector weather_Planet150)
	(weather_wind-sector weather_Star151)
	(weather_wind-sector weather_Star152)
	(weather_wind-sector weather_Phenomenon153)
	(weather_wind-sector weather_Planet154)
	(weather_wind-sector weather_Star155)
	(weather_wind-sector weather_Star156)
	(weather_wind-sector weather_Phenomenon157)
	(weather_wind-sector weather_Phenomenon158)
	(weather_wind-sector weather_Planet159)
	(weather_wind-sector weather_Planet160)
	(weather_wind-sector weather_Planet161)
	(weather_wind-sector weather_Star162)
	(weather_wind-sector weather_Planet163)
	(weather_wind-sector weather_Planet164)
	(weather_wind-sector weather_Star165)
	(weather_wind-sector weather_Phenomenon166)
	(weather_wind-sector weather_Star167)
	(weather_wind-sector weather_Star168)
	(weather_wind-sector weather_Star169)
	(weather_wind-sector weather_Planet170)
	(weather_wind-sector weather_Planet171)
	(weather_wind-sector weather_Star172)
	(weather_wind-sector weather_Planet173)
	(weather_wind-sector weather_Planet174)
	(weather_wind-sector weather_Phenomenon175)
	(weather_wind-sector weather_Phenomenon176)
	(weather_wind-sector weather_Star177)
	(weather_wind-sector weather_Planet178)
	(weather_wind-sector weather_Planet179)
	(weather_wind-sector weather_Phenomenon180)
	(weather_wind-sector weather_Star181)
	(weather_wind-sector weather_Star182)
	(weather_wind-sector weather_Phenomenon183)
	(weather_wind-sector weather_Star184)
	(weather_wind-sector weather_Star185)
	(weather_wind-sector weather_Phenomenon186)
	(weather_wind-sector weather_Planet187)
	(weather_wind-sector weather_Star188)
	(weather_wind-sector weather_Star189)
	(weather_wind-sector weather_Phenomenon190)
	(weather_wind-sector weather_Planet191)
	(weather_wind-sector weather_Star192)
	(weather_wind-sector weather_Phenomenon193)
	(weather_wind-sector weather_Planet194)
	(weather_wind-sector weather_Phenomenon195)
	(weather_wind-sector weather_Star196)
	(weather_wind-sector weather_Planet197)
	(weather_wind-sector weather_Planet198)
	(weather_wind-sector weather_Planet199)
	(weather_wind-sector weather_Phenomenon200)
	(weather_wind-sector weather_Phenomenon201)
	(weather_wind-sector weather_Star202)
	(weather_wind-sector weather_Phenomenon203)
	(weather_wind-sector weather_Star204)
)
(:goal (and
	(weather_facing weather_weather-balloon1 weather_Star45)
	(weather_facing weather_weather-balloon2 weather_Planet101)
	(weather_facing weather_weather-balloon4 weather_Phenomenon183)
	(weather_have_image weather_Phenomenon5 weather_spectrograph2)
	(weather_have_image weather_Planet6 weather_spectrograph2)
	(weather_have_image weather_Planet7 weather_infrared0)
	(weather_have_image weather_Phenomenon9 weather_infrared0)
	(weather_have_image weather_Phenomenon10 weather_image1)
	(weather_have_image weather_Planet11 weather_image1)
	(weather_have_image weather_Star12 weather_thermograph3)
	(weather_have_image weather_Star13 weather_thermograph3)
	(weather_have_image weather_Planet14 weather_thermograph4)
	(weather_have_image weather_Star15 weather_thermograph4)
	(weather_have_image weather_Phenomenon16 weather_image1)
	(weather_have_image weather_Planet17 weather_thermograph3)
	(weather_have_image weather_Star18 weather_image1)
	(weather_have_image weather_Planet20 weather_image1)
	(weather_have_image weather_Planet21 weather_infrared0)
	(weather_have_image weather_Planet22 weather_image1)
	(weather_have_image weather_Planet23 weather_thermograph3)
	(weather_have_image weather_Planet24 weather_infrared0)
	(weather_have_image weather_Phenomenon25 weather_thermograph4)
	(weather_have_image weather_Planet26 weather_thermograph4)
	(weather_have_image weather_Phenomenon27 weather_spectrograph2)
	(weather_have_image weather_Phenomenon28 weather_infrared0)
	(weather_have_image weather_Planet29 weather_infrared0)
	(weather_have_image weather_Planet30 weather_thermograph4)
	(weather_have_image weather_Phenomenon31 weather_image1)
	(weather_have_image weather_Planet32 weather_spectrograph2)
	(weather_have_image weather_Planet33 weather_spectrograph2)
	(weather_have_image weather_Star34 weather_thermograph4)
	(weather_have_image weather_Phenomenon35 weather_thermograph3)
	(weather_have_image weather_Phenomenon36 weather_image1)
	(weather_have_image weather_Phenomenon38 weather_image1)
	(weather_have_image weather_Star39 weather_thermograph3)
	(weather_have_image weather_Planet40 weather_thermograph4)
	(weather_have_image weather_Star41 weather_thermograph3)
	(weather_have_image weather_Phenomenon42 weather_infrared0)
	(weather_have_image weather_Phenomenon43 weather_thermograph4)
	(weather_have_image weather_Planet44 weather_infrared0)
	(weather_have_image weather_Planet46 weather_infrared0)
	(weather_have_image weather_Planet47 weather_infrared0)
	(weather_have_image weather_Star48 weather_thermograph4)
	(weather_have_image weather_Planet49 weather_infrared0)
	(weather_have_image weather_Star50 weather_spectrograph2)
	(weather_have_image weather_Star51 weather_spectrograph2)
	(weather_have_image weather_Star52 weather_spectrograph2)
	(weather_have_image weather_Planet53 weather_image1)
	(weather_have_image weather_Planet54 weather_thermograph3)
	(weather_have_image weather_Phenomenon55 weather_thermograph4)
	(weather_have_image weather_Planet56 weather_thermograph3)
	(weather_have_image weather_Phenomenon58 weather_thermograph4)
	(weather_have_image weather_Planet59 weather_thermograph3)
	(weather_have_image weather_Planet61 weather_thermograph4)
	(weather_have_image weather_Star62 weather_thermograph3)
	(weather_have_image weather_Star63 weather_infrared0)
	(weather_have_image weather_Star64 weather_thermograph4)
	(weather_have_image weather_Phenomenon65 weather_infrared0)
	(weather_have_image weather_Star66 weather_thermograph3)
	(weather_have_image weather_Phenomenon67 weather_thermograph3)
	(weather_have_image weather_Phenomenon68 weather_infrared0)
	(weather_have_image weather_Star69 weather_infrared0)
	(weather_have_image weather_Planet70 weather_thermograph3)
	(weather_have_image weather_Phenomenon71 weather_thermograph4)
	(weather_have_image weather_Phenomenon72 weather_thermograph3)
	(weather_have_image weather_Star73 weather_spectrograph2)
	(weather_have_image weather_Planet75 weather_image1)
	(weather_have_image weather_Star76 weather_spectrograph2)
	(weather_have_image weather_Planet77 weather_spectrograph2)
	(weather_have_image weather_Planet78 weather_thermograph4)
	(weather_have_image weather_Planet79 weather_spectrograph2)
	(weather_have_image weather_Planet80 weather_image1)
	(weather_have_image weather_Planet81 weather_thermograph4)
	(weather_have_image weather_Star82 weather_image1)
	(weather_have_image weather_Planet83 weather_infrared0)
	(weather_have_image weather_Phenomenon84 weather_image1)
	(weather_have_image weather_Planet85 weather_thermograph3)
	(weather_have_image weather_Phenomenon86 weather_thermograph3)
	(weather_have_image weather_Phenomenon87 weather_spectrograph2)
	(weather_have_image weather_Planet89 weather_infrared0)
	(weather_have_image weather_Star90 weather_infrared0)
	(weather_have_image weather_Phenomenon91 weather_infrared0)
	(weather_have_image weather_Planet92 weather_infrared0)
	(weather_have_image weather_Planet93 weather_spectrograph2)
	(weather_have_image weather_Planet94 weather_infrared0)
	(weather_have_image weather_Star95 weather_image1)
	(weather_have_image weather_Phenomenon96 weather_infrared0)
	(weather_have_image weather_Planet97 weather_infrared0)
	(weather_have_image weather_Planet98 weather_thermograph4)
	(weather_have_image weather_Planet99 weather_image1)
	(weather_have_image weather_Phenomenon100 weather_infrared0)
	(weather_have_image weather_Planet101 weather_infrared0)
	(weather_have_image weather_Star102 weather_spectrograph2)
	(weather_have_image weather_Star103 weather_thermograph4)
	(weather_have_image weather_Phenomenon104 weather_image1)
	(weather_have_image weather_Planet105 weather_thermograph4)
	(weather_have_image weather_Star106 weather_spectrograph2)
	(weather_have_image weather_Star107 weather_infrared0)
	(weather_have_image weather_Star108 weather_thermograph4)
	(weather_have_image weather_Star109 weather_infrared0)
	(weather_have_image weather_Phenomenon110 weather_spectrograph2)
	(weather_have_image weather_Star111 weather_image1)
	(weather_have_image weather_Star112 weather_thermograph3)
	(weather_have_image weather_Star114 weather_spectrograph2)
	(weather_have_image weather_Phenomenon115 weather_spectrograph2)
	(weather_have_image weather_Planet116 weather_spectrograph2)
	(weather_have_image weather_Phenomenon117 weather_spectrograph2)
	(weather_have_image weather_Planet118 weather_image1)
	(weather_have_image weather_Planet119 weather_thermograph3)
	(weather_have_image weather_Star120 weather_infrared0)
	(weather_have_image weather_Phenomenon121 weather_thermograph3)
	(weather_have_image weather_Planet122 weather_infrared0)
	(weather_have_image weather_Phenomenon123 weather_thermograph3)
	(weather_have_image weather_Phenomenon124 weather_spectrograph2)
	(weather_have_image weather_Planet125 weather_thermograph3)
	(weather_have_image weather_Star126 weather_thermograph3)
	(weather_have_image weather_Planet127 weather_spectrograph2)
	(weather_have_image weather_Phenomenon128 weather_image1)
	(weather_have_image weather_Star129 weather_spectrograph2)
	(weather_have_image weather_Star130 weather_infrared0)
	(weather_have_image weather_Phenomenon131 weather_infrared0)
	(weather_have_image weather_Star132 weather_spectrograph2)
	(weather_have_image weather_Star133 weather_thermograph4)
	(weather_have_image weather_Planet135 weather_image1)
	(weather_have_image weather_Planet138 weather_thermograph3)
	(weather_have_image weather_Planet139 weather_thermograph4)
	(weather_have_image weather_Phenomenon140 weather_infrared0)
	(weather_have_image weather_Planet141 weather_thermograph3)
	(weather_have_image weather_Phenomenon142 weather_spectrograph2)
	(weather_have_image weather_Planet143 weather_thermograph4)
	(weather_have_image weather_Star144 weather_thermograph4)
	(weather_have_image weather_Phenomenon145 weather_image1)
	(weather_have_image weather_Phenomenon146 weather_infrared0)
	(weather_have_image weather_Phenomenon147 weather_spectrograph2)
	(weather_have_image weather_Planet148 weather_spectrograph2)
	(weather_have_image weather_Phenomenon149 weather_thermograph4)
	(weather_have_image weather_Star151 weather_thermograph4)
	(weather_have_image weather_Star152 weather_thermograph3)
	(weather_have_image weather_Phenomenon153 weather_spectrograph2)
	(weather_have_image weather_Planet154 weather_thermograph4)
	(weather_have_image weather_Star155 weather_spectrograph2)
	(weather_have_image weather_Star156 weather_spectrograph2)
	(weather_have_image weather_Phenomenon157 weather_thermograph3)
	(weather_have_image weather_Phenomenon158 weather_spectrograph2)
	(weather_have_image weather_Planet159 weather_infrared0)
	(weather_have_image weather_Planet160 weather_image1)
	(weather_have_image weather_Planet161 weather_image1)
	(weather_have_image weather_Star162 weather_spectrograph2)
	(weather_have_image weather_Planet163 weather_spectrograph2)
	(weather_have_image weather_Planet164 weather_spectrograph2)
	(weather_have_image weather_Star165 weather_infrared0)
	(weather_have_image weather_Phenomenon166 weather_spectrograph2)
	(weather_have_image weather_Star167 weather_image1)
	(weather_have_image weather_Star168 weather_infrared0)
	(weather_have_image weather_Star169 weather_spectrograph2)
	(weather_have_image weather_Planet170 weather_thermograph4)
	(weather_have_image weather_Planet171 weather_spectrograph2)
	(weather_have_image weather_Star172 weather_thermograph4)
	(weather_have_image weather_Planet173 weather_thermograph3)
	(weather_have_image weather_Planet174 weather_thermograph3)
	(weather_have_image weather_Phenomenon175 weather_infrared0)
	(weather_have_image weather_Phenomenon176 weather_spectrograph2)
	(weather_have_image weather_Star177 weather_infrared0)
	(weather_have_image weather_Planet178 weather_spectrograph2)
	(weather_have_image weather_Planet179 weather_spectrograph2)
	(weather_have_image weather_Star181 weather_image1)
	(weather_have_image weather_Star182 weather_thermograph4)
	(weather_have_image weather_Phenomenon183 weather_thermograph3)
	(weather_have_image weather_Star184 weather_spectrograph2)
	(weather_have_image weather_Star185 weather_thermograph3)
	(weather_have_image weather_Phenomenon186 weather_image1)
	(weather_have_image weather_Planet187 weather_infrared0)
	(weather_have_image weather_Star188 weather_image1)
	(weather_have_image weather_Star189 weather_spectrograph2)
	(weather_have_image weather_Phenomenon190 weather_infrared0)
	(weather_have_image weather_Planet191 weather_spectrograph2)
	(weather_have_image weather_Star192 weather_thermograph4)
	(weather_have_image weather_Phenomenon193 weather_thermograph3)
	(weather_have_image weather_Planet194 weather_thermograph4)
	(weather_have_image weather_Phenomenon195 weather_thermograph4)
	(weather_have_image weather_Planet197 weather_infrared0)
	(weather_have_image weather_Planet198 weather_image1)
	(weather_have_image weather_Planet199 weather_spectrograph2)
	(weather_have_image weather_Phenomenon200 weather_spectrograph2)
	(weather_have_image weather_Phenomenon201 weather_thermograph4)
	(weather_have_image weather_Star202 weather_infrared0)
	(weather_have_image weather_Star204 weather_infrared0)
))

)
