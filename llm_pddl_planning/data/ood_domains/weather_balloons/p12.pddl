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
	weather_weather-balloon4
	weather_sensor-pod8
	weather_sensor-pod9
	weather_weather-balloon5
	weather_sensor-pod10
	weather_sensor-pod11
	weather_weather-balloon6
	weather_sensor-pod12
	weather_sensor-pod13
	weather_weather-balloon7
	weather_sensor-pod14
	weather_sensor-pod15
	weather_weather-balloon8
	weather_sensor-pod16
	weather_sensor-pod17
	weather_weather-balloon9
	weather_sensor-pod18
	weather_sensor-pod19
	weather_sensor-pod20
	weather_weather-balloon10
	weather_sensor-pod21
	weather_weather-balloon11
	weather_sensor-pod22
	weather_weather-balloon12
	weather_sensor-pod23
	weather_sensor-pod24
	weather_weather-balloon13
	weather_sensor-pod25
	weather_sensor-pod26
	weather_weather-balloon14
	weather_sensor-pod27
	weather_sensor-pod28
	weather_sensor-pod29
	weather_infrared3
	weather_infrared1
	weather_infrared0
	weather_spectrograph4
	weather_thermograph2
	weather_Star4
	weather_Star0
	weather_Star2
	weather_GroundStation1
	weather_Star3
	weather_Planet5
	weather_Phenomenon6
	weather_Star7
	weather_Planet8
	weather_Star9
	weather_Planet10
	weather_Planet11
	weather_Star12
	weather_Phenomenon13
	weather_Star14
	weather_Star15
	weather_Planet16
	weather_Phenomenon17
	weather_Star18
	weather_Star19
	weather_Planet20
	weather_Phenomenon21
	weather_Star22
	weather_Star23
	weather_Phenomenon24
	weather_Star25
	weather_Star26
	weather_Star27
	weather_Phenomenon28
	weather_Star29
	weather_Planet30
	weather_Planet31
	weather_Planet32
	weather_Star33
	weather_Star34
	weather_Star35
	weather_Star36
	weather_Phenomenon37
	weather_Phenomenon38
	weather_Planet39
	weather_Planet40
	weather_Star41
	weather_Planet42
	weather_Phenomenon43
	weather_Phenomenon44
	weather_Phenomenon45
	weather_Phenomenon46
	weather_Planet47
	weather_Phenomenon48
	weather_Planet49
	weather_Phenomenon50
	weather_Star51
	weather_Star52
	weather_Planet53
	weather_Phenomenon54
	weather_Star55
	weather_Phenomenon56
	weather_Phenomenon57
	weather_Planet58
	weather_Planet59
	weather_Planet60
	weather_Phenomenon61
	weather_Planet62
	weather_Star63
	weather_Star64
	weather_Planet65
	weather_Phenomenon66
	weather_Star67
	weather_Star68
	weather_Star69
	weather_Star70
	weather_Star71
	weather_Planet72
	weather_Phenomenon73
	weather_Planet74
	weather_Star75
	weather_Star76
	weather_Planet77
	weather_Star78
	weather_Phenomenon79
	weather_Star80
	weather_Star81
	weather_Star82
	weather_Star83
	weather_Planet84
	weather_Star85
	weather_Planet86
	weather_Star87
	weather_Phenomenon88
	weather_Star89
	weather_Phenomenon90
	weather_Planet91
	weather_Phenomenon92
	weather_Planet93
	weather_Phenomenon94
	weather_Star95
	weather_Star96
	weather_Planet97
	weather_Phenomenon98
	weather_Phenomenon99
	weather_Phenomenon100
	weather_Star101
	weather_Phenomenon102
	weather_Planet103
	weather_Phenomenon104
	weather_Phenomenon105
	weather_Phenomenon106
	weather_Star107
	weather_Phenomenon108
	weather_Planet109
	weather_Star110
	weather_Phenomenon111
	weather_Star112
	weather_Star113
	weather_Phenomenon114
	weather_Phenomenon115
	weather_Star116
	weather_Star117
	weather_Star118
	weather_Phenomenon119
	weather_Planet120
	weather_Phenomenon121
	weather_Phenomenon122
	weather_Phenomenon123
	weather_Star124
	weather_Phenomenon125
	weather_Phenomenon126
	weather_Phenomenon127
	weather_Planet128
	weather_Planet129
	weather_Planet130
	weather_Phenomenon131
	weather_Planet132
	weather_Planet133
	weather_Planet134
	weather_Planet135
	weather_Planet136
	weather_Star137
	weather_Star138
	weather_Star139
	weather_Planet140
	weather_Planet141
	weather_Star142
	weather_Phenomenon143
	weather_Phenomenon144
	weather_Planet145
	weather_Planet146
	weather_Planet147
	weather_Phenomenon148
	weather_Star149
	weather_Phenomenon150
	weather_Planet151
	weather_Phenomenon152
	weather_Star153
	weather_Star154
	weather_Planet155
	weather_Star156
	weather_Star157
	weather_Planet158
	weather_Planet159
	weather_Planet160
	weather_Star161
	weather_Planet162
	weather_Planet163
	weather_Star164
	weather_Phenomenon165
	weather_Phenomenon166
	weather_Star167
	weather_Star168
	weather_Star169
	weather_Star170
	weather_Planet171
	weather_Planet172
	weather_Planet173
	weather_Phenomenon174
	weather_Planet175
	weather_Phenomenon176
	weather_Phenomenon177
	weather_Phenomenon178
	weather_Star179
	weather_Planet180
	weather_Planet181
	weather_Phenomenon182
	weather_Planet183
	weather_Planet184
	weather_Phenomenon185
	weather_Phenomenon186
	weather_Phenomenon187
	weather_Planet188
	weather_Planet189
	weather_Planet190
	weather_Phenomenon191
	weather_Phenomenon192
	weather_Star193
	weather_Planet194
	weather_Star195
	weather_Planet196
	weather_Phenomenon197
	weather_Phenomenon198
	weather_Planet199
	weather_Phenomenon200
	weather_Phenomenon201
	weather_Planet202
	weather_Phenomenon203
	weather_Star204
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_spectrograph4)
	(weather_supports weather_sensor-pod0 weather_infrared0)
	(weather_supports weather_sensor-pod0 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_spectrograph4)
	(weather_supports weather_sensor-pod1 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_Star0)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_infrared0)
	(weather_supports weather_sensor-pod2 weather_infrared3)
	(weather_supports weather_sensor-pod2 weather_spectrograph4)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_Star4)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Phenomenon143)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_Star4)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_spectrograph4)
	(weather_supports weather_sensor-pod4 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_Star4)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_spectrograph4)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_GroundStation1)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Phenomenon38)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_infrared3)
	(weather_supports weather_sensor-pod6 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_Star4)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Phenomenon56)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_infrared0)
	(weather_supports weather_sensor-pod7 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_Star2)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Star142)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_Star0)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_infrared0)
	(weather_supports weather_sensor-pod9 weather_thermograph2)
	(weather_supports weather_sensor-pod9 weather_spectrograph4)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_Star4)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Phenomenon197)
	(weather_weather-balloon weather_weather-balloon5)
	(weather_sensor-pod weather_sensor-pod10)
	(weather_supports weather_sensor-pod10 weather_spectrograph4)
	(weather_calibration_storm-cell weather_sensor-pod10 weather_Star3)
	(weather_sensor-pod weather_sensor-pod11)
	(weather_supports weather_sensor-pod11 weather_infrared3)
	(weather_supports weather_sensor-pod11 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod11 weather_GroundStation1)
	(weather_on_board weather_sensor-pod10 weather_weather-balloon5)
	(weather_on_board weather_sensor-pod11 weather_weather-balloon5)
	(weather_battery_avail weather_weather-balloon5)
	(weather_facing weather_weather-balloon5 weather_Planet39)
	(weather_weather-balloon weather_weather-balloon6)
	(weather_sensor-pod weather_sensor-pod12)
	(weather_supports weather_sensor-pod12 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod12 weather_Star4)
	(weather_sensor-pod weather_sensor-pod13)
	(weather_supports weather_sensor-pod13 weather_spectrograph4)
	(weather_calibration_storm-cell weather_sensor-pod13 weather_Star2)
	(weather_on_board weather_sensor-pod12 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod13 weather_weather-balloon6)
	(weather_battery_avail weather_weather-balloon6)
	(weather_facing weather_weather-balloon6 weather_Star0)
	(weather_weather-balloon weather_weather-balloon7)
	(weather_sensor-pod weather_sensor-pod14)
	(weather_supports weather_sensor-pod14 weather_spectrograph4)
	(weather_calibration_storm-cell weather_sensor-pod14 weather_Star2)
	(weather_sensor-pod weather_sensor-pod15)
	(weather_supports weather_sensor-pod15 weather_infrared1)
	(weather_supports weather_sensor-pod15 weather_infrared0)
	(weather_supports weather_sensor-pod15 weather_spectrograph4)
	(weather_calibration_storm-cell weather_sensor-pod15 weather_Star2)
	(weather_on_board weather_sensor-pod14 weather_weather-balloon7)
	(weather_on_board weather_sensor-pod15 weather_weather-balloon7)
	(weather_battery_avail weather_weather-balloon7)
	(weather_facing weather_weather-balloon7 weather_Phenomenon105)
	(weather_weather-balloon weather_weather-balloon8)
	(weather_sensor-pod weather_sensor-pod16)
	(weather_supports weather_sensor-pod16 weather_infrared0)
	(weather_supports weather_sensor-pod16 weather_infrared1)
	(weather_supports weather_sensor-pod16 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod16 weather_Star0)
	(weather_sensor-pod weather_sensor-pod17)
	(weather_supports weather_sensor-pod17 weather_spectrograph4)
	(weather_supports weather_sensor-pod17 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod17 weather_Star0)
	(weather_on_board weather_sensor-pod16 weather_weather-balloon8)
	(weather_on_board weather_sensor-pod17 weather_weather-balloon8)
	(weather_battery_avail weather_weather-balloon8)
	(weather_facing weather_weather-balloon8 weather_Planet60)
	(weather_weather-balloon weather_weather-balloon9)
	(weather_sensor-pod weather_sensor-pod18)
	(weather_supports weather_sensor-pod18 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod18 weather_Star2)
	(weather_sensor-pod weather_sensor-pod19)
	(weather_supports weather_sensor-pod19 weather_infrared0)
	(weather_supports weather_sensor-pod19 weather_thermograph2)
	(weather_supports weather_sensor-pod19 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod19 weather_Star0)
	(weather_sensor-pod weather_sensor-pod20)
	(weather_supports weather_sensor-pod20 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod20 weather_GroundStation1)
	(weather_on_board weather_sensor-pod18 weather_weather-balloon9)
	(weather_on_board weather_sensor-pod19 weather_weather-balloon9)
	(weather_on_board weather_sensor-pod20 weather_weather-balloon9)
	(weather_battery_avail weather_weather-balloon9)
	(weather_facing weather_weather-balloon9 weather_Star107)
	(weather_weather-balloon weather_weather-balloon10)
	(weather_sensor-pod weather_sensor-pod21)
	(weather_supports weather_sensor-pod21 weather_spectrograph4)
	(weather_calibration_storm-cell weather_sensor-pod21 weather_Star4)
	(weather_on_board weather_sensor-pod21 weather_weather-balloon10)
	(weather_battery_avail weather_weather-balloon10)
	(weather_facing weather_weather-balloon10 weather_Planet159)
	(weather_weather-balloon weather_weather-balloon11)
	(weather_sensor-pod weather_sensor-pod22)
	(weather_supports weather_sensor-pod22 weather_infrared1)
	(weather_supports weather_sensor-pod22 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod22 weather_Star3)
	(weather_on_board weather_sensor-pod22 weather_weather-balloon11)
	(weather_battery_avail weather_weather-balloon11)
	(weather_facing weather_weather-balloon11 weather_Star12)
	(weather_weather-balloon weather_weather-balloon12)
	(weather_sensor-pod weather_sensor-pod23)
	(weather_supports weather_sensor-pod23 weather_infrared3)
	(weather_supports weather_sensor-pod23 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod23 weather_Star3)
	(weather_sensor-pod weather_sensor-pod24)
	(weather_supports weather_sensor-pod24 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod24 weather_Star0)
	(weather_on_board weather_sensor-pod23 weather_weather-balloon12)
	(weather_on_board weather_sensor-pod24 weather_weather-balloon12)
	(weather_battery_avail weather_weather-balloon12)
	(weather_facing weather_weather-balloon12 weather_Phenomenon57)
	(weather_weather-balloon weather_weather-balloon13)
	(weather_sensor-pod weather_sensor-pod25)
	(weather_supports weather_sensor-pod25 weather_infrared3)
	(weather_supports weather_sensor-pod25 weather_infrared0)
	(weather_supports weather_sensor-pod25 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod25 weather_Star0)
	(weather_sensor-pod weather_sensor-pod26)
	(weather_supports weather_sensor-pod26 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod26 weather_Star3)
	(weather_on_board weather_sensor-pod25 weather_weather-balloon13)
	(weather_on_board weather_sensor-pod26 weather_weather-balloon13)
	(weather_battery_avail weather_weather-balloon13)
	(weather_facing weather_weather-balloon13 weather_Planet84)
	(weather_weather-balloon weather_weather-balloon14)
	(weather_sensor-pod weather_sensor-pod27)
	(weather_supports weather_sensor-pod27 weather_thermograph2)
	(weather_supports weather_sensor-pod27 weather_spectrograph4)
	(weather_supports weather_sensor-pod27 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod27 weather_Star2)
	(weather_sensor-pod weather_sensor-pod28)
	(weather_supports weather_sensor-pod28 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod28 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod29)
	(weather_supports weather_sensor-pod29 weather_thermograph2)
	(weather_supports weather_sensor-pod29 weather_spectrograph4)
	(weather_calibration_storm-cell weather_sensor-pod29 weather_Star3)
	(weather_on_board weather_sensor-pod27 weather_weather-balloon14)
	(weather_on_board weather_sensor-pod28 weather_weather-balloon14)
	(weather_on_board weather_sensor-pod29 weather_weather-balloon14)
	(weather_battery_avail weather_weather-balloon14)
	(weather_facing weather_weather-balloon14 weather_Phenomenon197)
	(weather_spectrum weather_infrared3)
	(weather_spectrum weather_infrared1)
	(weather_spectrum weather_infrared0)
	(weather_spectrum weather_spectrograph4)
	(weather_spectrum weather_thermograph2)
	(weather_wind-sector weather_Star4)
	(weather_wind-sector weather_Star0)
	(weather_wind-sector weather_Star2)
	(weather_wind-sector weather_GroundStation1)
	(weather_wind-sector weather_Star3)
	(weather_wind-sector weather_Planet5)
	(weather_wind-sector weather_Phenomenon6)
	(weather_wind-sector weather_Star7)
	(weather_wind-sector weather_Planet8)
	(weather_wind-sector weather_Star9)
	(weather_wind-sector weather_Planet10)
	(weather_wind-sector weather_Planet11)
	(weather_wind-sector weather_Star12)
	(weather_wind-sector weather_Phenomenon13)
	(weather_wind-sector weather_Star14)
	(weather_wind-sector weather_Star15)
	(weather_wind-sector weather_Planet16)
	(weather_wind-sector weather_Phenomenon17)
	(weather_wind-sector weather_Star18)
	(weather_wind-sector weather_Star19)
	(weather_wind-sector weather_Planet20)
	(weather_wind-sector weather_Phenomenon21)
	(weather_wind-sector weather_Star22)
	(weather_wind-sector weather_Star23)
	(weather_wind-sector weather_Phenomenon24)
	(weather_wind-sector weather_Star25)
	(weather_wind-sector weather_Star26)
	(weather_wind-sector weather_Star27)
	(weather_wind-sector weather_Phenomenon28)
	(weather_wind-sector weather_Star29)
	(weather_wind-sector weather_Planet30)
	(weather_wind-sector weather_Planet31)
	(weather_wind-sector weather_Planet32)
	(weather_wind-sector weather_Star33)
	(weather_wind-sector weather_Star34)
	(weather_wind-sector weather_Star35)
	(weather_wind-sector weather_Star36)
	(weather_wind-sector weather_Phenomenon37)
	(weather_wind-sector weather_Phenomenon38)
	(weather_wind-sector weather_Planet39)
	(weather_wind-sector weather_Planet40)
	(weather_wind-sector weather_Star41)
	(weather_wind-sector weather_Planet42)
	(weather_wind-sector weather_Phenomenon43)
	(weather_wind-sector weather_Phenomenon44)
	(weather_wind-sector weather_Phenomenon45)
	(weather_wind-sector weather_Phenomenon46)
	(weather_wind-sector weather_Planet47)
	(weather_wind-sector weather_Phenomenon48)
	(weather_wind-sector weather_Planet49)
	(weather_wind-sector weather_Phenomenon50)
	(weather_wind-sector weather_Star51)
	(weather_wind-sector weather_Star52)
	(weather_wind-sector weather_Planet53)
	(weather_wind-sector weather_Phenomenon54)
	(weather_wind-sector weather_Star55)
	(weather_wind-sector weather_Phenomenon56)
	(weather_wind-sector weather_Phenomenon57)
	(weather_wind-sector weather_Planet58)
	(weather_wind-sector weather_Planet59)
	(weather_wind-sector weather_Planet60)
	(weather_wind-sector weather_Phenomenon61)
	(weather_wind-sector weather_Planet62)
	(weather_wind-sector weather_Star63)
	(weather_wind-sector weather_Star64)
	(weather_wind-sector weather_Planet65)
	(weather_wind-sector weather_Phenomenon66)
	(weather_wind-sector weather_Star67)
	(weather_wind-sector weather_Star68)
	(weather_wind-sector weather_Star69)
	(weather_wind-sector weather_Star70)
	(weather_wind-sector weather_Star71)
	(weather_wind-sector weather_Planet72)
	(weather_wind-sector weather_Phenomenon73)
	(weather_wind-sector weather_Planet74)
	(weather_wind-sector weather_Star75)
	(weather_wind-sector weather_Star76)
	(weather_wind-sector weather_Planet77)
	(weather_wind-sector weather_Star78)
	(weather_wind-sector weather_Phenomenon79)
	(weather_wind-sector weather_Star80)
	(weather_wind-sector weather_Star81)
	(weather_wind-sector weather_Star82)
	(weather_wind-sector weather_Star83)
	(weather_wind-sector weather_Planet84)
	(weather_wind-sector weather_Star85)
	(weather_wind-sector weather_Planet86)
	(weather_wind-sector weather_Star87)
	(weather_wind-sector weather_Phenomenon88)
	(weather_wind-sector weather_Star89)
	(weather_wind-sector weather_Phenomenon90)
	(weather_wind-sector weather_Planet91)
	(weather_wind-sector weather_Phenomenon92)
	(weather_wind-sector weather_Planet93)
	(weather_wind-sector weather_Phenomenon94)
	(weather_wind-sector weather_Star95)
	(weather_wind-sector weather_Star96)
	(weather_wind-sector weather_Planet97)
	(weather_wind-sector weather_Phenomenon98)
	(weather_wind-sector weather_Phenomenon99)
	(weather_wind-sector weather_Phenomenon100)
	(weather_wind-sector weather_Star101)
	(weather_wind-sector weather_Phenomenon102)
	(weather_wind-sector weather_Planet103)
	(weather_wind-sector weather_Phenomenon104)
	(weather_wind-sector weather_Phenomenon105)
	(weather_wind-sector weather_Phenomenon106)
	(weather_wind-sector weather_Star107)
	(weather_wind-sector weather_Phenomenon108)
	(weather_wind-sector weather_Planet109)
	(weather_wind-sector weather_Star110)
	(weather_wind-sector weather_Phenomenon111)
	(weather_wind-sector weather_Star112)
	(weather_wind-sector weather_Star113)
	(weather_wind-sector weather_Phenomenon114)
	(weather_wind-sector weather_Phenomenon115)
	(weather_wind-sector weather_Star116)
	(weather_wind-sector weather_Star117)
	(weather_wind-sector weather_Star118)
	(weather_wind-sector weather_Phenomenon119)
	(weather_wind-sector weather_Planet120)
	(weather_wind-sector weather_Phenomenon121)
	(weather_wind-sector weather_Phenomenon122)
	(weather_wind-sector weather_Phenomenon123)
	(weather_wind-sector weather_Star124)
	(weather_wind-sector weather_Phenomenon125)
	(weather_wind-sector weather_Phenomenon126)
	(weather_wind-sector weather_Phenomenon127)
	(weather_wind-sector weather_Planet128)
	(weather_wind-sector weather_Planet129)
	(weather_wind-sector weather_Planet130)
	(weather_wind-sector weather_Phenomenon131)
	(weather_wind-sector weather_Planet132)
	(weather_wind-sector weather_Planet133)
	(weather_wind-sector weather_Planet134)
	(weather_wind-sector weather_Planet135)
	(weather_wind-sector weather_Planet136)
	(weather_wind-sector weather_Star137)
	(weather_wind-sector weather_Star138)
	(weather_wind-sector weather_Star139)
	(weather_wind-sector weather_Planet140)
	(weather_wind-sector weather_Planet141)
	(weather_wind-sector weather_Star142)
	(weather_wind-sector weather_Phenomenon143)
	(weather_wind-sector weather_Phenomenon144)
	(weather_wind-sector weather_Planet145)
	(weather_wind-sector weather_Planet146)
	(weather_wind-sector weather_Planet147)
	(weather_wind-sector weather_Phenomenon148)
	(weather_wind-sector weather_Star149)
	(weather_wind-sector weather_Phenomenon150)
	(weather_wind-sector weather_Planet151)
	(weather_wind-sector weather_Phenomenon152)
	(weather_wind-sector weather_Star153)
	(weather_wind-sector weather_Star154)
	(weather_wind-sector weather_Planet155)
	(weather_wind-sector weather_Star156)
	(weather_wind-sector weather_Star157)
	(weather_wind-sector weather_Planet158)
	(weather_wind-sector weather_Planet159)
	(weather_wind-sector weather_Planet160)
	(weather_wind-sector weather_Star161)
	(weather_wind-sector weather_Planet162)
	(weather_wind-sector weather_Planet163)
	(weather_wind-sector weather_Star164)
	(weather_wind-sector weather_Phenomenon165)
	(weather_wind-sector weather_Phenomenon166)
	(weather_wind-sector weather_Star167)
	(weather_wind-sector weather_Star168)
	(weather_wind-sector weather_Star169)
	(weather_wind-sector weather_Star170)
	(weather_wind-sector weather_Planet171)
	(weather_wind-sector weather_Planet172)
	(weather_wind-sector weather_Planet173)
	(weather_wind-sector weather_Phenomenon174)
	(weather_wind-sector weather_Planet175)
	(weather_wind-sector weather_Phenomenon176)
	(weather_wind-sector weather_Phenomenon177)
	(weather_wind-sector weather_Phenomenon178)
	(weather_wind-sector weather_Star179)
	(weather_wind-sector weather_Planet180)
	(weather_wind-sector weather_Planet181)
	(weather_wind-sector weather_Phenomenon182)
	(weather_wind-sector weather_Planet183)
	(weather_wind-sector weather_Planet184)
	(weather_wind-sector weather_Phenomenon185)
	(weather_wind-sector weather_Phenomenon186)
	(weather_wind-sector weather_Phenomenon187)
	(weather_wind-sector weather_Planet188)
	(weather_wind-sector weather_Planet189)
	(weather_wind-sector weather_Planet190)
	(weather_wind-sector weather_Phenomenon191)
	(weather_wind-sector weather_Phenomenon192)
	(weather_wind-sector weather_Star193)
	(weather_wind-sector weather_Planet194)
	(weather_wind-sector weather_Star195)
	(weather_wind-sector weather_Planet196)
	(weather_wind-sector weather_Phenomenon197)
	(weather_wind-sector weather_Phenomenon198)
	(weather_wind-sector weather_Planet199)
	(weather_wind-sector weather_Phenomenon200)
	(weather_wind-sector weather_Phenomenon201)
	(weather_wind-sector weather_Planet202)
	(weather_wind-sector weather_Phenomenon203)
	(weather_wind-sector weather_Star204)
)
(:goal (and
	(weather_facing weather_weather-balloon1 weather_Star68)
	(weather_facing weather_weather-balloon2 weather_Star149)
	(weather_facing weather_weather-balloon9 weather_Phenomenon37)
	(weather_facing weather_weather-balloon13 weather_Phenomenon57)
	(weather_have_image weather_Planet5 weather_infrared0)
	(weather_have_image weather_Phenomenon6 weather_spectrograph4)
	(weather_have_image weather_Star7 weather_infrared0)
	(weather_have_image weather_Planet8 weather_infrared1)
	(weather_have_image weather_Star9 weather_spectrograph4)
	(weather_have_image weather_Planet10 weather_thermograph2)
	(weather_have_image weather_Planet11 weather_infrared3)
	(weather_have_image weather_Phenomenon13 weather_spectrograph4)
	(weather_have_image weather_Star14 weather_thermograph2)
	(weather_have_image weather_Star15 weather_infrared3)
	(weather_have_image weather_Planet16 weather_infrared1)
	(weather_have_image weather_Phenomenon17 weather_spectrograph4)
	(weather_have_image weather_Star18 weather_spectrograph4)
	(weather_have_image weather_Star19 weather_thermograph2)
	(weather_have_image weather_Planet20 weather_thermograph2)
	(weather_have_image weather_Phenomenon21 weather_thermograph2)
	(weather_have_image weather_Star22 weather_infrared1)
	(weather_have_image weather_Star23 weather_spectrograph4)
	(weather_have_image weather_Phenomenon24 weather_infrared0)
	(weather_have_image weather_Star25 weather_infrared3)
	(weather_have_image weather_Star26 weather_infrared0)
	(weather_have_image weather_Star27 weather_infrared1)
	(weather_have_image weather_Phenomenon28 weather_spectrograph4)
	(weather_have_image weather_Star29 weather_infrared1)
	(weather_have_image weather_Planet30 weather_infrared1)
	(weather_have_image weather_Planet31 weather_infrared0)
	(weather_have_image weather_Planet32 weather_thermograph2)
	(weather_have_image weather_Star33 weather_infrared3)
	(weather_have_image weather_Star34 weather_infrared1)
	(weather_have_image weather_Star35 weather_infrared1)
	(weather_have_image weather_Phenomenon37 weather_infrared0)
	(weather_have_image weather_Phenomenon38 weather_thermograph2)
	(weather_have_image weather_Planet39 weather_thermograph2)
	(weather_have_image weather_Planet40 weather_spectrograph4)
	(weather_have_image weather_Star41 weather_infrared0)
	(weather_have_image weather_Planet42 weather_spectrograph4)
	(weather_have_image weather_Phenomenon43 weather_spectrograph4)
	(weather_have_image weather_Phenomenon45 weather_spectrograph4)
	(weather_have_image weather_Phenomenon46 weather_thermograph2)
	(weather_have_image weather_Planet47 weather_infrared0)
	(weather_have_image weather_Phenomenon48 weather_infrared1)
	(weather_have_image weather_Planet49 weather_infrared0)
	(weather_have_image weather_Phenomenon50 weather_infrared0)
	(weather_have_image weather_Star51 weather_infrared1)
	(weather_have_image weather_Star52 weather_infrared3)
	(weather_have_image weather_Planet53 weather_infrared0)
	(weather_have_image weather_Star55 weather_infrared1)
	(weather_have_image weather_Phenomenon56 weather_infrared3)
	(weather_have_image weather_Phenomenon57 weather_spectrograph4)
	(weather_have_image weather_Planet59 weather_infrared0)
	(weather_have_image weather_Planet60 weather_thermograph2)
	(weather_have_image weather_Phenomenon61 weather_infrared0)
	(weather_have_image weather_Planet62 weather_infrared3)
	(weather_have_image weather_Star63 weather_infrared0)
	(weather_have_image weather_Star64 weather_infrared0)
	(weather_have_image weather_Planet65 weather_infrared3)
	(weather_have_image weather_Star67 weather_thermograph2)
	(weather_have_image weather_Star68 weather_infrared1)
	(weather_have_image weather_Star69 weather_spectrograph4)
	(weather_have_image weather_Star70 weather_infrared1)
	(weather_have_image weather_Star71 weather_infrared1)
	(weather_have_image weather_Planet72 weather_spectrograph4)
	(weather_have_image weather_Planet74 weather_infrared1)
	(weather_have_image weather_Star75 weather_infrared0)
	(weather_have_image weather_Star76 weather_infrared0)
	(weather_have_image weather_Planet77 weather_thermograph2)
	(weather_have_image weather_Star78 weather_infrared0)
	(weather_have_image weather_Phenomenon79 weather_infrared3)
	(weather_have_image weather_Star80 weather_infrared0)
	(weather_have_image weather_Star81 weather_infrared0)
	(weather_have_image weather_Star83 weather_infrared0)
	(weather_have_image weather_Planet84 weather_thermograph2)
	(weather_have_image weather_Planet86 weather_infrared1)
	(weather_have_image weather_Star87 weather_infrared3)
	(weather_have_image weather_Phenomenon88 weather_infrared1)
	(weather_have_image weather_Star89 weather_infrared3)
	(weather_have_image weather_Phenomenon90 weather_infrared0)
	(weather_have_image weather_Planet91 weather_spectrograph4)
	(weather_have_image weather_Phenomenon92 weather_spectrograph4)
	(weather_have_image weather_Planet93 weather_infrared1)
	(weather_have_image weather_Phenomenon94 weather_infrared3)
	(weather_have_image weather_Star96 weather_infrared3)
	(weather_have_image weather_Planet97 weather_spectrograph4)
	(weather_have_image weather_Phenomenon98 weather_infrared1)
	(weather_have_image weather_Phenomenon99 weather_infrared3)
	(weather_have_image weather_Phenomenon100 weather_thermograph2)
	(weather_have_image weather_Phenomenon102 weather_spectrograph4)
	(weather_have_image weather_Planet103 weather_infrared3)
	(weather_have_image weather_Phenomenon104 weather_infrared1)
	(weather_have_image weather_Phenomenon106 weather_thermograph2)
	(weather_have_image weather_Phenomenon108 weather_infrared1)
	(weather_have_image weather_Planet109 weather_infrared3)
	(weather_have_image weather_Star110 weather_thermograph2)
	(weather_have_image weather_Phenomenon111 weather_spectrograph4)
	(weather_have_image weather_Star113 weather_spectrograph4)
	(weather_have_image weather_Phenomenon114 weather_infrared0)
	(weather_have_image weather_Phenomenon115 weather_infrared1)
	(weather_have_image weather_Star116 weather_thermograph2)
	(weather_have_image weather_Star117 weather_infrared1)
	(weather_have_image weather_Star118 weather_infrared1)
	(weather_have_image weather_Phenomenon119 weather_infrared1)
	(weather_have_image weather_Planet120 weather_infrared0)
	(weather_have_image weather_Phenomenon121 weather_spectrograph4)
	(weather_have_image weather_Phenomenon122 weather_infrared1)
	(weather_have_image weather_Phenomenon123 weather_infrared1)
	(weather_have_image weather_Star124 weather_infrared3)
	(weather_have_image weather_Phenomenon125 weather_spectrograph4)
	(weather_have_image weather_Phenomenon126 weather_spectrograph4)
	(weather_have_image weather_Phenomenon127 weather_infrared0)
	(weather_have_image weather_Planet128 weather_infrared1)
	(weather_have_image weather_Planet129 weather_thermograph2)
	(weather_have_image weather_Planet130 weather_infrared3)
	(weather_have_image weather_Phenomenon131 weather_infrared3)
	(weather_have_image weather_Planet134 weather_spectrograph4)
	(weather_have_image weather_Planet135 weather_spectrograph4)
	(weather_have_image weather_Planet136 weather_thermograph2)
	(weather_have_image weather_Star137 weather_spectrograph4)
	(weather_have_image weather_Star138 weather_thermograph2)
	(weather_have_image weather_Star139 weather_infrared3)
	(weather_have_image weather_Planet140 weather_infrared0)
	(weather_have_image weather_Planet141 weather_infrared3)
	(weather_have_image weather_Star142 weather_thermograph2)
	(weather_have_image weather_Phenomenon144 weather_infrared0)
	(weather_have_image weather_Planet145 weather_infrared1)
	(weather_have_image weather_Planet146 weather_infrared1)
	(weather_have_image weather_Planet147 weather_infrared3)
	(weather_have_image weather_Star149 weather_infrared3)
	(weather_have_image weather_Phenomenon150 weather_thermograph2)
	(weather_have_image weather_Planet151 weather_infrared0)
	(weather_have_image weather_Phenomenon152 weather_infrared3)
	(weather_have_image weather_Star153 weather_infrared3)
	(weather_have_image weather_Star154 weather_infrared1)
	(weather_have_image weather_Planet155 weather_thermograph2)
	(weather_have_image weather_Star156 weather_infrared0)
	(weather_have_image weather_Star157 weather_thermograph2)
	(weather_have_image weather_Planet158 weather_infrared0)
	(weather_have_image weather_Planet159 weather_thermograph2)
	(weather_have_image weather_Planet160 weather_infrared0)
	(weather_have_image weather_Star161 weather_infrared1)
	(weather_have_image weather_Planet162 weather_thermograph2)
	(weather_have_image weather_Planet163 weather_infrared0)
	(weather_have_image weather_Star164 weather_infrared0)
	(weather_have_image weather_Phenomenon165 weather_infrared3)
	(weather_have_image weather_Phenomenon166 weather_infrared0)
	(weather_have_image weather_Star167 weather_infrared3)
	(weather_have_image weather_Star168 weather_infrared0)
	(weather_have_image weather_Star169 weather_infrared0)
	(weather_have_image weather_Star170 weather_spectrograph4)
	(weather_have_image weather_Planet171 weather_infrared3)
	(weather_have_image weather_Planet172 weather_thermograph2)
	(weather_have_image weather_Phenomenon174 weather_thermograph2)
	(weather_have_image weather_Planet175 weather_thermograph2)
	(weather_have_image weather_Phenomenon176 weather_spectrograph4)
	(weather_have_image weather_Phenomenon177 weather_infrared1)
	(weather_have_image weather_Phenomenon178 weather_infrared1)
	(weather_have_image weather_Star179 weather_spectrograph4)
	(weather_have_image weather_Planet180 weather_spectrograph4)
	(weather_have_image weather_Planet181 weather_spectrograph4)
	(weather_have_image weather_Planet183 weather_infrared1)
	(weather_have_image weather_Planet184 weather_thermograph2)
	(weather_have_image weather_Phenomenon185 weather_infrared1)
	(weather_have_image weather_Phenomenon186 weather_infrared3)
	(weather_have_image weather_Phenomenon187 weather_spectrograph4)
	(weather_have_image weather_Planet188 weather_infrared0)
	(weather_have_image weather_Planet189 weather_thermograph2)
	(weather_have_image weather_Planet190 weather_spectrograph4)
	(weather_have_image weather_Phenomenon191 weather_infrared1)
	(weather_have_image weather_Phenomenon192 weather_infrared1)
	(weather_have_image weather_Star193 weather_infrared3)
	(weather_have_image weather_Planet194 weather_infrared3)
	(weather_have_image weather_Star195 weather_spectrograph4)
	(weather_have_image weather_Planet196 weather_spectrograph4)
	(weather_have_image weather_Phenomenon197 weather_thermograph2)
	(weather_have_image weather_Phenomenon198 weather_infrared1)
	(weather_have_image weather_Planet199 weather_thermograph2)
	(weather_have_image weather_Phenomenon201 weather_spectrograph4)
	(weather_have_image weather_Phenomenon203 weather_infrared0)
	(weather_have_image weather_Star204 weather_thermograph2)
))

)
