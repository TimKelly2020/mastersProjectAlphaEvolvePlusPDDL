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
	weather_sensor-pod5
	weather_weather-balloon3
	weather_sensor-pod6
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
	weather_sensor-pod14
	weather_weather-balloon7
	weather_sensor-pod15
	weather_sensor-pod16
	weather_spectrograph1
	weather_image2
	weather_thermograph0
	weather_GroundStation0
	weather_GroundStation1
	weather_GroundStation2
	weather_Star3
	weather_Star4
	weather_Phenomenon5
	weather_Phenomenon6
	weather_Star7
	weather_Phenomenon8
	weather_Planet9
	weather_Phenomenon10
	weather_Star11
	weather_Star12
	weather_Phenomenon13
	weather_Star14
	weather_Phenomenon15
	weather_Planet16
	weather_Star17
	weather_Planet18
	weather_Star19
	weather_Star20
	weather_Star21
	weather_Phenomenon22
	weather_Star23
	weather_Star24
	weather_Star25
	weather_Phenomenon26
	weather_Planet27
	weather_Phenomenon28
	weather_Phenomenon29
	weather_Planet30
	weather_Planet31
	weather_Planet32
	weather_Phenomenon33
	weather_Star34
	weather_Planet35
	weather_Planet36
	weather_Star37
	weather_Star38
	weather_Planet39
	weather_Phenomenon40
	weather_Star41
	weather_Phenomenon42
	weather_Phenomenon43
	weather_Star44
	weather_Star45
	weather_Star46
	weather_Star47
	weather_Star48
	weather_Phenomenon49
	weather_Star50
	weather_Planet51
	weather_Star52
	weather_Planet53
	weather_Star54
	weather_Phenomenon55
	weather_Star56
	weather_Planet57
	weather_Phenomenon58
	weather_Star59
	weather_Planet60
	weather_Planet61
	weather_Planet62
	weather_Planet63
	weather_Star64
	weather_Star65
	weather_Planet66
	weather_Planet67
	weather_Planet68
	weather_Star69
	weather_Phenomenon70
	weather_Phenomenon71
	weather_Planet72
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_thermograph0)
	(weather_supports weather_sensor-pod0 weather_spectrograph1)
	(weather_supports weather_sensor-pod0 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_GroundStation2)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Star44)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_spectrograph1)
	(weather_supports weather_sensor-pod1 weather_image2)
	(weather_supports weather_sensor-pod1 weather_thermograph0)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_GroundStation0)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_image2)
	(weather_supports weather_sensor-pod2 weather_spectrograph1)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_image2)
	(weather_supports weather_sensor-pod3 weather_spectrograph1)
	(weather_supports weather_sensor-pod3 weather_thermograph0)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_GroundStation2)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Star7)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_spectrograph1)
	(weather_supports weather_sensor-pod4 weather_image2)
	(weather_supports weather_sensor-pod4 weather_thermograph0)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_thermograph0)
	(weather_supports weather_sensor-pod5 weather_image2)
	(weather_supports weather_sensor-pod5 weather_spectrograph1)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_GroundStation1)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Phenomenon58)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_thermograph0)
	(weather_supports weather_sensor-pod6 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_GroundStation2)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_thermograph0)
	(weather_supports weather_sensor-pod7 weather_image2)
	(weather_supports weather_sensor-pod7 weather_spectrograph1)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_GroundStation0)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Phenomenon15)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_image2)
	(weather_supports weather_sensor-pod8 weather_thermograph0)
	(weather_supports weather_sensor-pod8 weather_spectrograph1)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_GroundStation0)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_image2)
	(weather_supports weather_sensor-pod9 weather_thermograph0)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_GroundStation2)
	(weather_sensor-pod weather_sensor-pod10)
	(weather_supports weather_sensor-pod10 weather_thermograph0)
	(weather_supports weather_sensor-pod10 weather_image2)
	(weather_supports weather_sensor-pod10 weather_spectrograph1)
	(weather_calibration_storm-cell weather_sensor-pod10 weather_GroundStation2)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod10 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Planet31)
	(weather_weather-balloon weather_weather-balloon5)
	(weather_sensor-pod weather_sensor-pod11)
	(weather_supports weather_sensor-pod11 weather_spectrograph1)
	(weather_supports weather_sensor-pod11 weather_thermograph0)
	(weather_supports weather_sensor-pod11 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod11 weather_GroundStation1)
	(weather_on_board weather_sensor-pod11 weather_weather-balloon5)
	(weather_battery_avail weather_weather-balloon5)
	(weather_facing weather_weather-balloon5 weather_Planet27)
	(weather_weather-balloon weather_weather-balloon6)
	(weather_sensor-pod weather_sensor-pod12)
	(weather_supports weather_sensor-pod12 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod12 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod13)
	(weather_supports weather_sensor-pod13 weather_spectrograph1)
	(weather_calibration_storm-cell weather_sensor-pod13 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod14)
	(weather_supports weather_sensor-pod14 weather_thermograph0)
	(weather_supports weather_sensor-pod14 weather_image2)
	(weather_supports weather_sensor-pod14 weather_spectrograph1)
	(weather_calibration_storm-cell weather_sensor-pod14 weather_GroundStation2)
	(weather_on_board weather_sensor-pod12 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod13 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod14 weather_weather-balloon6)
	(weather_battery_avail weather_weather-balloon6)
	(weather_facing weather_weather-balloon6 weather_Phenomenon22)
	(weather_weather-balloon weather_weather-balloon7)
	(weather_sensor-pod weather_sensor-pod15)
	(weather_supports weather_sensor-pod15 weather_thermograph0)
	(weather_supports weather_sensor-pod15 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod15 weather_GroundStation2)
	(weather_sensor-pod weather_sensor-pod16)
	(weather_supports weather_sensor-pod16 weather_thermograph0)
	(weather_supports weather_sensor-pod16 weather_image2)
	(weather_supports weather_sensor-pod16 weather_spectrograph1)
	(weather_calibration_storm-cell weather_sensor-pod16 weather_GroundStation2)
	(weather_on_board weather_sensor-pod15 weather_weather-balloon7)
	(weather_on_board weather_sensor-pod16 weather_weather-balloon7)
	(weather_battery_avail weather_weather-balloon7)
	(weather_facing weather_weather-balloon7 weather_Star34)
	(weather_spectrum weather_spectrograph1)
	(weather_spectrum weather_image2)
	(weather_spectrum weather_thermograph0)
	(weather_wind-sector weather_GroundStation0)
	(weather_wind-sector weather_GroundStation1)
	(weather_wind-sector weather_GroundStation2)
	(weather_wind-sector weather_Star3)
	(weather_wind-sector weather_Star4)
	(weather_wind-sector weather_Phenomenon5)
	(weather_wind-sector weather_Phenomenon6)
	(weather_wind-sector weather_Star7)
	(weather_wind-sector weather_Phenomenon8)
	(weather_wind-sector weather_Planet9)
	(weather_wind-sector weather_Phenomenon10)
	(weather_wind-sector weather_Star11)
	(weather_wind-sector weather_Star12)
	(weather_wind-sector weather_Phenomenon13)
	(weather_wind-sector weather_Star14)
	(weather_wind-sector weather_Phenomenon15)
	(weather_wind-sector weather_Planet16)
	(weather_wind-sector weather_Star17)
	(weather_wind-sector weather_Planet18)
	(weather_wind-sector weather_Star19)
	(weather_wind-sector weather_Star20)
	(weather_wind-sector weather_Star21)
	(weather_wind-sector weather_Phenomenon22)
	(weather_wind-sector weather_Star23)
	(weather_wind-sector weather_Star24)
	(weather_wind-sector weather_Star25)
	(weather_wind-sector weather_Phenomenon26)
	(weather_wind-sector weather_Planet27)
	(weather_wind-sector weather_Phenomenon28)
	(weather_wind-sector weather_Phenomenon29)
	(weather_wind-sector weather_Planet30)
	(weather_wind-sector weather_Planet31)
	(weather_wind-sector weather_Planet32)
	(weather_wind-sector weather_Phenomenon33)
	(weather_wind-sector weather_Star34)
	(weather_wind-sector weather_Planet35)
	(weather_wind-sector weather_Planet36)
	(weather_wind-sector weather_Star37)
	(weather_wind-sector weather_Star38)
	(weather_wind-sector weather_Planet39)
	(weather_wind-sector weather_Phenomenon40)
	(weather_wind-sector weather_Star41)
	(weather_wind-sector weather_Phenomenon42)
	(weather_wind-sector weather_Phenomenon43)
	(weather_wind-sector weather_Star44)
	(weather_wind-sector weather_Star45)
	(weather_wind-sector weather_Star46)
	(weather_wind-sector weather_Star47)
	(weather_wind-sector weather_Star48)
	(weather_wind-sector weather_Phenomenon49)
	(weather_wind-sector weather_Star50)
	(weather_wind-sector weather_Planet51)
	(weather_wind-sector weather_Star52)
	(weather_wind-sector weather_Planet53)
	(weather_wind-sector weather_Star54)
	(weather_wind-sector weather_Phenomenon55)
	(weather_wind-sector weather_Star56)
	(weather_wind-sector weather_Planet57)
	(weather_wind-sector weather_Phenomenon58)
	(weather_wind-sector weather_Star59)
	(weather_wind-sector weather_Planet60)
	(weather_wind-sector weather_Planet61)
	(weather_wind-sector weather_Planet62)
	(weather_wind-sector weather_Planet63)
	(weather_wind-sector weather_Star64)
	(weather_wind-sector weather_Star65)
	(weather_wind-sector weather_Planet66)
	(weather_wind-sector weather_Planet67)
	(weather_wind-sector weather_Planet68)
	(weather_wind-sector weather_Star69)
	(weather_wind-sector weather_Phenomenon70)
	(weather_wind-sector weather_Phenomenon71)
	(weather_wind-sector weather_Planet72)
)
(:goal (and
	(weather_facing weather_weather-balloon1 weather_Planet36)
	(weather_facing weather_weather-balloon2 weather_Planet39)
	(weather_facing weather_weather-balloon4 weather_Planet27)
	(weather_facing weather_weather-balloon7 weather_Phenomenon22)
	(weather_have_image weather_Star3 weather_thermograph0)
	(weather_have_image weather_Phenomenon5 weather_image2)
	(weather_have_image weather_Phenomenon6 weather_image2)
	(weather_have_image weather_Star7 weather_thermograph0)
	(weather_have_image weather_Phenomenon8 weather_image2)
	(weather_have_image weather_Planet9 weather_spectrograph1)
	(weather_have_image weather_Phenomenon10 weather_thermograph0)
	(weather_have_image weather_Star11 weather_spectrograph1)
	(weather_have_image weather_Star12 weather_spectrograph1)
	(weather_have_image weather_Phenomenon13 weather_thermograph0)
	(weather_have_image weather_Star14 weather_image2)
	(weather_have_image weather_Phenomenon15 weather_spectrograph1)
	(weather_have_image weather_Planet16 weather_image2)
	(weather_have_image weather_Star17 weather_spectrograph1)
	(weather_have_image weather_Planet18 weather_image2)
	(weather_have_image weather_Star19 weather_thermograph0)
	(weather_have_image weather_Star20 weather_thermograph0)
	(weather_have_image weather_Phenomenon22 weather_spectrograph1)
	(weather_have_image weather_Star23 weather_image2)
	(weather_have_image weather_Star24 weather_thermograph0)
	(weather_have_image weather_Star25 weather_thermograph0)
	(weather_have_image weather_Phenomenon26 weather_spectrograph1)
	(weather_have_image weather_Planet27 weather_spectrograph1)
	(weather_have_image weather_Planet31 weather_thermograph0)
	(weather_have_image weather_Planet32 weather_thermograph0)
	(weather_have_image weather_Phenomenon33 weather_spectrograph1)
	(weather_have_image weather_Star34 weather_thermograph0)
	(weather_have_image weather_Planet35 weather_image2)
	(weather_have_image weather_Planet36 weather_thermograph0)
	(weather_have_image weather_Star37 weather_spectrograph1)
	(weather_have_image weather_Star38 weather_spectrograph1)
	(weather_have_image weather_Planet39 weather_image2)
	(weather_have_image weather_Star41 weather_thermograph0)
	(weather_have_image weather_Phenomenon42 weather_spectrograph1)
	(weather_have_image weather_Phenomenon43 weather_thermograph0)
	(weather_have_image weather_Star44 weather_thermograph0)
	(weather_have_image weather_Star45 weather_image2)
	(weather_have_image weather_Star46 weather_thermograph0)
	(weather_have_image weather_Star47 weather_image2)
	(weather_have_image weather_Star48 weather_thermograph0)
	(weather_have_image weather_Phenomenon49 weather_image2)
	(weather_have_image weather_Planet51 weather_spectrograph1)
	(weather_have_image weather_Planet53 weather_thermograph0)
	(weather_have_image weather_Star54 weather_image2)
	(weather_have_image weather_Phenomenon55 weather_thermograph0)
	(weather_have_image weather_Planet57 weather_thermograph0)
	(weather_have_image weather_Star59 weather_thermograph0)
	(weather_have_image weather_Planet60 weather_thermograph0)
	(weather_have_image weather_Planet61 weather_thermograph0)
	(weather_have_image weather_Planet62 weather_thermograph0)
	(weather_have_image weather_Planet63 weather_image2)
	(weather_have_image weather_Star64 weather_image2)
	(weather_have_image weather_Star65 weather_spectrograph1)
	(weather_have_image weather_Planet66 weather_thermograph0)
	(weather_have_image weather_Planet67 weather_image2)
	(weather_have_image weather_Planet68 weather_thermograph0)
	(weather_have_image weather_Star69 weather_image2)
	(weather_have_image weather_Phenomenon70 weather_spectrograph1)
	(weather_have_image weather_Phenomenon71 weather_spectrograph1)
	(weather_have_image weather_Planet72 weather_image2)
))

)
