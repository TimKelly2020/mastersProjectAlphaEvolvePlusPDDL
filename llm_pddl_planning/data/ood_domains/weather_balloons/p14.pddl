(define (problem weather_strips-sat-weather_x-1)
(:domain weather_balloons)
(:objects
	weather_weather-balloon0
	weather_sensor-pod0
	weather_weather-balloon1
	weather_sensor-pod1
	weather_weather-balloon2
	weather_sensor-pod2
	weather_weather-balloon3
	weather_sensor-pod3
	weather_weather-balloon4
	weather_sensor-pod4
	weather_sensor-pod5
	weather_sensor-pod6
	weather_thermograph0
	weather_image1
	weather_thermograph4
	weather_thermograph3
	weather_image2
	weather_GroundStation2
	weather_GroundStation0
	weather_GroundStation3
	weather_GroundStation1
	weather_GroundStation4
	weather_Phenomenon5
	weather_Phenomenon6
	weather_Phenomenon7
	weather_Planet8
	weather_Star9
	weather_Star10
	weather_Phenomenon11
	weather_Phenomenon12
	weather_Phenomenon13
	weather_Star14
	weather_Planet15
	weather_Planet16
	weather_Planet17
	weather_Phenomenon18
	weather_Star19
	weather_Star20
	weather_Planet21
	weather_Star22
	weather_Planet23
	weather_Star24
	weather_Planet25
	weather_Phenomenon26
	weather_Planet27
	weather_Phenomenon28
	weather_Planet29
	weather_Star30
	weather_Phenomenon31
	weather_Star32
	weather_Planet33
	weather_Phenomenon34
	weather_Star35
	weather_Planet36
	weather_Star37
	weather_Phenomenon38
	weather_Planet39
	weather_Star40
	weather_Planet41
	weather_Phenomenon42
	weather_Phenomenon43
	weather_Phenomenon44
	weather_Planet45
	weather_Star46
	weather_Planet47
	weather_Star48
	weather_Phenomenon49
	weather_Phenomenon50
	weather_Star51
	weather_Star52
	weather_Star53
	weather_Phenomenon54
	weather_Star55
	weather_Phenomenon56
	weather_Star57
	weather_Phenomenon58
	weather_Star59
	weather_Phenomenon60
	weather_Phenomenon61
	weather_Phenomenon62
	weather_Star63
	weather_Phenomenon64
	weather_Planet65
	weather_Planet66
	weather_Planet67
	weather_Planet68
	weather_Star69
	weather_Phenomenon70
	weather_Star71
	weather_Star72
	weather_Phenomenon73
	weather_Star74
	weather_Star75
	weather_Planet76
	weather_Planet77
	weather_Star78
	weather_Phenomenon79
	weather_Star80
	weather_Planet81
	weather_Planet82
	weather_Phenomenon83
	weather_Phenomenon84
	weather_Planet85
	weather_Phenomenon86
	weather_Star87
	weather_Phenomenon88
	weather_Planet89
	weather_Planet90
	weather_Star91
	weather_Phenomenon92
	weather_Planet93
	weather_Planet94
	weather_Planet95
	weather_Planet96
	weather_Phenomenon97
	weather_Star98
	weather_Star99
	weather_Phenomenon100
	weather_Phenomenon101
	weather_Planet102
	weather_Planet103
	weather_Phenomenon104
	weather_Planet105
	weather_Star106
	weather_Phenomenon107
	weather_Star108
	weather_Planet109
	weather_Planet110
	weather_Planet111
	weather_Planet112
	weather_Phenomenon113
	weather_Phenomenon114
	weather_Phenomenon115
	weather_Star116
	weather_Star117
	weather_Star118
	weather_Planet119
	weather_Phenomenon120
	weather_Planet121
	weather_Planet122
	weather_Star123
	weather_Star124
	weather_Phenomenon125
	weather_Planet126
	weather_Planet127
	weather_Planet128
	weather_Phenomenon129
	weather_Star130
	weather_Phenomenon131
	weather_Star132
	weather_Planet133
	weather_Phenomenon134
	weather_Phenomenon135
	weather_Star136
	weather_Planet137
	weather_Planet138
	weather_Planet139
	weather_Phenomenon140
	weather_Phenomenon141
	weather_Star142
	weather_Star143
	weather_Planet144
	weather_Phenomenon145
	weather_Phenomenon146
	weather_Phenomenon147
	weather_Star148
	weather_Star149
	weather_Phenomenon150
	weather_Planet151
	weather_Planet152
	weather_Phenomenon153
	weather_Star154
	weather_Planet155
	weather_Planet156
	weather_Planet157
	weather_Planet158
	weather_Star159
	weather_Phenomenon160
	weather_Planet161
	weather_Phenomenon162
	weather_Phenomenon163
	weather_Phenomenon164
	weather_Planet165
	weather_Planet166
	weather_Planet167
	weather_Star168
	weather_Phenomenon169
	weather_Star170
	weather_Phenomenon171
	weather_Phenomenon172
	weather_Planet173
	weather_Phenomenon174
	weather_Planet175
	weather_Star176
	weather_Phenomenon177
	weather_Planet178
	weather_Planet179
	weather_Planet180
	weather_Star181
	weather_Planet182
	weather_Star183
	weather_Phenomenon184
	weather_Star185
	weather_Star186
	weather_Phenomenon187
	weather_Phenomenon188
	weather_Star189
	weather_Star190
	weather_Star191
	weather_Star192
	weather_Phenomenon193
	weather_Star194
	weather_Star195
	weather_Planet196
	weather_Star197
	weather_Phenomenon198
	weather_Phenomenon199
	weather_Phenomenon200
	weather_Planet201
	weather_Star202
	weather_Planet203
	weather_Phenomenon204
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_thermograph3)
	(weather_supports weather_sensor-pod0 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_GroundStation4)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Star19)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_thermograph4)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_GroundStation1)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Phenomenon200)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_GroundStation0)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Planet196)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_image2)
	(weather_supports weather_sensor-pod3 weather_image1)
	(weather_supports weather_sensor-pod3 weather_thermograph4)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_GroundStation4)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Phenomenon86)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_thermograph4)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_GroundStation3)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_image1)
	(weather_supports weather_sensor-pod5 weather_thermograph4)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_image2)
	(weather_supports weather_sensor-pod6 weather_thermograph3)
	(weather_supports weather_sensor-pod6 weather_thermograph4)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_GroundStation4)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Star142)
	(weather_spectrum weather_thermograph0)
	(weather_spectrum weather_image1)
	(weather_spectrum weather_thermograph4)
	(weather_spectrum weather_thermograph3)
	(weather_spectrum weather_image2)
	(weather_wind-sector weather_GroundStation2)
	(weather_wind-sector weather_GroundStation0)
	(weather_wind-sector weather_GroundStation3)
	(weather_wind-sector weather_GroundStation1)
	(weather_wind-sector weather_GroundStation4)
	(weather_wind-sector weather_Phenomenon5)
	(weather_wind-sector weather_Phenomenon6)
	(weather_wind-sector weather_Phenomenon7)
	(weather_wind-sector weather_Planet8)
	(weather_wind-sector weather_Star9)
	(weather_wind-sector weather_Star10)
	(weather_wind-sector weather_Phenomenon11)
	(weather_wind-sector weather_Phenomenon12)
	(weather_wind-sector weather_Phenomenon13)
	(weather_wind-sector weather_Star14)
	(weather_wind-sector weather_Planet15)
	(weather_wind-sector weather_Planet16)
	(weather_wind-sector weather_Planet17)
	(weather_wind-sector weather_Phenomenon18)
	(weather_wind-sector weather_Star19)
	(weather_wind-sector weather_Star20)
	(weather_wind-sector weather_Planet21)
	(weather_wind-sector weather_Star22)
	(weather_wind-sector weather_Planet23)
	(weather_wind-sector weather_Star24)
	(weather_wind-sector weather_Planet25)
	(weather_wind-sector weather_Phenomenon26)
	(weather_wind-sector weather_Planet27)
	(weather_wind-sector weather_Phenomenon28)
	(weather_wind-sector weather_Planet29)
	(weather_wind-sector weather_Star30)
	(weather_wind-sector weather_Phenomenon31)
	(weather_wind-sector weather_Star32)
	(weather_wind-sector weather_Planet33)
	(weather_wind-sector weather_Phenomenon34)
	(weather_wind-sector weather_Star35)
	(weather_wind-sector weather_Planet36)
	(weather_wind-sector weather_Star37)
	(weather_wind-sector weather_Phenomenon38)
	(weather_wind-sector weather_Planet39)
	(weather_wind-sector weather_Star40)
	(weather_wind-sector weather_Planet41)
	(weather_wind-sector weather_Phenomenon42)
	(weather_wind-sector weather_Phenomenon43)
	(weather_wind-sector weather_Phenomenon44)
	(weather_wind-sector weather_Planet45)
	(weather_wind-sector weather_Star46)
	(weather_wind-sector weather_Planet47)
	(weather_wind-sector weather_Star48)
	(weather_wind-sector weather_Phenomenon49)
	(weather_wind-sector weather_Phenomenon50)
	(weather_wind-sector weather_Star51)
	(weather_wind-sector weather_Star52)
	(weather_wind-sector weather_Star53)
	(weather_wind-sector weather_Phenomenon54)
	(weather_wind-sector weather_Star55)
	(weather_wind-sector weather_Phenomenon56)
	(weather_wind-sector weather_Star57)
	(weather_wind-sector weather_Phenomenon58)
	(weather_wind-sector weather_Star59)
	(weather_wind-sector weather_Phenomenon60)
	(weather_wind-sector weather_Phenomenon61)
	(weather_wind-sector weather_Phenomenon62)
	(weather_wind-sector weather_Star63)
	(weather_wind-sector weather_Phenomenon64)
	(weather_wind-sector weather_Planet65)
	(weather_wind-sector weather_Planet66)
	(weather_wind-sector weather_Planet67)
	(weather_wind-sector weather_Planet68)
	(weather_wind-sector weather_Star69)
	(weather_wind-sector weather_Phenomenon70)
	(weather_wind-sector weather_Star71)
	(weather_wind-sector weather_Star72)
	(weather_wind-sector weather_Phenomenon73)
	(weather_wind-sector weather_Star74)
	(weather_wind-sector weather_Star75)
	(weather_wind-sector weather_Planet76)
	(weather_wind-sector weather_Planet77)
	(weather_wind-sector weather_Star78)
	(weather_wind-sector weather_Phenomenon79)
	(weather_wind-sector weather_Star80)
	(weather_wind-sector weather_Planet81)
	(weather_wind-sector weather_Planet82)
	(weather_wind-sector weather_Phenomenon83)
	(weather_wind-sector weather_Phenomenon84)
	(weather_wind-sector weather_Planet85)
	(weather_wind-sector weather_Phenomenon86)
	(weather_wind-sector weather_Star87)
	(weather_wind-sector weather_Phenomenon88)
	(weather_wind-sector weather_Planet89)
	(weather_wind-sector weather_Planet90)
	(weather_wind-sector weather_Star91)
	(weather_wind-sector weather_Phenomenon92)
	(weather_wind-sector weather_Planet93)
	(weather_wind-sector weather_Planet94)
	(weather_wind-sector weather_Planet95)
	(weather_wind-sector weather_Planet96)
	(weather_wind-sector weather_Phenomenon97)
	(weather_wind-sector weather_Star98)
	(weather_wind-sector weather_Star99)
	(weather_wind-sector weather_Phenomenon100)
	(weather_wind-sector weather_Phenomenon101)
	(weather_wind-sector weather_Planet102)
	(weather_wind-sector weather_Planet103)
	(weather_wind-sector weather_Phenomenon104)
	(weather_wind-sector weather_Planet105)
	(weather_wind-sector weather_Star106)
	(weather_wind-sector weather_Phenomenon107)
	(weather_wind-sector weather_Star108)
	(weather_wind-sector weather_Planet109)
	(weather_wind-sector weather_Planet110)
	(weather_wind-sector weather_Planet111)
	(weather_wind-sector weather_Planet112)
	(weather_wind-sector weather_Phenomenon113)
	(weather_wind-sector weather_Phenomenon114)
	(weather_wind-sector weather_Phenomenon115)
	(weather_wind-sector weather_Star116)
	(weather_wind-sector weather_Star117)
	(weather_wind-sector weather_Star118)
	(weather_wind-sector weather_Planet119)
	(weather_wind-sector weather_Phenomenon120)
	(weather_wind-sector weather_Planet121)
	(weather_wind-sector weather_Planet122)
	(weather_wind-sector weather_Star123)
	(weather_wind-sector weather_Star124)
	(weather_wind-sector weather_Phenomenon125)
	(weather_wind-sector weather_Planet126)
	(weather_wind-sector weather_Planet127)
	(weather_wind-sector weather_Planet128)
	(weather_wind-sector weather_Phenomenon129)
	(weather_wind-sector weather_Star130)
	(weather_wind-sector weather_Phenomenon131)
	(weather_wind-sector weather_Star132)
	(weather_wind-sector weather_Planet133)
	(weather_wind-sector weather_Phenomenon134)
	(weather_wind-sector weather_Phenomenon135)
	(weather_wind-sector weather_Star136)
	(weather_wind-sector weather_Planet137)
	(weather_wind-sector weather_Planet138)
	(weather_wind-sector weather_Planet139)
	(weather_wind-sector weather_Phenomenon140)
	(weather_wind-sector weather_Phenomenon141)
	(weather_wind-sector weather_Star142)
	(weather_wind-sector weather_Star143)
	(weather_wind-sector weather_Planet144)
	(weather_wind-sector weather_Phenomenon145)
	(weather_wind-sector weather_Phenomenon146)
	(weather_wind-sector weather_Phenomenon147)
	(weather_wind-sector weather_Star148)
	(weather_wind-sector weather_Star149)
	(weather_wind-sector weather_Phenomenon150)
	(weather_wind-sector weather_Planet151)
	(weather_wind-sector weather_Planet152)
	(weather_wind-sector weather_Phenomenon153)
	(weather_wind-sector weather_Star154)
	(weather_wind-sector weather_Planet155)
	(weather_wind-sector weather_Planet156)
	(weather_wind-sector weather_Planet157)
	(weather_wind-sector weather_Planet158)
	(weather_wind-sector weather_Star159)
	(weather_wind-sector weather_Phenomenon160)
	(weather_wind-sector weather_Planet161)
	(weather_wind-sector weather_Phenomenon162)
	(weather_wind-sector weather_Phenomenon163)
	(weather_wind-sector weather_Phenomenon164)
	(weather_wind-sector weather_Planet165)
	(weather_wind-sector weather_Planet166)
	(weather_wind-sector weather_Planet167)
	(weather_wind-sector weather_Star168)
	(weather_wind-sector weather_Phenomenon169)
	(weather_wind-sector weather_Star170)
	(weather_wind-sector weather_Phenomenon171)
	(weather_wind-sector weather_Phenomenon172)
	(weather_wind-sector weather_Planet173)
	(weather_wind-sector weather_Phenomenon174)
	(weather_wind-sector weather_Planet175)
	(weather_wind-sector weather_Star176)
	(weather_wind-sector weather_Phenomenon177)
	(weather_wind-sector weather_Planet178)
	(weather_wind-sector weather_Planet179)
	(weather_wind-sector weather_Planet180)
	(weather_wind-sector weather_Star181)
	(weather_wind-sector weather_Planet182)
	(weather_wind-sector weather_Star183)
	(weather_wind-sector weather_Phenomenon184)
	(weather_wind-sector weather_Star185)
	(weather_wind-sector weather_Star186)
	(weather_wind-sector weather_Phenomenon187)
	(weather_wind-sector weather_Phenomenon188)
	(weather_wind-sector weather_Star189)
	(weather_wind-sector weather_Star190)
	(weather_wind-sector weather_Star191)
	(weather_wind-sector weather_Star192)
	(weather_wind-sector weather_Phenomenon193)
	(weather_wind-sector weather_Star194)
	(weather_wind-sector weather_Star195)
	(weather_wind-sector weather_Planet196)
	(weather_wind-sector weather_Star197)
	(weather_wind-sector weather_Phenomenon198)
	(weather_wind-sector weather_Phenomenon199)
	(weather_wind-sector weather_Phenomenon200)
	(weather_wind-sector weather_Planet201)
	(weather_wind-sector weather_Star202)
	(weather_wind-sector weather_Planet203)
	(weather_wind-sector weather_Phenomenon204)
)
(:goal (and
	(weather_facing weather_weather-balloon2 weather_Phenomenon115)
	(weather_have_image weather_Phenomenon5 weather_image1)
	(weather_have_image weather_Planet8 weather_image2)
	(weather_have_image weather_Star10 weather_thermograph3)
	(weather_have_image weather_Phenomenon13 weather_image1)
	(weather_have_image weather_Star14 weather_thermograph4)
	(weather_have_image weather_Planet15 weather_image2)
	(weather_have_image weather_Planet17 weather_image2)
	(weather_have_image weather_Phenomenon18 weather_image1)
	(weather_have_image weather_Star19 weather_thermograph4)
	(weather_have_image weather_Star20 weather_thermograph4)
	(weather_have_image weather_Star22 weather_thermograph3)
	(weather_have_image weather_Planet23 weather_image1)
	(weather_have_image weather_Phenomenon28 weather_thermograph3)
	(weather_have_image weather_Star30 weather_thermograph3)
	(weather_have_image weather_Phenomenon31 weather_thermograph4)
	(weather_have_image weather_Star32 weather_image2)
	(weather_have_image weather_Planet33 weather_thermograph3)
	(weather_have_image weather_Phenomenon34 weather_image2)
	(weather_have_image weather_Phenomenon38 weather_image2)
	(weather_have_image weather_Planet39 weather_image2)
	(weather_have_image weather_Star40 weather_image2)
	(weather_have_image weather_Planet41 weather_image1)
	(weather_have_image weather_Phenomenon42 weather_thermograph3)
	(weather_have_image weather_Phenomenon43 weather_thermograph3)
	(weather_have_image weather_Phenomenon44 weather_thermograph4)
	(weather_have_image weather_Star46 weather_image1)
	(weather_have_image weather_Planet47 weather_image1)
	(weather_have_image weather_Star48 weather_image1)
	(weather_have_image weather_Phenomenon49 weather_image1)
	(weather_have_image weather_Star52 weather_thermograph3)
	(weather_have_image weather_Star53 weather_thermograph3)
	(weather_have_image weather_Phenomenon54 weather_thermograph3)
	(weather_have_image weather_Star55 weather_image1)
	(weather_have_image weather_Phenomenon56 weather_image2)
	(weather_have_image weather_Star57 weather_image2)
	(weather_have_image weather_Phenomenon58 weather_thermograph3)
	(weather_have_image weather_Star59 weather_thermograph4)
	(weather_have_image weather_Phenomenon61 weather_image2)
	(weather_have_image weather_Star63 weather_image1)
	(weather_have_image weather_Phenomenon64 weather_thermograph3)
	(weather_have_image weather_Planet65 weather_thermograph4)
	(weather_have_image weather_Planet66 weather_thermograph3)
	(weather_have_image weather_Planet67 weather_thermograph3)
	(weather_have_image weather_Star69 weather_thermograph4)
	(weather_have_image weather_Phenomenon70 weather_thermograph3)
	(weather_have_image weather_Star72 weather_image2)
	(weather_have_image weather_Star74 weather_thermograph3)
	(weather_have_image weather_Planet76 weather_thermograph3)
	(weather_have_image weather_Planet77 weather_thermograph3)
	(weather_have_image weather_Star78 weather_thermograph4)
	(weather_have_image weather_Phenomenon79 weather_image1)
	(weather_have_image weather_Planet81 weather_image1)
	(weather_have_image weather_Planet85 weather_image2)
	(weather_have_image weather_Phenomenon86 weather_image2)
	(weather_have_image weather_Star87 weather_thermograph3)
	(weather_have_image weather_Planet90 weather_thermograph4)
	(weather_have_image weather_Planet93 weather_image1)
	(weather_have_image weather_Planet94 weather_image2)
	(weather_have_image weather_Phenomenon97 weather_image2)
	(weather_have_image weather_Star98 weather_thermograph3)
	(weather_have_image weather_Star99 weather_thermograph3)
	(weather_have_image weather_Phenomenon100 weather_thermograph3)
	(weather_have_image weather_Phenomenon101 weather_image1)
	(weather_have_image weather_Planet102 weather_thermograph3)
	(weather_have_image weather_Planet103 weather_thermograph3)
	(weather_have_image weather_Phenomenon104 weather_thermograph3)
	(weather_have_image weather_Planet105 weather_image2)
	(weather_have_image weather_Star106 weather_thermograph3)
	(weather_have_image weather_Star108 weather_thermograph4)
	(weather_have_image weather_Planet109 weather_thermograph3)
	(weather_have_image weather_Planet112 weather_thermograph4)
	(weather_have_image weather_Phenomenon113 weather_image1)
	(weather_have_image weather_Phenomenon114 weather_image2)
	(weather_have_image weather_Phenomenon115 weather_image2)
	(weather_have_image weather_Star118 weather_image2)
	(weather_have_image weather_Planet119 weather_image2)
	(weather_have_image weather_Phenomenon120 weather_thermograph4)
	(weather_have_image weather_Planet121 weather_image2)
	(weather_have_image weather_Planet122 weather_image2)
	(weather_have_image weather_Star123 weather_thermograph4)
	(weather_have_image weather_Star124 weather_thermograph3)
	(weather_have_image weather_Phenomenon125 weather_image2)
	(weather_have_image weather_Planet127 weather_thermograph4)
	(weather_have_image weather_Planet128 weather_image2)
	(weather_have_image weather_Star130 weather_thermograph4)
	(weather_have_image weather_Star132 weather_thermograph3)
	(weather_have_image weather_Planet133 weather_image1)
	(weather_have_image weather_Phenomenon134 weather_image2)
	(weather_have_image weather_Phenomenon135 weather_thermograph4)
	(weather_have_image weather_Star136 weather_image1)
	(weather_have_image weather_Planet137 weather_image2)
	(weather_have_image weather_Planet138 weather_thermograph4)
	(weather_have_image weather_Planet139 weather_image1)
	(weather_have_image weather_Phenomenon140 weather_thermograph3)
	(weather_have_image weather_Star142 weather_thermograph4)
	(weather_have_image weather_Planet144 weather_image2)
	(weather_have_image weather_Phenomenon145 weather_image1)
	(weather_have_image weather_Phenomenon146 weather_thermograph4)
	(weather_have_image weather_Star148 weather_image2)
	(weather_have_image weather_Star149 weather_image1)
	(weather_have_image weather_Phenomenon150 weather_thermograph4)
	(weather_have_image weather_Planet151 weather_image1)
	(weather_have_image weather_Planet152 weather_thermograph3)
	(weather_have_image weather_Phenomenon153 weather_thermograph3)
	(weather_have_image weather_Star154 weather_thermograph3)
	(weather_have_image weather_Planet155 weather_image2)
	(weather_have_image weather_Planet156 weather_image2)
	(weather_have_image weather_Star159 weather_thermograph3)
	(weather_have_image weather_Phenomenon160 weather_thermograph4)
	(weather_have_image weather_Planet161 weather_thermograph3)
	(weather_have_image weather_Phenomenon163 weather_thermograph3)
	(weather_have_image weather_Phenomenon164 weather_thermograph3)
	(weather_have_image weather_Planet165 weather_thermograph3)
	(weather_have_image weather_Planet166 weather_image2)
	(weather_have_image weather_Star168 weather_image1)
	(weather_have_image weather_Phenomenon169 weather_image1)
	(weather_have_image weather_Phenomenon171 weather_image1)
	(weather_have_image weather_Phenomenon172 weather_thermograph4)
	(weather_have_image weather_Planet173 weather_image2)
	(weather_have_image weather_Planet175 weather_image2)
	(weather_have_image weather_Star176 weather_image2)
	(weather_have_image weather_Planet179 weather_thermograph4)
	(weather_have_image weather_Star181 weather_image1)
	(weather_have_image weather_Star183 weather_thermograph4)
	(weather_have_image weather_Star185 weather_thermograph4)
	(weather_have_image weather_Phenomenon187 weather_thermograph3)
	(weather_have_image weather_Phenomenon188 weather_image1)
	(weather_have_image weather_Star189 weather_image1)
	(weather_have_image weather_Star190 weather_image1)
	(weather_have_image weather_Star191 weather_image1)
	(weather_have_image weather_Star192 weather_thermograph4)
	(weather_have_image weather_Phenomenon193 weather_image2)
	(weather_have_image weather_Star194 weather_thermograph4)
	(weather_have_image weather_Phenomenon198 weather_thermograph3)
	(weather_have_image weather_Phenomenon199 weather_thermograph3)
	(weather_have_image weather_Phenomenon200 weather_thermograph4)
	(weather_have_image weather_Planet201 weather_thermograph3)
	(weather_have_image weather_Star202 weather_image2)
	(weather_have_image weather_Planet203 weather_image1)
	(weather_have_image weather_Phenomenon204 weather_image1)
))

)
