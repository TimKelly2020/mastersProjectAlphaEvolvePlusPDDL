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
	weather_weather-balloon4
	weather_sensor-pod6
	weather_sensor-pod7
	weather_weather-balloon5
	weather_sensor-pod8
	weather_sensor-pod9
	weather_sensor-pod10
	weather_weather-balloon6
	weather_sensor-pod11
	weather_sensor-pod12
	weather_weather-balloon7
	weather_sensor-pod13
	weather_weather-balloon8
	weather_sensor-pod14
	weather_weather-balloon9
	weather_sensor-pod15
	weather_sensor-pod16
	weather_weather-balloon10
	weather_sensor-pod17
	weather_sensor-pod18
	weather_sensor-pod19
	weather_weather-balloon11
	weather_sensor-pod20
	weather_sensor-pod21
	weather_sensor-pod22
	weather_weather-balloon12
	weather_sensor-pod23
	weather_weather-balloon13
	weather_sensor-pod24
	weather_sensor-pod25
	weather_sensor-pod26
	weather_weather-balloon14
	weather_sensor-pod27
	weather_image2
	weather_image4
	weather_infrared1
	weather_spectrograph0
	weather_image3
	weather_Star0
	weather_Star2
	weather_GroundStation1
	weather_Star3
	weather_Star4
	weather_Planet5
	weather_Phenomenon6
	weather_Phenomenon7
	weather_Phenomenon8
	weather_Star9
	weather_Planet10
	weather_Planet11
	weather_Phenomenon12
	weather_Phenomenon13
	weather_Star14
	weather_Star15
	weather_Star16
	weather_Planet17
	weather_Star18
	weather_Planet19
	weather_Phenomenon20
	weather_Phenomenon21
	weather_Star22
	weather_Planet23
	weather_Star24
	weather_Star25
	weather_Planet26
	weather_Star27
	weather_Planet28
	weather_Phenomenon29
	weather_Planet30
	weather_Planet31
	weather_Planet32
	weather_Star33
	weather_Star34
	weather_Star35
	weather_Phenomenon36
	weather_Planet37
	weather_Planet38
	weather_Star39
	weather_Planet40
	weather_Phenomenon41
	weather_Planet42
	weather_Star43
	weather_Phenomenon44
	weather_Phenomenon45
	weather_Phenomenon46
	weather_Planet47
	weather_Phenomenon48
	weather_Phenomenon49
	weather_Star50
	weather_Phenomenon51
	weather_Star52
	weather_Star53
	weather_Star54
	weather_Planet55
	weather_Phenomenon56
	weather_Phenomenon57
	weather_Star58
	weather_Star59
	weather_Planet60
	weather_Planet61
	weather_Star62
	weather_Phenomenon63
	weather_Star64
	weather_Star65
	weather_Planet66
	weather_Planet67
	weather_Planet68
	weather_Planet69
	weather_Phenomenon70
	weather_Star71
	weather_Star72
	weather_Planet73
	weather_Star74
	weather_Star75
	weather_Phenomenon76
	weather_Star77
	weather_Star78
	weather_Star79
	weather_Planet80
	weather_Planet81
	weather_Star82
	weather_Star83
	weather_Star84
	weather_Star85
	weather_Star86
	weather_Planet87
	weather_Star88
	weather_Phenomenon89
	weather_Phenomenon90
	weather_Planet91
	weather_Phenomenon92
	weather_Planet93
	weather_Phenomenon94
	weather_Star95
	weather_Star96
	weather_Star97
	weather_Planet98
	weather_Planet99
	weather_Phenomenon100
	weather_Planet101
	weather_Planet102
	weather_Phenomenon103
	weather_Planet104
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_Star2)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_Star0)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_Star2)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Star58)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_Star2)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Planet87)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_Star3)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Phenomenon45)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_GroundStation1)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Planet5)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_Star0)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Planet17)
	(weather_weather-balloon weather_weather-balloon5)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_Star4)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_infrared1)
	(weather_supports weather_sensor-pod9 weather_image2)
	(weather_supports weather_sensor-pod9 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod10)
	(weather_supports weather_sensor-pod10 weather_infrared1)
	(weather_supports weather_sensor-pod10 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod10 weather_Star4)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon5)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon5)
	(weather_on_board weather_sensor-pod10 weather_weather-balloon5)
	(weather_battery_avail weather_weather-balloon5)
	(weather_facing weather_weather-balloon5 weather_Phenomenon36)
	(weather_weather-balloon weather_weather-balloon6)
	(weather_sensor-pod weather_sensor-pod11)
	(weather_supports weather_sensor-pod11 weather_image4)
	(weather_supports weather_sensor-pod11 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod11 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod12)
	(weather_supports weather_sensor-pod12 weather_image3)
	(weather_supports weather_sensor-pod12 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod12 weather_Star0)
	(weather_on_board weather_sensor-pod11 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod12 weather_weather-balloon6)
	(weather_battery_avail weather_weather-balloon6)
	(weather_facing weather_weather-balloon6 weather_Planet98)
	(weather_weather-balloon weather_weather-balloon7)
	(weather_sensor-pod weather_sensor-pod13)
	(weather_supports weather_sensor-pod13 weather_image3)
	(weather_supports weather_sensor-pod13 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod13 weather_Star4)
	(weather_on_board weather_sensor-pod13 weather_weather-balloon7)
	(weather_battery_avail weather_weather-balloon7)
	(weather_facing weather_weather-balloon7 weather_Phenomenon20)
	(weather_weather-balloon weather_weather-balloon8)
	(weather_sensor-pod weather_sensor-pod14)
	(weather_supports weather_sensor-pod14 weather_image4)
	(weather_supports weather_sensor-pod14 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod14 weather_Star3)
	(weather_on_board weather_sensor-pod14 weather_weather-balloon8)
	(weather_battery_avail weather_weather-balloon8)
	(weather_facing weather_weather-balloon8 weather_Planet17)
	(weather_weather-balloon weather_weather-balloon9)
	(weather_sensor-pod weather_sensor-pod15)
	(weather_supports weather_sensor-pod15 weather_infrared1)
	(weather_supports weather_sensor-pod15 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod15 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod16)
	(weather_supports weather_sensor-pod16 weather_spectrograph0)
	(weather_supports weather_sensor-pod16 weather_infrared1)
	(weather_supports weather_sensor-pod16 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod16 weather_GroundStation1)
	(weather_on_board weather_sensor-pod15 weather_weather-balloon9)
	(weather_on_board weather_sensor-pod16 weather_weather-balloon9)
	(weather_battery_avail weather_weather-balloon9)
	(weather_facing weather_weather-balloon9 weather_Phenomenon8)
	(weather_weather-balloon weather_weather-balloon10)
	(weather_sensor-pod weather_sensor-pod17)
	(weather_supports weather_sensor-pod17 weather_image4)
	(weather_supports weather_sensor-pod17 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod17 weather_Star2)
	(weather_sensor-pod weather_sensor-pod18)
	(weather_supports weather_sensor-pod18 weather_infrared1)
	(weather_supports weather_sensor-pod18 weather_image4)
	(weather_supports weather_sensor-pod18 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod18 weather_Star3)
	(weather_sensor-pod weather_sensor-pod19)
	(weather_supports weather_sensor-pod19 weather_image2)
	(weather_supports weather_sensor-pod19 weather_image4)
	(weather_supports weather_sensor-pod19 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod19 weather_Star4)
	(weather_on_board weather_sensor-pod17 weather_weather-balloon10)
	(weather_on_board weather_sensor-pod18 weather_weather-balloon10)
	(weather_on_board weather_sensor-pod19 weather_weather-balloon10)
	(weather_battery_avail weather_weather-balloon10)
	(weather_facing weather_weather-balloon10 weather_Phenomenon45)
	(weather_weather-balloon weather_weather-balloon11)
	(weather_sensor-pod weather_sensor-pod20)
	(weather_supports weather_sensor-pod20 weather_infrared1)
	(weather_supports weather_sensor-pod20 weather_image2)
	(weather_supports weather_sensor-pod20 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod20 weather_Star0)
	(weather_sensor-pod weather_sensor-pod21)
	(weather_supports weather_sensor-pod21 weather_image4)
	(weather_supports weather_sensor-pod21 weather_spectrograph0)
	(weather_supports weather_sensor-pod21 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod21 weather_Star2)
	(weather_sensor-pod weather_sensor-pod22)
	(weather_supports weather_sensor-pod22 weather_spectrograph0)
	(weather_supports weather_sensor-pod22 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod22 weather_GroundStation1)
	(weather_on_board weather_sensor-pod20 weather_weather-balloon11)
	(weather_on_board weather_sensor-pod21 weather_weather-balloon11)
	(weather_on_board weather_sensor-pod22 weather_weather-balloon11)
	(weather_battery_avail weather_weather-balloon11)
	(weather_facing weather_weather-balloon11 weather_Planet60)
	(weather_weather-balloon weather_weather-balloon12)
	(weather_sensor-pod weather_sensor-pod23)
	(weather_supports weather_sensor-pod23 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod23 weather_GroundStation1)
	(weather_on_board weather_sensor-pod23 weather_weather-balloon12)
	(weather_battery_avail weather_weather-balloon12)
	(weather_facing weather_weather-balloon12 weather_Planet47)
	(weather_weather-balloon weather_weather-balloon13)
	(weather_sensor-pod weather_sensor-pod24)
	(weather_supports weather_sensor-pod24 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod24 weather_Star3)
	(weather_sensor-pod weather_sensor-pod25)
	(weather_supports weather_sensor-pod25 weather_infrared1)
	(weather_supports weather_sensor-pod25 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod25 weather_Star4)
	(weather_sensor-pod weather_sensor-pod26)
	(weather_supports weather_sensor-pod26 weather_spectrograph0)
	(weather_supports weather_sensor-pod26 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod26 weather_Star4)
	(weather_on_board weather_sensor-pod24 weather_weather-balloon13)
	(weather_on_board weather_sensor-pod25 weather_weather-balloon13)
	(weather_on_board weather_sensor-pod26 weather_weather-balloon13)
	(weather_battery_avail weather_weather-balloon13)
	(weather_facing weather_weather-balloon13 weather_Star83)
	(weather_weather-balloon weather_weather-balloon14)
	(weather_sensor-pod weather_sensor-pod27)
	(weather_supports weather_sensor-pod27 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod27 weather_Star4)
	(weather_on_board weather_sensor-pod27 weather_weather-balloon14)
	(weather_battery_avail weather_weather-balloon14)
	(weather_facing weather_weather-balloon14 weather_Star9)
	(weather_spectrum weather_image2)
	(weather_spectrum weather_image4)
	(weather_spectrum weather_infrared1)
	(weather_spectrum weather_spectrograph0)
	(weather_spectrum weather_image3)
	(weather_wind-sector weather_Star0)
	(weather_wind-sector weather_Star2)
	(weather_wind-sector weather_GroundStation1)
	(weather_wind-sector weather_Star3)
	(weather_wind-sector weather_Star4)
	(weather_wind-sector weather_Planet5)
	(weather_wind-sector weather_Phenomenon6)
	(weather_wind-sector weather_Phenomenon7)
	(weather_wind-sector weather_Phenomenon8)
	(weather_wind-sector weather_Star9)
	(weather_wind-sector weather_Planet10)
	(weather_wind-sector weather_Planet11)
	(weather_wind-sector weather_Phenomenon12)
	(weather_wind-sector weather_Phenomenon13)
	(weather_wind-sector weather_Star14)
	(weather_wind-sector weather_Star15)
	(weather_wind-sector weather_Star16)
	(weather_wind-sector weather_Planet17)
	(weather_wind-sector weather_Star18)
	(weather_wind-sector weather_Planet19)
	(weather_wind-sector weather_Phenomenon20)
	(weather_wind-sector weather_Phenomenon21)
	(weather_wind-sector weather_Star22)
	(weather_wind-sector weather_Planet23)
	(weather_wind-sector weather_Star24)
	(weather_wind-sector weather_Star25)
	(weather_wind-sector weather_Planet26)
	(weather_wind-sector weather_Star27)
	(weather_wind-sector weather_Planet28)
	(weather_wind-sector weather_Phenomenon29)
	(weather_wind-sector weather_Planet30)
	(weather_wind-sector weather_Planet31)
	(weather_wind-sector weather_Planet32)
	(weather_wind-sector weather_Star33)
	(weather_wind-sector weather_Star34)
	(weather_wind-sector weather_Star35)
	(weather_wind-sector weather_Phenomenon36)
	(weather_wind-sector weather_Planet37)
	(weather_wind-sector weather_Planet38)
	(weather_wind-sector weather_Star39)
	(weather_wind-sector weather_Planet40)
	(weather_wind-sector weather_Phenomenon41)
	(weather_wind-sector weather_Planet42)
	(weather_wind-sector weather_Star43)
	(weather_wind-sector weather_Phenomenon44)
	(weather_wind-sector weather_Phenomenon45)
	(weather_wind-sector weather_Phenomenon46)
	(weather_wind-sector weather_Planet47)
	(weather_wind-sector weather_Phenomenon48)
	(weather_wind-sector weather_Phenomenon49)
	(weather_wind-sector weather_Star50)
	(weather_wind-sector weather_Phenomenon51)
	(weather_wind-sector weather_Star52)
	(weather_wind-sector weather_Star53)
	(weather_wind-sector weather_Star54)
	(weather_wind-sector weather_Planet55)
	(weather_wind-sector weather_Phenomenon56)
	(weather_wind-sector weather_Phenomenon57)
	(weather_wind-sector weather_Star58)
	(weather_wind-sector weather_Star59)
	(weather_wind-sector weather_Planet60)
	(weather_wind-sector weather_Planet61)
	(weather_wind-sector weather_Star62)
	(weather_wind-sector weather_Phenomenon63)
	(weather_wind-sector weather_Star64)
	(weather_wind-sector weather_Star65)
	(weather_wind-sector weather_Planet66)
	(weather_wind-sector weather_Planet67)
	(weather_wind-sector weather_Planet68)
	(weather_wind-sector weather_Planet69)
	(weather_wind-sector weather_Phenomenon70)
	(weather_wind-sector weather_Star71)
	(weather_wind-sector weather_Star72)
	(weather_wind-sector weather_Planet73)
	(weather_wind-sector weather_Star74)
	(weather_wind-sector weather_Star75)
	(weather_wind-sector weather_Phenomenon76)
	(weather_wind-sector weather_Star77)
	(weather_wind-sector weather_Star78)
	(weather_wind-sector weather_Star79)
	(weather_wind-sector weather_Planet80)
	(weather_wind-sector weather_Planet81)
	(weather_wind-sector weather_Star82)
	(weather_wind-sector weather_Star83)
	(weather_wind-sector weather_Star84)
	(weather_wind-sector weather_Star85)
	(weather_wind-sector weather_Star86)
	(weather_wind-sector weather_Planet87)
	(weather_wind-sector weather_Star88)
	(weather_wind-sector weather_Phenomenon89)
	(weather_wind-sector weather_Phenomenon90)
	(weather_wind-sector weather_Planet91)
	(weather_wind-sector weather_Phenomenon92)
	(weather_wind-sector weather_Planet93)
	(weather_wind-sector weather_Phenomenon94)
	(weather_wind-sector weather_Star95)
	(weather_wind-sector weather_Star96)
	(weather_wind-sector weather_Star97)
	(weather_wind-sector weather_Planet98)
	(weather_wind-sector weather_Planet99)
	(weather_wind-sector weather_Phenomenon100)
	(weather_wind-sector weather_Planet101)
	(weather_wind-sector weather_Planet102)
	(weather_wind-sector weather_Phenomenon103)
	(weather_wind-sector weather_Planet104)
)
(:goal (and
	(weather_facing weather_weather-balloon1 weather_Star88)
	(weather_facing weather_weather-balloon3 weather_Planet87)
	(weather_facing weather_weather-balloon4 weather_Star82)
	(weather_facing weather_weather-balloon6 weather_Star24)
	(weather_facing weather_weather-balloon8 weather_Phenomenon48)
	(weather_facing weather_weather-balloon12 weather_Planet67)
	(weather_have_image weather_Planet5 weather_image2)
	(weather_have_image weather_Phenomenon6 weather_image3)
	(weather_have_image weather_Phenomenon7 weather_infrared1)
	(weather_have_image weather_Phenomenon8 weather_image2)
	(weather_have_image weather_Star9 weather_image3)
	(weather_have_image weather_Planet10 weather_image4)
	(weather_have_image weather_Planet11 weather_spectrograph0)
	(weather_have_image weather_Phenomenon12 weather_image3)
	(weather_have_image weather_Phenomenon13 weather_spectrograph0)
	(weather_have_image weather_Star14 weather_image4)
	(weather_have_image weather_Star15 weather_image4)
	(weather_have_image weather_Planet17 weather_image3)
	(weather_have_image weather_Star18 weather_image4)
	(weather_have_image weather_Planet19 weather_image4)
	(weather_have_image weather_Phenomenon20 weather_image2)
	(weather_have_image weather_Phenomenon21 weather_image2)
	(weather_have_image weather_Star22 weather_infrared1)
	(weather_have_image weather_Planet23 weather_infrared1)
	(weather_have_image weather_Star24 weather_spectrograph0)
	(weather_have_image weather_Star25 weather_infrared1)
	(weather_have_image weather_Planet26 weather_image2)
	(weather_have_image weather_Star27 weather_image3)
	(weather_have_image weather_Planet28 weather_image4)
	(weather_have_image weather_Planet30 weather_infrared1)
	(weather_have_image weather_Planet31 weather_infrared1)
	(weather_have_image weather_Planet32 weather_image2)
	(weather_have_image weather_Star33 weather_image4)
	(weather_have_image weather_Star34 weather_image4)
	(weather_have_image weather_Star35 weather_spectrograph0)
	(weather_have_image weather_Phenomenon36 weather_infrared1)
	(weather_have_image weather_Planet38 weather_infrared1)
	(weather_have_image weather_Planet40 weather_image2)
	(weather_have_image weather_Phenomenon41 weather_image3)
	(weather_have_image weather_Planet42 weather_image3)
	(weather_have_image weather_Star43 weather_image2)
	(weather_have_image weather_Phenomenon44 weather_image2)
	(weather_have_image weather_Phenomenon45 weather_image4)
	(weather_have_image weather_Planet47 weather_spectrograph0)
	(weather_have_image weather_Phenomenon48 weather_image4)
	(weather_have_image weather_Phenomenon49 weather_infrared1)
	(weather_have_image weather_Star50 weather_infrared1)
	(weather_have_image weather_Star53 weather_spectrograph0)
	(weather_have_image weather_Star54 weather_image3)
	(weather_have_image weather_Planet55 weather_image4)
	(weather_have_image weather_Phenomenon56 weather_infrared1)
	(weather_have_image weather_Phenomenon57 weather_spectrograph0)
	(weather_have_image weather_Star58 weather_image2)
	(weather_have_image weather_Star59 weather_image4)
	(weather_have_image weather_Planet60 weather_image2)
	(weather_have_image weather_Planet61 weather_image3)
	(weather_have_image weather_Star62 weather_image3)
	(weather_have_image weather_Phenomenon63 weather_infrared1)
	(weather_have_image weather_Star64 weather_spectrograph0)
	(weather_have_image weather_Star65 weather_image2)
	(weather_have_image weather_Planet66 weather_infrared1)
	(weather_have_image weather_Planet68 weather_image4)
	(weather_have_image weather_Planet69 weather_image2)
	(weather_have_image weather_Phenomenon70 weather_image4)
	(weather_have_image weather_Star71 weather_image3)
	(weather_have_image weather_Star72 weather_image2)
	(weather_have_image weather_Planet73 weather_image3)
	(weather_have_image weather_Star74 weather_image2)
	(weather_have_image weather_Star75 weather_infrared1)
	(weather_have_image weather_Phenomenon76 weather_spectrograph0)
	(weather_have_image weather_Star77 weather_image4)
	(weather_have_image weather_Star78 weather_image4)
	(weather_have_image weather_Star79 weather_infrared1)
	(weather_have_image weather_Star82 weather_image3)
	(weather_have_image weather_Star83 weather_image4)
	(weather_have_image weather_Star85 weather_spectrograph0)
	(weather_have_image weather_Star86 weather_infrared1)
	(weather_have_image weather_Planet87 weather_image3)
	(weather_have_image weather_Star88 weather_spectrograph0)
	(weather_have_image weather_Phenomenon89 weather_image2)
	(weather_have_image weather_Phenomenon90 weather_image3)
	(weather_have_image weather_Planet91 weather_image4)
	(weather_have_image weather_Phenomenon92 weather_image4)
	(weather_have_image weather_Planet93 weather_image4)
	(weather_have_image weather_Star95 weather_spectrograph0)
	(weather_have_image weather_Star96 weather_spectrograph0)
	(weather_have_image weather_Star97 weather_spectrograph0)
	(weather_have_image weather_Planet99 weather_image4)
	(weather_have_image weather_Phenomenon100 weather_image3)
	(weather_have_image weather_Planet101 weather_image3)
	(weather_have_image weather_Planet102 weather_image2)
	(weather_have_image weather_Phenomenon103 weather_infrared1)
	(weather_have_image weather_Planet104 weather_infrared1)
))

)
