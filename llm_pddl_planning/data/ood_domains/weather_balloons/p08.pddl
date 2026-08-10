(define (problem weather_strips-sat-weather_x-1)
(:domain weather_balloons)
(:objects
	weather_weather-balloon0
	weather_sensor-pod0
	weather_weather-balloon1
	weather_sensor-pod1
	weather_sensor-pod2
	weather_sensor-pod3
	weather_weather-balloon2
	weather_sensor-pod4
	weather_weather-balloon3
	weather_sensor-pod5
	weather_sensor-pod6
	weather_sensor-pod7
	weather_weather-balloon4
	weather_sensor-pod8
	weather_sensor-pod9
	weather_sensor-pod10
	weather_weather-balloon5
	weather_sensor-pod11
	weather_sensor-pod12
	weather_sensor-pod13
	weather_weather-balloon6
	weather_sensor-pod14
	weather_sensor-pod15
	weather_sensor-pod16
	weather_weather-balloon7
	weather_sensor-pod17
	weather_sensor-pod18
	weather_sensor-pod19
	weather_weather-balloon8
	weather_sensor-pod20
	weather_sensor-pod21
	weather_sensor-pod22
	weather_weather-balloon9
	weather_sensor-pod23
	weather_image0
	weather_thermograph2
	weather_thermograph1
	weather_spectrograph3
	weather_Star0
	weather_Star3
	weather_Star4
	weather_GroundStation1
	weather_Star2
	weather_Phenomenon5
	weather_Star6
	weather_Star7
	weather_Phenomenon8
	weather_Phenomenon9
	weather_Star10
	weather_Planet11
	weather_Phenomenon12
	weather_Phenomenon13
	weather_Phenomenon14
	weather_Phenomenon15
	weather_Planet16
	weather_Phenomenon17
	weather_Planet18
	weather_Planet19
	weather_Planet20
	weather_Phenomenon21
	weather_Planet22
	weather_Planet23
	weather_Phenomenon24
	weather_Phenomenon25
	weather_Phenomenon26
	weather_Phenomenon27
	weather_Star28
	weather_Star29
	weather_Phenomenon30
	weather_Phenomenon31
	weather_Phenomenon32
	weather_Phenomenon33
	weather_Phenomenon34
	weather_Planet35
	weather_Star36
	weather_Phenomenon37
	weather_Phenomenon38
	weather_Phenomenon39
	weather_Star40
	weather_Star41
	weather_Phenomenon42
	weather_Star43
	weather_Planet44
	weather_Planet45
	weather_Planet46
	weather_Star47
	weather_Star48
	weather_Star49
	weather_Phenomenon50
	weather_Phenomenon51
	weather_Phenomenon52
	weather_Planet53
	weather_Planet54
	weather_Star55
	weather_Planet56
	weather_Phenomenon57
	weather_Phenomenon58
	weather_Planet59
	weather_Phenomenon60
	weather_Star61
	weather_Star62
	weather_Star63
	weather_Planet64
	weather_Planet65
	weather_Star66
	weather_Planet67
	weather_Phenomenon68
	weather_Star69
	weather_Planet70
	weather_Star71
	weather_Phenomenon72
	weather_Planet73
	weather_Star74
	weather_Phenomenon75
	weather_Planet76
	weather_Star77
	weather_Planet78
	weather_Planet79
	weather_Phenomenon80
	weather_Phenomenon81
	weather_Planet82
	weather_Star83
	weather_Phenomenon84
	weather_Planet85
	weather_Planet86
	weather_Phenomenon87
	weather_Planet88
	weather_Planet89
	weather_Star90
	weather_Phenomenon91
	weather_Star92
	weather_Phenomenon93
	weather_Planet94
	weather_Star95
	weather_Planet96
	weather_Phenomenon97
	weather_Planet98
	weather_Phenomenon99
	weather_Planet100
	weather_Star101
	weather_Planet102
	weather_Phenomenon103
	weather_Phenomenon104
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_thermograph1)
	(weather_supports weather_sensor-pod0 weather_thermograph2)
	(weather_supports weather_sensor-pod0 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_Star4)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Planet23)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_image0)
	(weather_supports weather_sensor-pod1 weather_spectrograph3)
	(weather_supports weather_sensor-pod1 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_Star4)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_thermograph2)
	(weather_supports weather_sensor-pod2 weather_thermograph1)
	(weather_supports weather_sensor-pod2 weather_spectrograph3)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_Star3)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_Star0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_GroundStation1)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_thermograph1)
	(weather_supports weather_sensor-pod4 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_Star4)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Planet96)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_spectrograph3)
	(weather_supports weather_sensor-pod5 weather_thermograph2)
	(weather_supports weather_sensor-pod5 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_Star2)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_image0)
	(weather_supports weather_sensor-pod6 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_thermograph2)
	(weather_supports weather_sensor-pod7 weather_thermograph1)
	(weather_supports weather_sensor-pod7 weather_spectrograph3)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_Star2)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Phenomenon84)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_thermograph2)
	(weather_supports weather_sensor-pod8 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_Star2)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_image0)
	(weather_supports weather_sensor-pod9 weather_thermograph2)
	(weather_supports weather_sensor-pod9 weather_spectrograph3)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_Star3)
	(weather_sensor-pod weather_sensor-pod10)
	(weather_supports weather_sensor-pod10 weather_thermograph2)
	(weather_supports weather_sensor-pod10 weather_spectrograph3)
	(weather_supports weather_sensor-pod10 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod10 weather_Star0)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod10 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Phenomenon52)
	(weather_weather-balloon weather_weather-balloon5)
	(weather_sensor-pod weather_sensor-pod11)
	(weather_supports weather_sensor-pod11 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod11 weather_Star0)
	(weather_sensor-pod weather_sensor-pod12)
	(weather_supports weather_sensor-pod12 weather_image0)
	(weather_supports weather_sensor-pod12 weather_thermograph1)
	(weather_supports weather_sensor-pod12 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod12 weather_Star4)
	(weather_sensor-pod weather_sensor-pod13)
	(weather_supports weather_sensor-pod13 weather_spectrograph3)
	(weather_supports weather_sensor-pod13 weather_thermograph1)
	(weather_supports weather_sensor-pod13 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod13 weather_Star2)
	(weather_on_board weather_sensor-pod11 weather_weather-balloon5)
	(weather_on_board weather_sensor-pod12 weather_weather-balloon5)
	(weather_on_board weather_sensor-pod13 weather_weather-balloon5)
	(weather_battery_avail weather_weather-balloon5)
	(weather_facing weather_weather-balloon5 weather_Phenomenon87)
	(weather_weather-balloon weather_weather-balloon6)
	(weather_sensor-pod weather_sensor-pod14)
	(weather_supports weather_sensor-pod14 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod14 weather_Star4)
	(weather_sensor-pod weather_sensor-pod15)
	(weather_supports weather_sensor-pod15 weather_thermograph1)
	(weather_supports weather_sensor-pod15 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod15 weather_Star2)
	(weather_sensor-pod weather_sensor-pod16)
	(weather_supports weather_sensor-pod16 weather_thermograph1)
	(weather_calibration_storm-cell weather_sensor-pod16 weather_GroundStation1)
	(weather_on_board weather_sensor-pod14 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod15 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod16 weather_weather-balloon6)
	(weather_battery_avail weather_weather-balloon6)
	(weather_facing weather_weather-balloon6 weather_Phenomenon51)
	(weather_weather-balloon weather_weather-balloon7)
	(weather_sensor-pod weather_sensor-pod17)
	(weather_supports weather_sensor-pod17 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod17 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod18)
	(weather_supports weather_sensor-pod18 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod18 weather_Star3)
	(weather_sensor-pod weather_sensor-pod19)
	(weather_supports weather_sensor-pod19 weather_image0)
	(weather_supports weather_sensor-pod19 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod19 weather_Star2)
	(weather_on_board weather_sensor-pod17 weather_weather-balloon7)
	(weather_on_board weather_sensor-pod18 weather_weather-balloon7)
	(weather_on_board weather_sensor-pod19 weather_weather-balloon7)
	(weather_battery_avail weather_weather-balloon7)
	(weather_facing weather_weather-balloon7 weather_Phenomenon93)
	(weather_weather-balloon weather_weather-balloon8)
	(weather_sensor-pod weather_sensor-pod20)
	(weather_supports weather_sensor-pod20 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod20 weather_Star4)
	(weather_sensor-pod weather_sensor-pod21)
	(weather_supports weather_sensor-pod21 weather_spectrograph3)
	(weather_supports weather_sensor-pod21 weather_image0)
	(weather_calibration_storm-cell weather_sensor-pod21 weather_Star2)
	(weather_sensor-pod weather_sensor-pod22)
	(weather_supports weather_sensor-pod22 weather_thermograph1)
	(weather_supports weather_sensor-pod22 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod22 weather_GroundStation1)
	(weather_on_board weather_sensor-pod20 weather_weather-balloon8)
	(weather_on_board weather_sensor-pod21 weather_weather-balloon8)
	(weather_on_board weather_sensor-pod22 weather_weather-balloon8)
	(weather_battery_avail weather_weather-balloon8)
	(weather_facing weather_weather-balloon8 weather_Phenomenon17)
	(weather_weather-balloon weather_weather-balloon9)
	(weather_sensor-pod weather_sensor-pod23)
	(weather_supports weather_sensor-pod23 weather_spectrograph3)
	(weather_calibration_storm-cell weather_sensor-pod23 weather_Star2)
	(weather_on_board weather_sensor-pod23 weather_weather-balloon9)
	(weather_battery_avail weather_weather-balloon9)
	(weather_facing weather_weather-balloon9 weather_Phenomenon99)
	(weather_spectrum weather_image0)
	(weather_spectrum weather_thermograph2)
	(weather_spectrum weather_thermograph1)
	(weather_spectrum weather_spectrograph3)
	(weather_wind-sector weather_Star0)
	(weather_wind-sector weather_Star3)
	(weather_wind-sector weather_Star4)
	(weather_wind-sector weather_GroundStation1)
	(weather_wind-sector weather_Star2)
	(weather_wind-sector weather_Phenomenon5)
	(weather_wind-sector weather_Star6)
	(weather_wind-sector weather_Star7)
	(weather_wind-sector weather_Phenomenon8)
	(weather_wind-sector weather_Phenomenon9)
	(weather_wind-sector weather_Star10)
	(weather_wind-sector weather_Planet11)
	(weather_wind-sector weather_Phenomenon12)
	(weather_wind-sector weather_Phenomenon13)
	(weather_wind-sector weather_Phenomenon14)
	(weather_wind-sector weather_Phenomenon15)
	(weather_wind-sector weather_Planet16)
	(weather_wind-sector weather_Phenomenon17)
	(weather_wind-sector weather_Planet18)
	(weather_wind-sector weather_Planet19)
	(weather_wind-sector weather_Planet20)
	(weather_wind-sector weather_Phenomenon21)
	(weather_wind-sector weather_Planet22)
	(weather_wind-sector weather_Planet23)
	(weather_wind-sector weather_Phenomenon24)
	(weather_wind-sector weather_Phenomenon25)
	(weather_wind-sector weather_Phenomenon26)
	(weather_wind-sector weather_Phenomenon27)
	(weather_wind-sector weather_Star28)
	(weather_wind-sector weather_Star29)
	(weather_wind-sector weather_Phenomenon30)
	(weather_wind-sector weather_Phenomenon31)
	(weather_wind-sector weather_Phenomenon32)
	(weather_wind-sector weather_Phenomenon33)
	(weather_wind-sector weather_Phenomenon34)
	(weather_wind-sector weather_Planet35)
	(weather_wind-sector weather_Star36)
	(weather_wind-sector weather_Phenomenon37)
	(weather_wind-sector weather_Phenomenon38)
	(weather_wind-sector weather_Phenomenon39)
	(weather_wind-sector weather_Star40)
	(weather_wind-sector weather_Star41)
	(weather_wind-sector weather_Phenomenon42)
	(weather_wind-sector weather_Star43)
	(weather_wind-sector weather_Planet44)
	(weather_wind-sector weather_Planet45)
	(weather_wind-sector weather_Planet46)
	(weather_wind-sector weather_Star47)
	(weather_wind-sector weather_Star48)
	(weather_wind-sector weather_Star49)
	(weather_wind-sector weather_Phenomenon50)
	(weather_wind-sector weather_Phenomenon51)
	(weather_wind-sector weather_Phenomenon52)
	(weather_wind-sector weather_Planet53)
	(weather_wind-sector weather_Planet54)
	(weather_wind-sector weather_Star55)
	(weather_wind-sector weather_Planet56)
	(weather_wind-sector weather_Phenomenon57)
	(weather_wind-sector weather_Phenomenon58)
	(weather_wind-sector weather_Planet59)
	(weather_wind-sector weather_Phenomenon60)
	(weather_wind-sector weather_Star61)
	(weather_wind-sector weather_Star62)
	(weather_wind-sector weather_Star63)
	(weather_wind-sector weather_Planet64)
	(weather_wind-sector weather_Planet65)
	(weather_wind-sector weather_Star66)
	(weather_wind-sector weather_Planet67)
	(weather_wind-sector weather_Phenomenon68)
	(weather_wind-sector weather_Star69)
	(weather_wind-sector weather_Planet70)
	(weather_wind-sector weather_Star71)
	(weather_wind-sector weather_Phenomenon72)
	(weather_wind-sector weather_Planet73)
	(weather_wind-sector weather_Star74)
	(weather_wind-sector weather_Phenomenon75)
	(weather_wind-sector weather_Planet76)
	(weather_wind-sector weather_Star77)
	(weather_wind-sector weather_Planet78)
	(weather_wind-sector weather_Planet79)
	(weather_wind-sector weather_Phenomenon80)
	(weather_wind-sector weather_Phenomenon81)
	(weather_wind-sector weather_Planet82)
	(weather_wind-sector weather_Star83)
	(weather_wind-sector weather_Phenomenon84)
	(weather_wind-sector weather_Planet85)
	(weather_wind-sector weather_Planet86)
	(weather_wind-sector weather_Phenomenon87)
	(weather_wind-sector weather_Planet88)
	(weather_wind-sector weather_Planet89)
	(weather_wind-sector weather_Star90)
	(weather_wind-sector weather_Phenomenon91)
	(weather_wind-sector weather_Star92)
	(weather_wind-sector weather_Phenomenon93)
	(weather_wind-sector weather_Planet94)
	(weather_wind-sector weather_Star95)
	(weather_wind-sector weather_Planet96)
	(weather_wind-sector weather_Phenomenon97)
	(weather_wind-sector weather_Planet98)
	(weather_wind-sector weather_Phenomenon99)
	(weather_wind-sector weather_Planet100)
	(weather_wind-sector weather_Star101)
	(weather_wind-sector weather_Planet102)
	(weather_wind-sector weather_Phenomenon103)
	(weather_wind-sector weather_Phenomenon104)
)
(:goal (and
	(weather_facing weather_weather-balloon8 weather_Phenomenon57)
	(weather_have_image weather_Phenomenon5 weather_thermograph1)
	(weather_have_image weather_Star6 weather_thermograph1)
	(weather_have_image weather_Star7 weather_spectrograph3)
	(weather_have_image weather_Phenomenon8 weather_image0)
	(weather_have_image weather_Phenomenon9 weather_image0)
	(weather_have_image weather_Star10 weather_spectrograph3)
	(weather_have_image weather_Planet11 weather_thermograph2)
	(weather_have_image weather_Phenomenon12 weather_image0)
	(weather_have_image weather_Phenomenon13 weather_thermograph1)
	(weather_have_image weather_Phenomenon14 weather_thermograph2)
	(weather_have_image weather_Phenomenon15 weather_thermograph1)
	(weather_have_image weather_Planet16 weather_thermograph2)
	(weather_have_image weather_Phenomenon17 weather_thermograph1)
	(weather_have_image weather_Planet18 weather_thermograph1)
	(weather_have_image weather_Planet19 weather_thermograph1)
	(weather_have_image weather_Phenomenon21 weather_image0)
	(weather_have_image weather_Planet22 weather_spectrograph3)
	(weather_have_image weather_Planet23 weather_thermograph2)
	(weather_have_image weather_Phenomenon24 weather_thermograph2)
	(weather_have_image weather_Phenomenon25 weather_thermograph2)
	(weather_have_image weather_Phenomenon26 weather_thermograph2)
	(weather_have_image weather_Phenomenon27 weather_thermograph2)
	(weather_have_image weather_Star28 weather_thermograph2)
	(weather_have_image weather_Phenomenon30 weather_image0)
	(weather_have_image weather_Phenomenon31 weather_image0)
	(weather_have_image weather_Phenomenon32 weather_image0)
	(weather_have_image weather_Phenomenon33 weather_thermograph2)
	(weather_have_image weather_Planet35 weather_thermograph2)
	(weather_have_image weather_Star36 weather_spectrograph3)
	(weather_have_image weather_Phenomenon37 weather_thermograph1)
	(weather_have_image weather_Phenomenon38 weather_thermograph2)
	(weather_have_image weather_Phenomenon39 weather_thermograph2)
	(weather_have_image weather_Star41 weather_thermograph2)
	(weather_have_image weather_Phenomenon42 weather_thermograph2)
	(weather_have_image weather_Star43 weather_thermograph1)
	(weather_have_image weather_Planet44 weather_thermograph2)
	(weather_have_image weather_Planet45 weather_thermograph2)
	(weather_have_image weather_Planet46 weather_thermograph1)
	(weather_have_image weather_Star47 weather_spectrograph3)
	(weather_have_image weather_Star48 weather_spectrograph3)
	(weather_have_image weather_Phenomenon50 weather_spectrograph3)
	(weather_have_image weather_Phenomenon51 weather_image0)
	(weather_have_image weather_Phenomenon52 weather_spectrograph3)
	(weather_have_image weather_Planet53 weather_spectrograph3)
	(weather_have_image weather_Planet54 weather_spectrograph3)
	(weather_have_image weather_Star55 weather_thermograph1)
	(weather_have_image weather_Planet56 weather_thermograph1)
	(weather_have_image weather_Phenomenon57 weather_spectrograph3)
	(weather_have_image weather_Planet59 weather_spectrograph3)
	(weather_have_image weather_Phenomenon60 weather_thermograph2)
	(weather_have_image weather_Star61 weather_thermograph2)
	(weather_have_image weather_Star62 weather_thermograph2)
	(weather_have_image weather_Star63 weather_thermograph2)
	(weather_have_image weather_Planet64 weather_thermograph2)
	(weather_have_image weather_Planet65 weather_spectrograph3)
	(weather_have_image weather_Star66 weather_spectrograph3)
	(weather_have_image weather_Planet67 weather_thermograph2)
	(weather_have_image weather_Phenomenon68 weather_thermograph1)
	(weather_have_image weather_Star69 weather_thermograph2)
	(weather_have_image weather_Planet70 weather_thermograph1)
	(weather_have_image weather_Star71 weather_image0)
	(weather_have_image weather_Phenomenon72 weather_image0)
	(weather_have_image weather_Planet73 weather_thermograph1)
	(weather_have_image weather_Star74 weather_thermograph1)
	(weather_have_image weather_Phenomenon75 weather_thermograph1)
	(weather_have_image weather_Planet76 weather_spectrograph3)
	(weather_have_image weather_Star77 weather_thermograph1)
	(weather_have_image weather_Planet78 weather_image0)
	(weather_have_image weather_Planet79 weather_thermograph2)
	(weather_have_image weather_Phenomenon80 weather_thermograph2)
	(weather_have_image weather_Phenomenon81 weather_thermograph1)
	(weather_have_image weather_Planet82 weather_image0)
	(weather_have_image weather_Star83 weather_spectrograph3)
	(weather_have_image weather_Phenomenon84 weather_thermograph2)
	(weather_have_image weather_Planet85 weather_image0)
	(weather_have_image weather_Planet86 weather_thermograph1)
	(weather_have_image weather_Phenomenon87 weather_spectrograph3)
	(weather_have_image weather_Planet88 weather_image0)
	(weather_have_image weather_Star90 weather_thermograph2)
	(weather_have_image weather_Phenomenon91 weather_spectrograph3)
	(weather_have_image weather_Star92 weather_thermograph1)
	(weather_have_image weather_Phenomenon93 weather_thermograph2)
	(weather_have_image weather_Planet94 weather_thermograph2)
	(weather_have_image weather_Star95 weather_spectrograph3)
	(weather_have_image weather_Planet96 weather_thermograph1)
	(weather_have_image weather_Phenomenon97 weather_spectrograph3)
	(weather_have_image weather_Planet98 weather_spectrograph3)
	(weather_have_image weather_Phenomenon99 weather_thermograph2)
	(weather_have_image weather_Planet100 weather_thermograph1)
	(weather_have_image weather_Star101 weather_image0)
	(weather_have_image weather_Planet102 weather_thermograph2)
	(weather_have_image weather_Phenomenon103 weather_image0)
	(weather_have_image weather_Phenomenon104 weather_thermograph2)
))

)
