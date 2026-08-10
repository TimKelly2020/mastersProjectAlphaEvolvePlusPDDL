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
	weather_sensor-pod7
	weather_weather-balloon3
	weather_sensor-pod8
	weather_sensor-pod9
	weather_weather-balloon4
	weather_sensor-pod10
	weather_sensor-pod11
	weather_sensor-pod12
	weather_weather-balloon5
	weather_sensor-pod13
	weather_sensor-pod14
	weather_weather-balloon6
	weather_sensor-pod15
	weather_sensor-pod16
	weather_sensor-pod17
	weather_image1
	weather_spectrograph2
	weather_infrared0
	weather_Star2
	weather_Star0
	weather_Star1
	weather_Star3
	weather_Star4
	weather_Phenomenon5
	weather_Phenomenon6
	weather_Phenomenon7
	weather_Phenomenon8
	weather_Star9
	weather_Star10
	weather_Phenomenon11
	weather_Star12
	weather_Star13
	weather_Planet14
	weather_Planet15
	weather_Star16
	weather_Planet17
	weather_Phenomenon18
	weather_Planet19
	weather_Planet20
	weather_Star21
	weather_Star22
	weather_Star23
	weather_Star24
	weather_Star25
	weather_Star26
	weather_Star27
	weather_Phenomenon28
	weather_Star29
	weather_Phenomenon30
	weather_Planet31
	weather_Phenomenon32
	weather_Planet33
	weather_Phenomenon34
	weather_Planet35
	weather_Phenomenon36
	weather_Star37
	weather_Phenomenon38
	weather_Star39
	weather_Phenomenon40
	weather_Planet41
	weather_Planet42
	weather_Planet43
	weather_Phenomenon44
	weather_Star45
	weather_Planet46
	weather_Star47
	weather_Planet48
	weather_Star49
	weather_Star50
	weather_Planet51
	weather_Star52
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_Star2)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_infrared0)
	(weather_supports weather_sensor-pod1 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_Star0)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_image1)
	(weather_supports weather_sensor-pod2 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_Star2)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_Star50)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_Star1)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_spectrograph2)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_Star0)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Planet17)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_image1)
	(weather_supports weather_sensor-pod5 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_Star0)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_infrared0)
	(weather_supports weather_sensor-pod6 weather_spectrograph2)
	(weather_supports weather_sensor-pod6 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_Star1)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_spectrograph2)
	(weather_supports weather_sensor-pod7 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_Star1)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Planet14)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_spectrograph2)
	(weather_supports weather_sensor-pod8 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_Star1)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_Star1)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Star3)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod10)
	(weather_supports weather_sensor-pod10 weather_infrared0)
	(weather_supports weather_sensor-pod10 weather_spectrograph2)
	(weather_supports weather_sensor-pod10 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod10 weather_Star2)
	(weather_sensor-pod weather_sensor-pod11)
	(weather_supports weather_sensor-pod11 weather_image1)
	(weather_supports weather_sensor-pod11 weather_infrared0)
	(weather_supports weather_sensor-pod11 weather_spectrograph2)
	(weather_calibration_storm-cell weather_sensor-pod11 weather_Star0)
	(weather_sensor-pod weather_sensor-pod12)
	(weather_supports weather_sensor-pod12 weather_infrared0)
	(weather_supports weather_sensor-pod12 weather_spectrograph2)
	(weather_calibration_storm-cell weather_sensor-pod12 weather_Star2)
	(weather_on_board weather_sensor-pod10 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod11 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod12 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Star2)
	(weather_weather-balloon weather_weather-balloon5)
	(weather_sensor-pod weather_sensor-pod13)
	(weather_supports weather_sensor-pod13 weather_infrared0)
	(weather_supports weather_sensor-pod13 weather_spectrograph2)
	(weather_supports weather_sensor-pod13 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod13 weather_Star2)
	(weather_sensor-pod weather_sensor-pod14)
	(weather_supports weather_sensor-pod14 weather_spectrograph2)
	(weather_supports weather_sensor-pod14 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod14 weather_Star1)
	(weather_on_board weather_sensor-pod13 weather_weather-balloon5)
	(weather_on_board weather_sensor-pod14 weather_weather-balloon5)
	(weather_battery_avail weather_weather-balloon5)
	(weather_facing weather_weather-balloon5 weather_Planet33)
	(weather_weather-balloon weather_weather-balloon6)
	(weather_sensor-pod weather_sensor-pod15)
	(weather_supports weather_sensor-pod15 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod15 weather_Star2)
	(weather_sensor-pod weather_sensor-pod16)
	(weather_supports weather_sensor-pod16 weather_infrared0)
	(weather_supports weather_sensor-pod16 weather_spectrograph2)
	(weather_supports weather_sensor-pod16 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod16 weather_Star0)
	(weather_sensor-pod weather_sensor-pod17)
	(weather_supports weather_sensor-pod17 weather_infrared0)
	(weather_calibration_storm-cell weather_sensor-pod17 weather_Star1)
	(weather_on_board weather_sensor-pod15 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod16 weather_weather-balloon6)
	(weather_on_board weather_sensor-pod17 weather_weather-balloon6)
	(weather_battery_avail weather_weather-balloon6)
	(weather_facing weather_weather-balloon6 weather_Star0)
	(weather_spectrum weather_image1)
	(weather_spectrum weather_spectrograph2)
	(weather_spectrum weather_infrared0)
	(weather_wind-sector weather_Star2)
	(weather_wind-sector weather_Star0)
	(weather_wind-sector weather_Star1)
	(weather_wind-sector weather_Star3)
	(weather_wind-sector weather_Star4)
	(weather_wind-sector weather_Phenomenon5)
	(weather_wind-sector weather_Phenomenon6)
	(weather_wind-sector weather_Phenomenon7)
	(weather_wind-sector weather_Phenomenon8)
	(weather_wind-sector weather_Star9)
	(weather_wind-sector weather_Star10)
	(weather_wind-sector weather_Phenomenon11)
	(weather_wind-sector weather_Star12)
	(weather_wind-sector weather_Star13)
	(weather_wind-sector weather_Planet14)
	(weather_wind-sector weather_Planet15)
	(weather_wind-sector weather_Star16)
	(weather_wind-sector weather_Planet17)
	(weather_wind-sector weather_Phenomenon18)
	(weather_wind-sector weather_Planet19)
	(weather_wind-sector weather_Planet20)
	(weather_wind-sector weather_Star21)
	(weather_wind-sector weather_Star22)
	(weather_wind-sector weather_Star23)
	(weather_wind-sector weather_Star24)
	(weather_wind-sector weather_Star25)
	(weather_wind-sector weather_Star26)
	(weather_wind-sector weather_Star27)
	(weather_wind-sector weather_Phenomenon28)
	(weather_wind-sector weather_Star29)
	(weather_wind-sector weather_Phenomenon30)
	(weather_wind-sector weather_Planet31)
	(weather_wind-sector weather_Phenomenon32)
	(weather_wind-sector weather_Planet33)
	(weather_wind-sector weather_Phenomenon34)
	(weather_wind-sector weather_Planet35)
	(weather_wind-sector weather_Phenomenon36)
	(weather_wind-sector weather_Star37)
	(weather_wind-sector weather_Phenomenon38)
	(weather_wind-sector weather_Star39)
	(weather_wind-sector weather_Phenomenon40)
	(weather_wind-sector weather_Planet41)
	(weather_wind-sector weather_Planet42)
	(weather_wind-sector weather_Planet43)
	(weather_wind-sector weather_Phenomenon44)
	(weather_wind-sector weather_Star45)
	(weather_wind-sector weather_Planet46)
	(weather_wind-sector weather_Star47)
	(weather_wind-sector weather_Planet48)
	(weather_wind-sector weather_Star49)
	(weather_wind-sector weather_Star50)
	(weather_wind-sector weather_Planet51)
	(weather_wind-sector weather_Star52)
)
(:goal (and
	(weather_facing weather_weather-balloon0 weather_Star10)
	(weather_facing weather_weather-balloon1 weather_Phenomenon34)
	(weather_facing weather_weather-balloon3 weather_Star2)
	(weather_facing weather_weather-balloon4 weather_Planet14)
	(weather_have_image weather_Star3 weather_infrared0)
	(weather_have_image weather_Star4 weather_spectrograph2)
	(weather_have_image weather_Phenomenon5 weather_spectrograph2)
	(weather_have_image weather_Phenomenon7 weather_spectrograph2)
	(weather_have_image weather_Phenomenon8 weather_image1)
	(weather_have_image weather_Star9 weather_spectrograph2)
	(weather_have_image weather_Star10 weather_spectrograph2)
	(weather_have_image weather_Phenomenon11 weather_spectrograph2)
	(weather_have_image weather_Star12 weather_infrared0)
	(weather_have_image weather_Star13 weather_image1)
	(weather_have_image weather_Planet14 weather_image1)
	(weather_have_image weather_Planet15 weather_infrared0)
	(weather_have_image weather_Star16 weather_image1)
	(weather_have_image weather_Planet17 weather_spectrograph2)
	(weather_have_image weather_Phenomenon18 weather_image1)
	(weather_have_image weather_Planet19 weather_infrared0)
	(weather_have_image weather_Planet20 weather_image1)
	(weather_have_image weather_Star21 weather_spectrograph2)
	(weather_have_image weather_Star22 weather_image1)
	(weather_have_image weather_Star23 weather_image1)
	(weather_have_image weather_Star24 weather_image1)
	(weather_have_image weather_Star25 weather_infrared0)
	(weather_have_image weather_Star26 weather_spectrograph2)
	(weather_have_image weather_Star27 weather_infrared0)
	(weather_have_image weather_Phenomenon28 weather_spectrograph2)
	(weather_have_image weather_Star29 weather_spectrograph2)
	(weather_have_image weather_Phenomenon30 weather_image1)
	(weather_have_image weather_Planet31 weather_spectrograph2)
	(weather_have_image weather_Phenomenon32 weather_image1)
	(weather_have_image weather_Planet33 weather_infrared0)
	(weather_have_image weather_Phenomenon34 weather_infrared0)
	(weather_have_image weather_Planet35 weather_spectrograph2)
	(weather_have_image weather_Phenomenon36 weather_infrared0)
	(weather_have_image weather_Star37 weather_spectrograph2)
	(weather_have_image weather_Star39 weather_image1)
	(weather_have_image weather_Phenomenon40 weather_image1)
	(weather_have_image weather_Planet41 weather_image1)
	(weather_have_image weather_Planet42 weather_image1)
	(weather_have_image weather_Planet43 weather_image1)
	(weather_have_image weather_Phenomenon44 weather_image1)
	(weather_have_image weather_Star45 weather_image1)
	(weather_have_image weather_Star47 weather_spectrograph2)
	(weather_have_image weather_Planet48 weather_image1)
	(weather_have_image weather_Star49 weather_infrared0)
	(weather_have_image weather_Star50 weather_spectrograph2)
	(weather_have_image weather_Planet51 weather_image1)
	(weather_have_image weather_Star52 weather_image1)
))

)
