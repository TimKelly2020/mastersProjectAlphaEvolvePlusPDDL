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
	weather_weather-balloon4
	weather_sensor-pod8
	weather_sensor-pod9
	weather_sensor-pod10
	weather_weather-balloon5
	weather_sensor-pod11
	weather_weather-balloon6
	weather_sensor-pod12
	weather_sensor-pod13
	weather_weather-balloon7
	weather_sensor-pod14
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
	weather_image0
	weather_infrared4
	weather_thermograph1
	weather_spectrograph3
	weather_image2
	weather_GroundStation4
	weather_Star2
	weather_GroundStation0
	weather_Star3
	weather_GroundStation1
	weather_Phenomenon5
	weather_Planet6
	weather_Planet7
	weather_Planet8
	weather_Phenomenon9
	weather_Planet10
	weather_Planet11
	weather_Star12
	weather_Star13
	weather_Star14
	weather_Star15
	weather_Star16
	weather_Phenomenon17
	weather_Phenomenon18
	weather_Planet19
	weather_Star20
	weather_Planet21
	weather_Planet22
	weather_Phenomenon23
	weather_Star24
	weather_Planet25
	weather_Planet26
	weather_Star27
	weather_Phenomenon28
	weather_Planet29
	weather_Phenomenon30
	weather_Planet31
	weather_Star32
	weather_Phenomenon33
	weather_Star34
	weather_Phenomenon35
	weather_Phenomenon36
	weather_Phenomenon37
	weather_Star38
	weather_Phenomenon39
	weather_Planet40
	weather_Planet41
	weather_Star42
	weather_Phenomenon43
	weather_Star44
	weather_Phenomenon45
	weather_Phenomenon46
	weather_Phenomenon47
	weather_Planet48
	weather_Planet49
	weather_Star50
	weather_Phenomenon51
	weather_Star52
	weather_Star53
	weather_Star54
	weather_Phenomenon55
	weather_Star56
	weather_Phenomenon57
	weather_Star58
	weather_Planet59
	weather_Phenomenon60
	weather_Phenomenon61
	weather_Star62
	weather_Phenomenon63
	weather_Planet64
	weather_Phenomenon65
	weather_Planet66
	weather_Planet67
	weather_Phenomenon68
	weather_Planet69
	weather_Phenomenon70
	weather_Planet71
	weather_Planet72
	weather_Phenomenon73
	weather_Phenomenon74
	weather_Planet75
	weather_Star76
	weather_Phenomenon77
	weather_Phenomenon78
	weather_Phenomenon79
	weather_Phenomenon80
	weather_Planet81
	weather_Phenomenon82
	weather_Phenomenon83
	weather_Planet84
	weather_Star85
	weather_Planet86
	weather_Star87
	weather_Star88
	weather_Star89
	weather_Planet90
	weather_Star91
	weather_Planet92
	weather_Star93
	weather_Phenomenon94
	weather_Phenomenon95
	weather_Phenomenon96
	weather_Star97
	weather_Star98
	weather_Star99
	weather_Planet100
	weather_Planet101
	weather_Phenomenon102
	weather_Phenomenon103
	weather_Star104
	weather_Star105
	weather_Planet106
	weather_Star107
	weather_Planet108
	weather_Phenomenon109
	weather_Star110
	weather_Star111
	weather_Planet112
	weather_Phenomenon113
	weather_Phenomenon114
	weather_Star115
	weather_Planet116
	weather_Planet117
	weather_Star118
	weather_Star119
	weather_Planet120
	weather_Phenomenon121
	weather_Phenomenon122
	weather_Phenomenon123
	weather_Phenomenon124
	weather_Phenomenon125
	weather_Phenomenon126
	weather_Phenomenon127
	weather_Planet128
	weather_Planet129
	weather_Planet130
	weather_Planet131
	weather_Phenomenon132
	weather_Star133
	weather_Star134
	weather_Star135
	weather_Phenomenon136
	weather_Planet137
	weather_Star138
	weather_Planet139
	weather_Planet140
	weather_Phenomenon141
	weather_Star142
	weather_Phenomenon143
	weather_Planet144
	weather_Planet145
	weather_Planet146
	weather_Star147
	weather_Planet148
	weather_Planet149
	weather_Planet150
	weather_Planet151
	weather_Planet152
	weather_Planet153
	weather_Star154
	weather_Star155
	weather_Star156
	weather_Planet157
	weather_Star158
	weather_Planet159
	weather_Planet160
	weather_Planet161
	weather_Phenomenon162
	weather_Star163
	weather_Planet164
	weather_Star165
	weather_Star166
	weather_Star167
	weather_Planet168
	weather_Planet169
	weather_Planet170
	weather_Phenomenon171
	weather_Phenomenon172
	weather_Phenomenon173
	weather_Phenomenon174
	weather_Planet175
	weather_Planet176
	weather_Phenomenon177
	weather_Phenomenon178
	weather_Planet179
	weather_Phenomenon180
	weather_Star181
	weather_Planet182
	weather_Star183
	weather_Star184
	weather_Planet185
	weather_Planet186
	weather_Star187
	weather_Planet188
	weather_Star189
	weather_Planet190
	weather_Phenomenon191
	weather_Planet192
	weather_Planet193
	weather_Planet194
	weather_Phenomenon195
	weather_Star196
	weather_Planet197
	weather_Planet198
	weather_Phenomenon199
	weather_Star200
	weather_Planet201
	weather_Planet202
	weather_Phenomenon203
	weather_Star204
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_image0)
	(weather_supports weather_sensor-pod0 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_Star3)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_image2)
	(weather_supports weather_sensor-pod1 weather_spectrograph3)
	(weather_supports weather_sensor-pod1 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_GroundStation4)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_GroundStation0)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Planet128)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_image0)
	(weather_supports weather_sensor-pod3 weather_infrared4)
	(weather_supports weather_sensor-pod3 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_image2)
	(weather_supports weather_sensor-pod4 weather_infrared4)
	(weather_supports weather_sensor-pod4 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_GroundStation0)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Planet149)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_spectrograph3)
	(weather_supports weather_sensor-pod5 weather_thermograph1)
	(weather_supports weather_sensor-pod5 weather_infrared4)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_spectrograph3)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_Star2)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Planet144)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_Star2)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Star105)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_infrared4)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_GroundStation0)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_spectrograph3)
	(weather_supports weather_sensor-pod9 weather_image0)
	(weather_supports weather_sensor-pod9 weather_infrared4)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_GroundStation4)
	(weather_sensor-pod weather_sensor-pod10)
	(weather_supports weather_sensor-pod10 weather_image0)
	(weather_supports weather_sensor-pod10 weather_spectrograph3)
	(weather_supports weather_sensor-pod10 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod10 weather_GroundStation0)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod10 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Planet137)
	(weather_weather-balloon weather_weather-balloon5)
	(weather_sensor-pod weather_sensor-pod11)
	(weather_supports weather_sensor-pod11 weather_spectrograph3)
	(weather_calibration_storm-cell weather_sensor-pod11 weather_Star2)
	(weather_on_board weather_sensor-pod11 weather_weather-balloon5)
	(weather_battery_avail weather_weather-balloon5)
	(weather_facing weather_weather-balloon5 weather_Planet31)
	(weather_weather-balloon weather_weather-balloon6)
	(weather_sensor-pod weather_sensor-pod12)
	(weather_supports weather_sensor-pod12 weather_infrared4)
	(weather_calibration_storm-cell weather_sensor-pod12 weather_GroundStation4)
	(weather_sensor-pod weather_sensor-pod13)
	(weather_supports weather_sensor-pod13 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod13 weather_Star2)
	(weather_on_board weather_sensor-pod12 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod13 weather_weather-balloon6)
	(weather_battery_avail weather_weather-balloon6)
	(weather_facing weather_weather-balloon6 weather_Planet168)
	(weather_weather-balloon weather_weather-balloon7)
	(weather_sensor-pod weather_sensor-pod14)
	(weather_supports weather_sensor-pod14 weather_thermograph1)
	(weather_supports weather_sensor-pod14 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod14 weather_GroundStation0)
	(weather_sensor-pod weather_sensor-pod15)
	(weather_supports weather_sensor-pod15 weather_infrared4)
	(weather_supports weather_sensor-pod15 weather_image2)
	(weather_supports weather_sensor-pod15 weather_spectrograph3)
	(weather_calibration_storm-cell weather_sensor-pod15 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod16)
	(weather_supports weather_sensor-pod16 weather_spectrograph3)
	(weather_supports weather_sensor-pod16 weather_thermograph1)
	(weather_supports weather_sensor-pod16 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod16 weather_GroundStation0)
	(weather_on_board weather_sensor-pod14 weather_weather-balloon7)
	(weather_on_board weather_sensor-pod15 weather_weather-balloon7)
	(weather_on_board weather_sensor-pod16 weather_weather-balloon7)
	(weather_battery_avail weather_weather-balloon7)
	(weather_facing weather_weather-balloon7 weather_Phenomenon79)
	(weather_weather-balloon weather_weather-balloon8)
	(weather_sensor-pod weather_sensor-pod17)
	(weather_supports weather_sensor-pod17 weather_spectrograph3)
	(weather_supports weather_sensor-pod17 weather_image0)
	(weather_supports weather_sensor-pod17 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod17 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod18)
	(weather_supports weather_sensor-pod18 weather_infrared4)
	(weather_supports weather_sensor-pod18 weather_thermograph1)
	(weather_supports weather_sensor-pod18 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod18 weather_GroundStation0)
	(weather_sensor-pod weather_sensor-pod19)
	(weather_supports weather_sensor-pod19 weather_infrared4)
	(weather_supports weather_sensor-pod19 weather_image0)
	(weather_supports weather_sensor-pod19 weather_spectrograph3)
	(weather_calibration_storm-cell weather_sensor-pod19 weather_GroundStation0)
	(weather_on_board weather_sensor-pod17 weather_weather-balloon8)
	(weather_on_board weather_sensor-pod18 weather_weather-balloon8)
	(weather_on_board weather_sensor-pod19 weather_weather-balloon8)
	(weather_battery_avail weather_weather-balloon8)
	(weather_facing weather_weather-balloon8 weather_Planet176)
	(weather_weather-balloon weather_weather-balloon9)
	(weather_sensor-pod weather_sensor-pod20)
	(weather_supports weather_sensor-pod20 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod20 weather_Star3)
	(weather_sensor-pod weather_sensor-pod21)
	(weather_supports weather_sensor-pod21 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod21 weather_Star3)
	(weather_sensor-pod weather_sensor-pod22)
	(weather_supports weather_sensor-pod22 weather_image2)
	(weather_supports weather_sensor-pod22 weather_spectrograph3)
	(weather_calibration_storm-cell weather_sensor-pod22 weather_GroundStation1)
	(weather_on_board weather_sensor-pod20 weather_weather-balloon9)
	(weather_on_board weather_sensor-pod21 weather_weather-balloon9)
	(weather_on_board weather_sensor-pod22 weather_weather-balloon9)
	(weather_battery_avail weather_weather-balloon9)
	(weather_facing weather_weather-balloon9 weather_Planet116)
	(weather_spectrum weather_image0)
	(weather_spectrum weather_infrared4)
	(weather_spectrum weather_thermograph1)
	(weather_spectrum weather_spectrograph3)
	(weather_spectrum weather_image2)
	(weather_wind-sector weather_GroundStation4)
	(weather_wind-sector weather_Star2)
	(weather_wind-sector weather_GroundStation0)
	(weather_wind-sector weather_Star3)
	(weather_wind-sector weather_GroundStation1)
	(weather_wind-sector weather_Phenomenon5)
	(weather_wind-sector weather_Planet6)
	(weather_wind-sector weather_Planet7)
	(weather_wind-sector weather_Planet8)
	(weather_wind-sector weather_Phenomenon9)
	(weather_wind-sector weather_Planet10)
	(weather_wind-sector weather_Planet11)
	(weather_wind-sector weather_Star12)
	(weather_wind-sector weather_Star13)
	(weather_wind-sector weather_Star14)
	(weather_wind-sector weather_Star15)
	(weather_wind-sector weather_Star16)
	(weather_wind-sector weather_Phenomenon17)
	(weather_wind-sector weather_Phenomenon18)
	(weather_wind-sector weather_Planet19)
	(weather_wind-sector weather_Star20)
	(weather_wind-sector weather_Planet21)
	(weather_wind-sector weather_Planet22)
	(weather_wind-sector weather_Phenomenon23)
	(weather_wind-sector weather_Star24)
	(weather_wind-sector weather_Planet25)
	(weather_wind-sector weather_Planet26)
	(weather_wind-sector weather_Star27)
	(weather_wind-sector weather_Phenomenon28)
	(weather_wind-sector weather_Planet29)
	(weather_wind-sector weather_Phenomenon30)
	(weather_wind-sector weather_Planet31)
	(weather_wind-sector weather_Star32)
	(weather_wind-sector weather_Phenomenon33)
	(weather_wind-sector weather_Star34)
	(weather_wind-sector weather_Phenomenon35)
	(weather_wind-sector weather_Phenomenon36)
	(weather_wind-sector weather_Phenomenon37)
	(weather_wind-sector weather_Star38)
	(weather_wind-sector weather_Phenomenon39)
	(weather_wind-sector weather_Planet40)
	(weather_wind-sector weather_Planet41)
	(weather_wind-sector weather_Star42)
	(weather_wind-sector weather_Phenomenon43)
	(weather_wind-sector weather_Star44)
	(weather_wind-sector weather_Phenomenon45)
	(weather_wind-sector weather_Phenomenon46)
	(weather_wind-sector weather_Phenomenon47)
	(weather_wind-sector weather_Planet48)
	(weather_wind-sector weather_Planet49)
	(weather_wind-sector weather_Star50)
	(weather_wind-sector weather_Phenomenon51)
	(weather_wind-sector weather_Star52)
	(weather_wind-sector weather_Star53)
	(weather_wind-sector weather_Star54)
	(weather_wind-sector weather_Phenomenon55)
	(weather_wind-sector weather_Star56)
	(weather_wind-sector weather_Phenomenon57)
	(weather_wind-sector weather_Star58)
	(weather_wind-sector weather_Planet59)
	(weather_wind-sector weather_Phenomenon60)
	(weather_wind-sector weather_Phenomenon61)
	(weather_wind-sector weather_Star62)
	(weather_wind-sector weather_Phenomenon63)
	(weather_wind-sector weather_Planet64)
	(weather_wind-sector weather_Phenomenon65)
	(weather_wind-sector weather_Planet66)
	(weather_wind-sector weather_Planet67)
	(weather_wind-sector weather_Phenomenon68)
	(weather_wind-sector weather_Planet69)
	(weather_wind-sector weather_Phenomenon70)
	(weather_wind-sector weather_Planet71)
	(weather_wind-sector weather_Planet72)
	(weather_wind-sector weather_Phenomenon73)
	(weather_wind-sector weather_Phenomenon74)
	(weather_wind-sector weather_Planet75)
	(weather_wind-sector weather_Star76)
	(weather_wind-sector weather_Phenomenon77)
	(weather_wind-sector weather_Phenomenon78)
	(weather_wind-sector weather_Phenomenon79)
	(weather_wind-sector weather_Phenomenon80)
	(weather_wind-sector weather_Planet81)
	(weather_wind-sector weather_Phenomenon82)
	(weather_wind-sector weather_Phenomenon83)
	(weather_wind-sector weather_Planet84)
	(weather_wind-sector weather_Star85)
	(weather_wind-sector weather_Planet86)
	(weather_wind-sector weather_Star87)
	(weather_wind-sector weather_Star88)
	(weather_wind-sector weather_Star89)
	(weather_wind-sector weather_Planet90)
	(weather_wind-sector weather_Star91)
	(weather_wind-sector weather_Planet92)
	(weather_wind-sector weather_Star93)
	(weather_wind-sector weather_Phenomenon94)
	(weather_wind-sector weather_Phenomenon95)
	(weather_wind-sector weather_Phenomenon96)
	(weather_wind-sector weather_Star97)
	(weather_wind-sector weather_Star98)
	(weather_wind-sector weather_Star99)
	(weather_wind-sector weather_Planet100)
	(weather_wind-sector weather_Planet101)
	(weather_wind-sector weather_Phenomenon102)
	(weather_wind-sector weather_Phenomenon103)
	(weather_wind-sector weather_Star104)
	(weather_wind-sector weather_Star105)
	(weather_wind-sector weather_Planet106)
	(weather_wind-sector weather_Star107)
	(weather_wind-sector weather_Planet108)
	(weather_wind-sector weather_Phenomenon109)
	(weather_wind-sector weather_Star110)
	(weather_wind-sector weather_Star111)
	(weather_wind-sector weather_Planet112)
	(weather_wind-sector weather_Phenomenon113)
	(weather_wind-sector weather_Phenomenon114)
	(weather_wind-sector weather_Star115)
	(weather_wind-sector weather_Planet116)
	(weather_wind-sector weather_Planet117)
	(weather_wind-sector weather_Star118)
	(weather_wind-sector weather_Star119)
	(weather_wind-sector weather_Planet120)
	(weather_wind-sector weather_Phenomenon121)
	(weather_wind-sector weather_Phenomenon122)
	(weather_wind-sector weather_Phenomenon123)
	(weather_wind-sector weather_Phenomenon124)
	(weather_wind-sector weather_Phenomenon125)
	(weather_wind-sector weather_Phenomenon126)
	(weather_wind-sector weather_Phenomenon127)
	(weather_wind-sector weather_Planet128)
	(weather_wind-sector weather_Planet129)
	(weather_wind-sector weather_Planet130)
	(weather_wind-sector weather_Planet131)
	(weather_wind-sector weather_Phenomenon132)
	(weather_wind-sector weather_Star133)
	(weather_wind-sector weather_Star134)
	(weather_wind-sector weather_Star135)
	(weather_wind-sector weather_Phenomenon136)
	(weather_wind-sector weather_Planet137)
	(weather_wind-sector weather_Star138)
	(weather_wind-sector weather_Planet139)
	(weather_wind-sector weather_Planet140)
	(weather_wind-sector weather_Phenomenon141)
	(weather_wind-sector weather_Star142)
	(weather_wind-sector weather_Phenomenon143)
	(weather_wind-sector weather_Planet144)
	(weather_wind-sector weather_Planet145)
	(weather_wind-sector weather_Planet146)
	(weather_wind-sector weather_Star147)
	(weather_wind-sector weather_Planet148)
	(weather_wind-sector weather_Planet149)
	(weather_wind-sector weather_Planet150)
	(weather_wind-sector weather_Planet151)
	(weather_wind-sector weather_Planet152)
	(weather_wind-sector weather_Planet153)
	(weather_wind-sector weather_Star154)
	(weather_wind-sector weather_Star155)
	(weather_wind-sector weather_Star156)
	(weather_wind-sector weather_Planet157)
	(weather_wind-sector weather_Star158)
	(weather_wind-sector weather_Planet159)
	(weather_wind-sector weather_Planet160)
	(weather_wind-sector weather_Planet161)
	(weather_wind-sector weather_Phenomenon162)
	(weather_wind-sector weather_Star163)
	(weather_wind-sector weather_Planet164)
	(weather_wind-sector weather_Star165)
	(weather_wind-sector weather_Star166)
	(weather_wind-sector weather_Star167)
	(weather_wind-sector weather_Planet168)
	(weather_wind-sector weather_Planet169)
	(weather_wind-sector weather_Planet170)
	(weather_wind-sector weather_Phenomenon171)
	(weather_wind-sector weather_Phenomenon172)
	(weather_wind-sector weather_Phenomenon173)
	(weather_wind-sector weather_Phenomenon174)
	(weather_wind-sector weather_Planet175)
	(weather_wind-sector weather_Planet176)
	(weather_wind-sector weather_Phenomenon177)
	(weather_wind-sector weather_Phenomenon178)
	(weather_wind-sector weather_Planet179)
	(weather_wind-sector weather_Phenomenon180)
	(weather_wind-sector weather_Star181)
	(weather_wind-sector weather_Planet182)
	(weather_wind-sector weather_Star183)
	(weather_wind-sector weather_Star184)
	(weather_wind-sector weather_Planet185)
	(weather_wind-sector weather_Planet186)
	(weather_wind-sector weather_Star187)
	(weather_wind-sector weather_Planet188)
	(weather_wind-sector weather_Star189)
	(weather_wind-sector weather_Planet190)
	(weather_wind-sector weather_Phenomenon191)
	(weather_wind-sector weather_Planet192)
	(weather_wind-sector weather_Planet193)
	(weather_wind-sector weather_Planet194)
	(weather_wind-sector weather_Phenomenon195)
	(weather_wind-sector weather_Star196)
	(weather_wind-sector weather_Planet197)
	(weather_wind-sector weather_Planet198)
	(weather_wind-sector weather_Phenomenon199)
	(weather_wind-sector weather_Star200)
	(weather_wind-sector weather_Planet201)
	(weather_wind-sector weather_Planet202)
	(weather_wind-sector weather_Phenomenon203)
	(weather_wind-sector weather_Star204)
)
(:goal (and
	(weather_facing weather_weather-balloon1 weather_Star142)
	(weather_facing weather_weather-balloon4 weather_Phenomenon78)
	(weather_facing weather_weather-balloon7 weather_Planet26)
	(weather_have_image weather_Phenomenon5 weather_thermograph1)
	(weather_have_image weather_Planet6 weather_infrared4)
	(weather_have_image weather_Planet7 weather_image0)
	(weather_have_image weather_Planet8 weather_thermograph1)
	(weather_have_image weather_Phenomenon9 weather_image2)
	(weather_have_image weather_Planet10 weather_image0)
	(weather_have_image weather_Planet11 weather_infrared4)
	(weather_have_image weather_Star12 weather_image0)
	(weather_have_image weather_Star13 weather_image0)
	(weather_have_image weather_Star14 weather_thermograph1)
	(weather_have_image weather_Star15 weather_image0)
	(weather_have_image weather_Star16 weather_thermograph1)
	(weather_have_image weather_Phenomenon17 weather_infrared4)
	(weather_have_image weather_Phenomenon18 weather_spectrograph3)
	(weather_have_image weather_Star20 weather_image0)
	(weather_have_image weather_Planet21 weather_thermograph1)
	(weather_have_image weather_Planet22 weather_image2)
	(weather_have_image weather_Phenomenon23 weather_image0)
	(weather_have_image weather_Star24 weather_infrared4)
	(weather_have_image weather_Planet26 weather_infrared4)
	(weather_have_image weather_Star27 weather_image2)
	(weather_have_image weather_Phenomenon28 weather_image2)
	(weather_have_image weather_Planet29 weather_image0)
	(weather_have_image weather_Planet31 weather_spectrograph3)
	(weather_have_image weather_Star32 weather_image0)
	(weather_have_image weather_Phenomenon33 weather_spectrograph3)
	(weather_have_image weather_Star34 weather_image0)
	(weather_have_image weather_Phenomenon35 weather_image2)
	(weather_have_image weather_Phenomenon36 weather_infrared4)
	(weather_have_image weather_Phenomenon37 weather_image2)
	(weather_have_image weather_Star38 weather_thermograph1)
	(weather_have_image weather_Phenomenon39 weather_image2)
	(weather_have_image weather_Planet40 weather_image0)
	(weather_have_image weather_Planet41 weather_thermograph1)
	(weather_have_image weather_Star42 weather_infrared4)
	(weather_have_image weather_Star44 weather_thermograph1)
	(weather_have_image weather_Phenomenon45 weather_thermograph1)
	(weather_have_image weather_Phenomenon46 weather_image0)
	(weather_have_image weather_Planet48 weather_spectrograph3)
	(weather_have_image weather_Planet49 weather_thermograph1)
	(weather_have_image weather_Phenomenon51 weather_infrared4)
	(weather_have_image weather_Star52 weather_infrared4)
	(weather_have_image weather_Star53 weather_image0)
	(weather_have_image weather_Star54 weather_spectrograph3)
	(weather_have_image weather_Phenomenon55 weather_image0)
	(weather_have_image weather_Star56 weather_infrared4)
	(weather_have_image weather_Phenomenon57 weather_thermograph1)
	(weather_have_image weather_Star58 weather_thermograph1)
	(weather_have_image weather_Planet59 weather_infrared4)
	(weather_have_image weather_Phenomenon60 weather_infrared4)
	(weather_have_image weather_Phenomenon61 weather_infrared4)
	(weather_have_image weather_Star62 weather_infrared4)
	(weather_have_image weather_Phenomenon63 weather_infrared4)
	(weather_have_image weather_Planet64 weather_image2)
	(weather_have_image weather_Phenomenon65 weather_spectrograph3)
	(weather_have_image weather_Planet67 weather_image2)
	(weather_have_image weather_Phenomenon68 weather_spectrograph3)
	(weather_have_image weather_Phenomenon70 weather_spectrograph3)
	(weather_have_image weather_Planet72 weather_image2)
	(weather_have_image weather_Phenomenon73 weather_image2)
	(weather_have_image weather_Phenomenon74 weather_spectrograph3)
	(weather_have_image weather_Planet75 weather_infrared4)
	(weather_have_image weather_Phenomenon77 weather_image2)
	(weather_have_image weather_Phenomenon78 weather_image0)
	(weather_have_image weather_Phenomenon79 weather_spectrograph3)
	(weather_have_image weather_Phenomenon80 weather_infrared4)
	(weather_have_image weather_Planet81 weather_infrared4)
	(weather_have_image weather_Phenomenon82 weather_infrared4)
	(weather_have_image weather_Phenomenon83 weather_spectrograph3)
	(weather_have_image weather_Planet84 weather_image0)
	(weather_have_image weather_Star85 weather_infrared4)
	(weather_have_image weather_Planet86 weather_thermograph1)
	(weather_have_image weather_Star87 weather_image2)
	(weather_have_image weather_Star88 weather_image0)
	(weather_have_image weather_Star89 weather_infrared4)
	(weather_have_image weather_Planet90 weather_image0)
	(weather_have_image weather_Planet92 weather_image2)
	(weather_have_image weather_Star93 weather_thermograph1)
	(weather_have_image weather_Phenomenon94 weather_image0)
	(weather_have_image weather_Phenomenon96 weather_image0)
	(weather_have_image weather_Star97 weather_infrared4)
	(weather_have_image weather_Star98 weather_image0)
	(weather_have_image weather_Star99 weather_infrared4)
	(weather_have_image weather_Planet100 weather_spectrograph3)
	(weather_have_image weather_Planet101 weather_image0)
	(weather_have_image weather_Phenomenon102 weather_spectrograph3)
	(weather_have_image weather_Phenomenon103 weather_thermograph1)
	(weather_have_image weather_Star104 weather_spectrograph3)
	(weather_have_image weather_Star105 weather_image0)
	(weather_have_image weather_Planet106 weather_thermograph1)
	(weather_have_image weather_Star107 weather_image0)
	(weather_have_image weather_Planet108 weather_image2)
	(weather_have_image weather_Phenomenon109 weather_image0)
	(weather_have_image weather_Star110 weather_infrared4)
	(weather_have_image weather_Star111 weather_spectrograph3)
	(weather_have_image weather_Planet112 weather_spectrograph3)
	(weather_have_image weather_Phenomenon113 weather_infrared4)
	(weather_have_image weather_Star115 weather_spectrograph3)
	(weather_have_image weather_Planet116 weather_thermograph1)
	(weather_have_image weather_Planet117 weather_image2)
	(weather_have_image weather_Star118 weather_spectrograph3)
	(weather_have_image weather_Star119 weather_infrared4)
	(weather_have_image weather_Planet120 weather_spectrograph3)
	(weather_have_image weather_Phenomenon121 weather_image0)
	(weather_have_image weather_Phenomenon122 weather_image2)
	(weather_have_image weather_Phenomenon124 weather_image2)
	(weather_have_image weather_Phenomenon125 weather_image0)
	(weather_have_image weather_Phenomenon126 weather_infrared4)
	(weather_have_image weather_Planet128 weather_image0)
	(weather_have_image weather_Planet129 weather_image2)
	(weather_have_image weather_Planet130 weather_thermograph1)
	(weather_have_image weather_Planet131 weather_image2)
	(weather_have_image weather_Phenomenon132 weather_spectrograph3)
	(weather_have_image weather_Star133 weather_spectrograph3)
	(weather_have_image weather_Star134 weather_infrared4)
	(weather_have_image weather_Star135 weather_image2)
	(weather_have_image weather_Phenomenon136 weather_image2)
	(weather_have_image weather_Planet137 weather_infrared4)
	(weather_have_image weather_Star138 weather_image2)
	(weather_have_image weather_Planet139 weather_spectrograph3)
	(weather_have_image weather_Phenomenon141 weather_thermograph1)
	(weather_have_image weather_Star142 weather_thermograph1)
	(weather_have_image weather_Phenomenon143 weather_image2)
	(weather_have_image weather_Planet144 weather_infrared4)
	(weather_have_image weather_Planet145 weather_image0)
	(weather_have_image weather_Planet146 weather_thermograph1)
	(weather_have_image weather_Star147 weather_image0)
	(weather_have_image weather_Planet148 weather_infrared4)
	(weather_have_image weather_Planet150 weather_thermograph1)
	(weather_have_image weather_Planet151 weather_image0)
	(weather_have_image weather_Planet152 weather_spectrograph3)
	(weather_have_image weather_Planet153 weather_spectrograph3)
	(weather_have_image weather_Star154 weather_thermograph1)
	(weather_have_image weather_Star155 weather_image2)
	(weather_have_image weather_Star156 weather_image0)
	(weather_have_image weather_Planet157 weather_image2)
	(weather_have_image weather_Star158 weather_image0)
	(weather_have_image weather_Planet159 weather_image0)
	(weather_have_image weather_Planet160 weather_spectrograph3)
	(weather_have_image weather_Planet161 weather_thermograph1)
	(weather_have_image weather_Phenomenon162 weather_spectrograph3)
	(weather_have_image weather_Star163 weather_image2)
	(weather_have_image weather_Star166 weather_image0)
	(weather_have_image weather_Planet168 weather_spectrograph3)
	(weather_have_image weather_Planet169 weather_image2)
	(weather_have_image weather_Planet170 weather_infrared4)
	(weather_have_image weather_Phenomenon171 weather_thermograph1)
	(weather_have_image weather_Phenomenon172 weather_image0)
	(weather_have_image weather_Phenomenon173 weather_image2)
	(weather_have_image weather_Phenomenon174 weather_thermograph1)
	(weather_have_image weather_Planet175 weather_image2)
	(weather_have_image weather_Planet176 weather_spectrograph3)
	(weather_have_image weather_Phenomenon177 weather_infrared4)
	(weather_have_image weather_Phenomenon178 weather_thermograph1)
	(weather_have_image weather_Planet179 weather_infrared4)
	(weather_have_image weather_Star181 weather_thermograph1)
	(weather_have_image weather_Planet182 weather_infrared4)
	(weather_have_image weather_Star183 weather_thermograph1)
	(weather_have_image weather_Planet185 weather_image0)
	(weather_have_image weather_Planet186 weather_image2)
	(weather_have_image weather_Planet188 weather_image0)
	(weather_have_image weather_Star189 weather_thermograph1)
	(weather_have_image weather_Planet190 weather_image0)
	(weather_have_image weather_Phenomenon191 weather_image0)
	(weather_have_image weather_Planet192 weather_image0)
	(weather_have_image weather_Planet193 weather_thermograph1)
	(weather_have_image weather_Planet194 weather_thermograph1)
	(weather_have_image weather_Phenomenon195 weather_spectrograph3)
	(weather_have_image weather_Star196 weather_infrared4)
	(weather_have_image weather_Planet198 weather_infrared4)
	(weather_have_image weather_Phenomenon199 weather_image2)
	(weather_have_image weather_Star200 weather_image2)
	(weather_have_image weather_Planet202 weather_image2)
	(weather_have_image weather_Phenomenon203 weather_thermograph1)
	(weather_have_image weather_Star204 weather_infrared4)
))

)
