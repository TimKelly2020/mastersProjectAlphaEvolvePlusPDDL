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
	weather_sensor-pod7
	weather_weather-balloon3
	weather_sensor-pod8
	weather_weather-balloon4
	weather_sensor-pod9
	weather_sensor-pod10
	weather_image1
	weather_thermograph0
	weather_spectrograph2
	weather_GroundStation1
	weather_GroundStation2
	weather_Star0
	weather_Phenomenon3
	weather_Phenomenon4
	weather_Star5
	weather_Phenomenon6
	weather_Planet7
	weather_Planet8
	weather_Star9
	weather_Star10
	weather_Planet11
	weather_Phenomenon12
	weather_Planet13
	weather_Planet14
	weather_Star15
	weather_Phenomenon16
	weather_Phenomenon17
	weather_Phenomenon18
	weather_Planet19
	weather_Phenomenon20
	weather_Star21
	weather_Planet22
	weather_Planet23
	weather_Planet24
	weather_Phenomenon25
	weather_Planet26
	weather_Planet27
	weather_Phenomenon28
	weather_Phenomenon29
	weather_Star30
	weather_Planet31
	weather_Phenomenon32
	weather_Star33
	weather_Planet34
	weather_Phenomenon35
	weather_Star36
	weather_Planet37
	weather_Planet38
	weather_Planet39
	weather_Phenomenon40
	weather_Star41
	weather_Planet42
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_spectrograph2)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_thermograph0)
	(weather_supports weather_sensor-pod1 weather_image1)
	(weather_supports weather_sensor-pod1 weather_spectrograph2)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_Star0)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_thermograph0)
	(weather_supports weather_sensor-pod2 weather_spectrograph2)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_GroundStation1)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_GroundStation2)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_image1)
	(weather_supports weather_sensor-pod4 weather_spectrograph2)
	(weather_supports weather_sensor-pod4 weather_thermograph0)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_GroundStation2)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_spectrograph2)
	(weather_supports weather_sensor-pod5 weather_thermograph0)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_GroundStation1)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Planet11)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_GroundStation2)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_image1)
	(weather_supports weather_sensor-pod7 weather_spectrograph2)
	(weather_supports weather_sensor-pod7 weather_thermograph0)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_GroundStation2)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Star21)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_thermograph0)
	(weather_supports weather_sensor-pod8 weather_image1)
	(weather_supports weather_sensor-pod8 weather_spectrograph2)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_GroundStation1)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Star41)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_image1)
	(weather_supports weather_sensor-pod9 weather_thermograph0)
	(weather_supports weather_sensor-pod9 weather_spectrograph2)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_GroundStation2)
	(weather_sensor-pod weather_sensor-pod10)
	(weather_supports weather_sensor-pod10 weather_spectrograph2)
	(weather_supports weather_sensor-pod10 weather_thermograph0)
	(weather_supports weather_sensor-pod10 weather_image1)
	(weather_calibration_storm-cell weather_sensor-pod10 weather_Star0)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod10 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Planet19)
	(weather_spectrum weather_image1)
	(weather_spectrum weather_thermograph0)
	(weather_spectrum weather_spectrograph2)
	(weather_wind-sector weather_GroundStation1)
	(weather_wind-sector weather_GroundStation2)
	(weather_wind-sector weather_Star0)
	(weather_wind-sector weather_Phenomenon3)
	(weather_wind-sector weather_Phenomenon4)
	(weather_wind-sector weather_Star5)
	(weather_wind-sector weather_Phenomenon6)
	(weather_wind-sector weather_Planet7)
	(weather_wind-sector weather_Planet8)
	(weather_wind-sector weather_Star9)
	(weather_wind-sector weather_Star10)
	(weather_wind-sector weather_Planet11)
	(weather_wind-sector weather_Phenomenon12)
	(weather_wind-sector weather_Planet13)
	(weather_wind-sector weather_Planet14)
	(weather_wind-sector weather_Star15)
	(weather_wind-sector weather_Phenomenon16)
	(weather_wind-sector weather_Phenomenon17)
	(weather_wind-sector weather_Phenomenon18)
	(weather_wind-sector weather_Planet19)
	(weather_wind-sector weather_Phenomenon20)
	(weather_wind-sector weather_Star21)
	(weather_wind-sector weather_Planet22)
	(weather_wind-sector weather_Planet23)
	(weather_wind-sector weather_Planet24)
	(weather_wind-sector weather_Phenomenon25)
	(weather_wind-sector weather_Planet26)
	(weather_wind-sector weather_Planet27)
	(weather_wind-sector weather_Phenomenon28)
	(weather_wind-sector weather_Phenomenon29)
	(weather_wind-sector weather_Star30)
	(weather_wind-sector weather_Planet31)
	(weather_wind-sector weather_Phenomenon32)
	(weather_wind-sector weather_Star33)
	(weather_wind-sector weather_Planet34)
	(weather_wind-sector weather_Phenomenon35)
	(weather_wind-sector weather_Star36)
	(weather_wind-sector weather_Planet37)
	(weather_wind-sector weather_Planet38)
	(weather_wind-sector weather_Planet39)
	(weather_wind-sector weather_Phenomenon40)
	(weather_wind-sector weather_Star41)
	(weather_wind-sector weather_Planet42)
)
(:goal (and
	(weather_facing weather_weather-balloon1 weather_Phenomenon35)
	(weather_facing weather_weather-balloon2 weather_Planet42)
	(weather_facing weather_weather-balloon3 weather_GroundStation2)
	(weather_have_image weather_Phenomenon4 weather_thermograph0)
	(weather_have_image weather_Star5 weather_thermograph0)
	(weather_have_image weather_Phenomenon6 weather_thermograph0)
	(weather_have_image weather_Planet7 weather_thermograph0)
	(weather_have_image weather_Planet8 weather_thermograph0)
	(weather_have_image weather_Star9 weather_thermograph0)
	(weather_have_image weather_Star10 weather_thermograph0)
	(weather_have_image weather_Planet13 weather_spectrograph2)
	(weather_have_image weather_Planet14 weather_spectrograph2)
	(weather_have_image weather_Star15 weather_thermograph0)
	(weather_have_image weather_Phenomenon17 weather_thermograph0)
	(weather_have_image weather_Phenomenon18 weather_thermograph0)
	(weather_have_image weather_Planet19 weather_spectrograph2)
	(weather_have_image weather_Star21 weather_thermograph0)
	(weather_have_image weather_Planet22 weather_image1)
	(weather_have_image weather_Planet23 weather_spectrograph2)
	(weather_have_image weather_Planet24 weather_thermograph0)
	(weather_have_image weather_Phenomenon25 weather_image1)
	(weather_have_image weather_Planet27 weather_thermograph0)
	(weather_have_image weather_Phenomenon28 weather_thermograph0)
	(weather_have_image weather_Phenomenon29 weather_image1)
	(weather_have_image weather_Star30 weather_spectrograph2)
	(weather_have_image weather_Planet31 weather_spectrograph2)
	(weather_have_image weather_Phenomenon32 weather_thermograph0)
	(weather_have_image weather_Star33 weather_image1)
	(weather_have_image weather_Planet34 weather_image1)
	(weather_have_image weather_Phenomenon35 weather_image1)
	(weather_have_image weather_Star36 weather_spectrograph2)
	(weather_have_image weather_Planet37 weather_thermograph0)
	(weather_have_image weather_Planet38 weather_image1)
	(weather_have_image weather_Planet39 weather_image1)
	(weather_have_image weather_Phenomenon40 weather_thermograph0)
	(weather_have_image weather_Star41 weather_image1)
	(weather_have_image weather_Planet42 weather_spectrograph2)
))

)
