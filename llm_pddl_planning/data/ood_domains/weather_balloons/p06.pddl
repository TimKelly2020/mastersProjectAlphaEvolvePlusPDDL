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
	weather_sensor-pod6
	weather_weather-balloon3
	weather_sensor-pod7
	weather_sensor-pod8
	weather_sensor-pod9
	weather_weather-balloon4
	weather_sensor-pod10
	weather_sensor-pod11
	weather_sensor-pod12
	weather_weather-balloon5
	weather_sensor-pod13
	weather_weather-balloon6
	weather_sensor-pod14
	weather_sensor-pod15
	weather_sensor-pod16
	weather_weather-balloon7
	weather_sensor-pod17
	weather_sensor-pod18
	weather_sensor-pod19
	weather_infrared3
	weather_infrared1
	weather_thermograph2
	weather_spectrograph0
	weather_Star0
	weather_Star1
	weather_GroundStation3
	weather_Star2
	weather_Planet4
	weather_Planet5
	weather_Star6
	weather_Star7
	weather_Phenomenon8
	weather_Star9
	weather_Star10
	weather_Planet11
	weather_Phenomenon12
	weather_Phenomenon13
	weather_Phenomenon14
	weather_Star15
	weather_Phenomenon16
	weather_Planet17
	weather_Planet18
	weather_Star19
	weather_Planet20
	weather_Planet21
	weather_Planet22
	weather_Star23
	weather_Phenomenon24
	weather_Planet25
	weather_Star26
	weather_Star27
	weather_Phenomenon28
	weather_Star29
	weather_Phenomenon30
	weather_Star31
	weather_Star32
	weather_Star33
	weather_Planet34
	weather_Phenomenon35
	weather_Planet36
	weather_Star37
	weather_Planet38
	weather_Star39
	weather_Star40
	weather_Planet41
	weather_Phenomenon42
	weather_Star43
	weather_Planet44
	weather_Phenomenon45
	weather_Phenomenon46
	weather_Star47
	weather_Star48
	weather_Phenomenon49
	weather_Star50
	weather_Phenomenon51
	weather_Planet52
	weather_Planet53
	weather_Planet54
	weather_Star55
	weather_Star56
	weather_Planet57
	weather_Planet58
	weather_Planet59
	weather_Planet60
	weather_Planet61
	weather_Phenomenon62
	weather_Phenomenon63
	weather_Phenomenon64
	weather_Planet65
	weather_Phenomenon66
	weather_Phenomenon67
	weather_Phenomenon68
	weather_Planet69
	weather_Planet70
	weather_Phenomenon71
	weather_Planet72
	weather_Phenomenon73
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_infrared1)
	(weather_supports weather_sensor-pod0 weather_infrared3)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_Star0)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_Star0)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Star33)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_infrared1)
	(weather_supports weather_sensor-pod2 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_Star2)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_infrared1)
	(weather_supports weather_sensor-pod3 weather_spectrograph0)
	(weather_supports weather_sensor-pod3 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_Star2)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Phenomenon13)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_thermograph2)
	(weather_supports weather_sensor-pod4 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_GroundStation3)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_Star0)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_infrared1)
	(weather_supports weather_sensor-pod6 weather_infrared3)
	(weather_supports weather_sensor-pod6 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_Star1)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Star31)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_infrared3)
	(weather_supports weather_sensor-pod7 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_Star1)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_spectrograph0)
	(weather_supports weather_sensor-pod8 weather_infrared1)
	(weather_supports weather_sensor-pod8 weather_infrared3)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_Star2)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_infrared1)
	(weather_supports weather_sensor-pod9 weather_infrared3)
	(weather_supports weather_sensor-pod9 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_Star1)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Phenomenon13)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod10)
	(weather_supports weather_sensor-pod10 weather_thermograph2)
	(weather_supports weather_sensor-pod10 weather_spectrograph0)
	(weather_calibration_storm-cell weather_sensor-pod10 weather_Star2)
	(weather_sensor-pod weather_sensor-pod11)
	(weather_supports weather_sensor-pod11 weather_thermograph2)
	(weather_supports weather_sensor-pod11 weather_infrared1)
	(weather_supports weather_sensor-pod11 weather_infrared3)
	(weather_calibration_storm-cell weather_sensor-pod11 weather_Star1)
	(weather_sensor-pod weather_sensor-pod12)
	(weather_supports weather_sensor-pod12 weather_spectrograph0)
	(weather_supports weather_sensor-pod12 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod12 weather_GroundStation3)
	(weather_on_board weather_sensor-pod10 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod11 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod12 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Planet38)
	(weather_weather-balloon weather_weather-balloon5)
	(weather_sensor-pod weather_sensor-pod13)
	(weather_supports weather_sensor-pod13 weather_spectrograph0)
	(weather_supports weather_sensor-pod13 weather_infrared1)
	(weather_supports weather_sensor-pod13 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod13 weather_GroundStation3)
	(weather_on_board weather_sensor-pod13 weather_weather-balloon5)
	(weather_battery_avail weather_weather-balloon5)
	(weather_facing weather_weather-balloon5 weather_Planet65)
	(weather_weather-balloon weather_weather-balloon6)
	(weather_sensor-pod weather_sensor-pod14)
	(weather_supports weather_sensor-pod14 weather_infrared3)
	(weather_supports weather_sensor-pod14 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod14 weather_Star1)
	(weather_sensor-pod weather_sensor-pod15)
	(weather_supports weather_sensor-pod15 weather_infrared3)
	(weather_calibration_storm-cell weather_sensor-pod15 weather_GroundStation3)
	(weather_sensor-pod weather_sensor-pod16)
	(weather_supports weather_sensor-pod16 weather_infrared1)
	(weather_supports weather_sensor-pod16 weather_spectrograph0)
	(weather_supports weather_sensor-pod16 weather_infrared3)
	(weather_calibration_storm-cell weather_sensor-pod16 weather_GroundStation3)
	(weather_on_board weather_sensor-pod14 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod15 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod16 weather_weather-balloon6)
	(weather_battery_avail weather_weather-balloon6)
	(weather_facing weather_weather-balloon6 weather_Phenomenon28)
	(weather_weather-balloon weather_weather-balloon7)
	(weather_sensor-pod weather_sensor-pod17)
	(weather_supports weather_sensor-pod17 weather_infrared1)
	(weather_supports weather_sensor-pod17 weather_infrared3)
	(weather_calibration_storm-cell weather_sensor-pod17 weather_Star2)
	(weather_sensor-pod weather_sensor-pod18)
	(weather_supports weather_sensor-pod18 weather_spectrograph0)
	(weather_supports weather_sensor-pod18 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod18 weather_Star2)
	(weather_sensor-pod weather_sensor-pod19)
	(weather_supports weather_sensor-pod19 weather_spectrograph0)
	(weather_supports weather_sensor-pod19 weather_thermograph2)
	(weather_calibration_storm-cell weather_sensor-pod19 weather_Star2)
	(weather_on_board weather_sensor-pod17 weather_weather-balloon7)
	(weather_on_board weather_sensor-pod18 weather_weather-balloon7)
	(weather_on_board weather_sensor-pod19 weather_weather-balloon7)
	(weather_battery_avail weather_weather-balloon7)
	(weather_facing weather_weather-balloon7 weather_Planet17)
	(weather_spectrum weather_infrared3)
	(weather_spectrum weather_infrared1)
	(weather_spectrum weather_thermograph2)
	(weather_spectrum weather_spectrograph0)
	(weather_wind-sector weather_Star0)
	(weather_wind-sector weather_Star1)
	(weather_wind-sector weather_GroundStation3)
	(weather_wind-sector weather_Star2)
	(weather_wind-sector weather_Planet4)
	(weather_wind-sector weather_Planet5)
	(weather_wind-sector weather_Star6)
	(weather_wind-sector weather_Star7)
	(weather_wind-sector weather_Phenomenon8)
	(weather_wind-sector weather_Star9)
	(weather_wind-sector weather_Star10)
	(weather_wind-sector weather_Planet11)
	(weather_wind-sector weather_Phenomenon12)
	(weather_wind-sector weather_Phenomenon13)
	(weather_wind-sector weather_Phenomenon14)
	(weather_wind-sector weather_Star15)
	(weather_wind-sector weather_Phenomenon16)
	(weather_wind-sector weather_Planet17)
	(weather_wind-sector weather_Planet18)
	(weather_wind-sector weather_Star19)
	(weather_wind-sector weather_Planet20)
	(weather_wind-sector weather_Planet21)
	(weather_wind-sector weather_Planet22)
	(weather_wind-sector weather_Star23)
	(weather_wind-sector weather_Phenomenon24)
	(weather_wind-sector weather_Planet25)
	(weather_wind-sector weather_Star26)
	(weather_wind-sector weather_Star27)
	(weather_wind-sector weather_Phenomenon28)
	(weather_wind-sector weather_Star29)
	(weather_wind-sector weather_Phenomenon30)
	(weather_wind-sector weather_Star31)
	(weather_wind-sector weather_Star32)
	(weather_wind-sector weather_Star33)
	(weather_wind-sector weather_Planet34)
	(weather_wind-sector weather_Phenomenon35)
	(weather_wind-sector weather_Planet36)
	(weather_wind-sector weather_Star37)
	(weather_wind-sector weather_Planet38)
	(weather_wind-sector weather_Star39)
	(weather_wind-sector weather_Star40)
	(weather_wind-sector weather_Planet41)
	(weather_wind-sector weather_Phenomenon42)
	(weather_wind-sector weather_Star43)
	(weather_wind-sector weather_Planet44)
	(weather_wind-sector weather_Phenomenon45)
	(weather_wind-sector weather_Phenomenon46)
	(weather_wind-sector weather_Star47)
	(weather_wind-sector weather_Star48)
	(weather_wind-sector weather_Phenomenon49)
	(weather_wind-sector weather_Star50)
	(weather_wind-sector weather_Phenomenon51)
	(weather_wind-sector weather_Planet52)
	(weather_wind-sector weather_Planet53)
	(weather_wind-sector weather_Planet54)
	(weather_wind-sector weather_Star55)
	(weather_wind-sector weather_Star56)
	(weather_wind-sector weather_Planet57)
	(weather_wind-sector weather_Planet58)
	(weather_wind-sector weather_Planet59)
	(weather_wind-sector weather_Planet60)
	(weather_wind-sector weather_Planet61)
	(weather_wind-sector weather_Phenomenon62)
	(weather_wind-sector weather_Phenomenon63)
	(weather_wind-sector weather_Phenomenon64)
	(weather_wind-sector weather_Planet65)
	(weather_wind-sector weather_Phenomenon66)
	(weather_wind-sector weather_Phenomenon67)
	(weather_wind-sector weather_Phenomenon68)
	(weather_wind-sector weather_Planet69)
	(weather_wind-sector weather_Planet70)
	(weather_wind-sector weather_Phenomenon71)
	(weather_wind-sector weather_Planet72)
	(weather_wind-sector weather_Phenomenon73)
)
(:goal (and
	(weather_facing weather_weather-balloon3 weather_Planet34)
	(weather_facing weather_weather-balloon4 weather_Phenomenon12)
	(weather_facing weather_weather-balloon6 weather_Planet41)
	(weather_facing weather_weather-balloon7 weather_Star6)
	(weather_have_image weather_Planet4 weather_thermograph2)
	(weather_have_image weather_Planet5 weather_spectrograph0)
	(weather_have_image weather_Star6 weather_thermograph2)
	(weather_have_image weather_Star7 weather_infrared3)
	(weather_have_image weather_Phenomenon8 weather_spectrograph0)
	(weather_have_image weather_Star9 weather_infrared1)
	(weather_have_image weather_Star10 weather_infrared3)
	(weather_have_image weather_Planet11 weather_infrared3)
	(weather_have_image weather_Phenomenon13 weather_infrared3)
	(weather_have_image weather_Phenomenon14 weather_infrared3)
	(weather_have_image weather_Star15 weather_thermograph2)
	(weather_have_image weather_Phenomenon16 weather_spectrograph0)
	(weather_have_image weather_Planet17 weather_infrared1)
	(weather_have_image weather_Planet18 weather_infrared3)
	(weather_have_image weather_Planet20 weather_spectrograph0)
	(weather_have_image weather_Planet21 weather_spectrograph0)
	(weather_have_image weather_Planet22 weather_spectrograph0)
	(weather_have_image weather_Phenomenon24 weather_infrared1)
	(weather_have_image weather_Planet25 weather_spectrograph0)
	(weather_have_image weather_Star26 weather_infrared1)
	(weather_have_image weather_Star27 weather_infrared3)
	(weather_have_image weather_Phenomenon28 weather_spectrograph0)
	(weather_have_image weather_Star29 weather_infrared3)
	(weather_have_image weather_Phenomenon30 weather_thermograph2)
	(weather_have_image weather_Star31 weather_infrared3)
	(weather_have_image weather_Star32 weather_infrared1)
	(weather_have_image weather_Star33 weather_infrared3)
	(weather_have_image weather_Planet34 weather_thermograph2)
	(weather_have_image weather_Phenomenon35 weather_spectrograph0)
	(weather_have_image weather_Planet36 weather_infrared1)
	(weather_have_image weather_Star37 weather_thermograph2)
	(weather_have_image weather_Planet38 weather_spectrograph0)
	(weather_have_image weather_Star39 weather_infrared1)
	(weather_have_image weather_Star40 weather_spectrograph0)
	(weather_have_image weather_Planet41 weather_infrared1)
	(weather_have_image weather_Phenomenon42 weather_infrared3)
	(weather_have_image weather_Star43 weather_infrared1)
	(weather_have_image weather_Planet44 weather_spectrograph0)
	(weather_have_image weather_Phenomenon45 weather_thermograph2)
	(weather_have_image weather_Phenomenon46 weather_infrared1)
	(weather_have_image weather_Star47 weather_spectrograph0)
	(weather_have_image weather_Star48 weather_infrared3)
	(weather_have_image weather_Star50 weather_infrared1)
	(weather_have_image weather_Planet52 weather_infrared1)
	(weather_have_image weather_Planet53 weather_spectrograph0)
	(weather_have_image weather_Planet54 weather_thermograph2)
	(weather_have_image weather_Star55 weather_infrared3)
	(weather_have_image weather_Star56 weather_infrared3)
	(weather_have_image weather_Planet57 weather_infrared3)
	(weather_have_image weather_Planet58 weather_spectrograph0)
	(weather_have_image weather_Planet59 weather_spectrograph0)
	(weather_have_image weather_Planet60 weather_thermograph2)
	(weather_have_image weather_Planet61 weather_infrared1)
	(weather_have_image weather_Phenomenon63 weather_infrared1)
	(weather_have_image weather_Phenomenon64 weather_infrared3)
	(weather_have_image weather_Planet65 weather_thermograph2)
	(weather_have_image weather_Phenomenon66 weather_infrared3)
	(weather_have_image weather_Phenomenon67 weather_infrared3)
	(weather_have_image weather_Phenomenon68 weather_infrared3)
	(weather_have_image weather_Planet69 weather_thermograph2)
	(weather_have_image weather_Planet70 weather_thermograph2)
	(weather_have_image weather_Phenomenon71 weather_infrared1)
	(weather_have_image weather_Planet72 weather_infrared3)
	(weather_have_image weather_Phenomenon73 weather_thermograph2)
))

)
