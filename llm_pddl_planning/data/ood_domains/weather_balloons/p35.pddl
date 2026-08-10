(define (problem weather_strips-sat-weather_x-1)
(:domain weather_balloons)
(:objects
	weather_weather-balloon0
	weather_sensor-pod0
	weather_sensor-pod1
	weather_sensor-pod2
	weather_sensor-pod3
	weather_sensor-pod4
	weather_sensor-pod5
	weather_sensor-pod6
	weather_sensor-pod7
	weather_sensor-pod8
	weather_sensor-pod9
	weather_weather-balloon1
	weather_sensor-pod10
	weather_sensor-pod11
	weather_sensor-pod12
	weather_sensor-pod13
	weather_sensor-pod14
	weather_sensor-pod15
	weather_weather-balloon2
	weather_sensor-pod16
	weather_sensor-pod17
	weather_sensor-pod18
	weather_sensor-pod19
	weather_weather-balloon3
	weather_sensor-pod20
	weather_sensor-pod21
	weather_weather-balloon4
	weather_sensor-pod22
	weather_sensor-pod23
	weather_sensor-pod24
	weather_sensor-pod25
	weather_sensor-pod26
	weather_sensor-pod27
	weather_sensor-pod28
	weather_spectrograph6
	weather_infrared1
	weather_thermograph8
	weather_infrared5
	weather_image3
	weather_infrared9
	weather_image2
	weather_thermograph7
	weather_image4
	weather_spectrograph0
	weather_Star0
	weather_Star2
	weather_Star4
	weather_GroundStation3
	weather_GroundStation1
	weather_Phenomenon5
	weather_Star6
	weather_Planet7
	weather_Phenomenon8
	weather_Planet9
	weather_Star10
	weather_Star11
	weather_Phenomenon12
	weather_Planet13
	weather_Phenomenon14
	weather_Planet15
	weather_Star16
	weather_Planet17
	weather_Planet18
	weather_Phenomenon19
	weather_Star20
	weather_Phenomenon21
	weather_Planet22
	weather_Star23
	weather_Star24
)
(:init
	(weather_weather-balloon weather_weather-balloon0)
	(weather_sensor-pod weather_sensor-pod0)
	(weather_supports weather_sensor-pod0 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod0 weather_Star2)
	(weather_sensor-pod weather_sensor-pod1)
	(weather_supports weather_sensor-pod1 weather_infrared9)
	(weather_calibration_storm-cell weather_sensor-pod1 weather_Star4)
	(weather_sensor-pod weather_sensor-pod2)
	(weather_supports weather_sensor-pod2 weather_thermograph8)
	(weather_supports weather_sensor-pod2 weather_image2)
	(weather_supports weather_sensor-pod2 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod2 weather_Star4)
	(weather_sensor-pod weather_sensor-pod3)
	(weather_supports weather_sensor-pod3 weather_infrared9)
	(weather_calibration_storm-cell weather_sensor-pod3 weather_Star0)
	(weather_sensor-pod weather_sensor-pod4)
	(weather_supports weather_sensor-pod4 weather_image3)
	(weather_supports weather_sensor-pod4 weather_thermograph8)
	(weather_calibration_storm-cell weather_sensor-pod4 weather_GroundStation3)
	(weather_sensor-pod weather_sensor-pod5)
	(weather_supports weather_sensor-pod5 weather_infrared9)
	(weather_supports weather_sensor-pod5 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod5 weather_GroundStation3)
	(weather_sensor-pod weather_sensor-pod6)
	(weather_supports weather_sensor-pod6 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod6 weather_GroundStation3)
	(weather_sensor-pod weather_sensor-pod7)
	(weather_supports weather_sensor-pod7 weather_thermograph8)
	(weather_supports weather_sensor-pod7 weather_spectrograph6)
	(weather_calibration_storm-cell weather_sensor-pod7 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod8)
	(weather_supports weather_sensor-pod8 weather_spectrograph0)
	(weather_supports weather_sensor-pod8 weather_infrared9)
	(weather_supports weather_sensor-pod8 weather_thermograph7)
	(weather_calibration_storm-cell weather_sensor-pod8 weather_Star2)
	(weather_sensor-pod weather_sensor-pod9)
	(weather_supports weather_sensor-pod9 weather_thermograph7)
	(weather_calibration_storm-cell weather_sensor-pod9 weather_Star4)
	(weather_on_board weather_sensor-pod0 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod1 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod2 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod3 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod4 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod5 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod6 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod7 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod8 weather_weather-balloon0)
	(weather_on_board weather_sensor-pod9 weather_weather-balloon0)
	(weather_battery_avail weather_weather-balloon0)
	(weather_facing weather_weather-balloon0 weather_GroundStation1)
	(weather_weather-balloon weather_weather-balloon1)
	(weather_sensor-pod weather_sensor-pod10)
	(weather_supports weather_sensor-pod10 weather_infrared1)
	(weather_supports weather_sensor-pod10 weather_thermograph8)
	(weather_supports weather_sensor-pod10 weather_spectrograph6)
	(weather_calibration_storm-cell weather_sensor-pod10 weather_Star4)
	(weather_sensor-pod weather_sensor-pod11)
	(weather_supports weather_sensor-pod11 weather_image4)
	(weather_supports weather_sensor-pod11 weather_thermograph7)
	(weather_supports weather_sensor-pod11 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod11 weather_GroundStation3)
	(weather_sensor-pod weather_sensor-pod12)
	(weather_supports weather_sensor-pod12 weather_infrared9)
	(weather_supports weather_sensor-pod12 weather_thermograph8)
	(weather_supports weather_sensor-pod12 weather_infrared5)
	(weather_calibration_storm-cell weather_sensor-pod12 weather_GroundStation3)
	(weather_sensor-pod weather_sensor-pod13)
	(weather_supports weather_sensor-pod13 weather_image2)
	(weather_supports weather_sensor-pod13 weather_infrared1)
	(weather_calibration_storm-cell weather_sensor-pod13 weather_Star4)
	(weather_sensor-pod weather_sensor-pod14)
	(weather_supports weather_sensor-pod14 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod14 weather_GroundStation3)
	(weather_sensor-pod weather_sensor-pod15)
	(weather_supports weather_sensor-pod15 weather_thermograph7)
	(weather_calibration_storm-cell weather_sensor-pod15 weather_Star2)
	(weather_on_board weather_sensor-pod10 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod11 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod12 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod13 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod14 weather_weather-balloon1)
	(weather_on_board weather_sensor-pod15 weather_weather-balloon1)
	(weather_battery_avail weather_weather-balloon1)
	(weather_facing weather_weather-balloon1 weather_Phenomenon19)
	(weather_weather-balloon weather_weather-balloon2)
	(weather_sensor-pod weather_sensor-pod16)
	(weather_supports weather_sensor-pod16 weather_infrared9)
	(weather_supports weather_sensor-pod16 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod16 weather_Star4)
	(weather_sensor-pod weather_sensor-pod17)
	(weather_supports weather_sensor-pod17 weather_infrared5)
	(weather_calibration_storm-cell weather_sensor-pod17 weather_Star0)
	(weather_sensor-pod weather_sensor-pod18)
	(weather_supports weather_sensor-pod18 weather_infrared9)
	(weather_calibration_storm-cell weather_sensor-pod18 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod19)
	(weather_supports weather_sensor-pod19 weather_infrared5)
	(weather_supports weather_sensor-pod19 weather_image2)
	(weather_calibration_storm-cell weather_sensor-pod19 weather_GroundStation3)
	(weather_on_board weather_sensor-pod16 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod17 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod18 weather_weather-balloon2)
	(weather_on_board weather_sensor-pod19 weather_weather-balloon2)
	(weather_battery_avail weather_weather-balloon2)
	(weather_facing weather_weather-balloon2 weather_Phenomenon14)
	(weather_weather-balloon weather_weather-balloon3)
	(weather_sensor-pod weather_sensor-pod20)
	(weather_supports weather_sensor-pod20 weather_image2)
	(weather_supports weather_sensor-pod20 weather_image3)
	(weather_supports weather_sensor-pod20 weather_image4)
	(weather_calibration_storm-cell weather_sensor-pod20 weather_GroundStation1)
	(weather_sensor-pod weather_sensor-pod21)
	(weather_supports weather_sensor-pod21 weather_image3)
	(weather_supports weather_sensor-pod21 weather_thermograph8)
	(weather_supports weather_sensor-pod21 weather_infrared5)
	(weather_calibration_storm-cell weather_sensor-pod21 weather_Star2)
	(weather_on_board weather_sensor-pod20 weather_weather-balloon3)
	(weather_on_board weather_sensor-pod21 weather_weather-balloon3)
	(weather_battery_avail weather_weather-balloon3)
	(weather_facing weather_weather-balloon3 weather_Star10)
	(weather_weather-balloon weather_weather-balloon4)
	(weather_sensor-pod weather_sensor-pod22)
	(weather_supports weather_sensor-pod22 weather_thermograph8)
	(weather_supports weather_sensor-pod22 weather_infrared5)
	(weather_calibration_storm-cell weather_sensor-pod22 weather_Star4)
	(weather_sensor-pod weather_sensor-pod23)
	(weather_supports weather_sensor-pod23 weather_thermograph8)
	(weather_supports weather_sensor-pod23 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod23 weather_Star2)
	(weather_sensor-pod weather_sensor-pod24)
	(weather_supports weather_sensor-pod24 weather_thermograph8)
	(weather_calibration_storm-cell weather_sensor-pod24 weather_Star2)
	(weather_sensor-pod weather_sensor-pod25)
	(weather_supports weather_sensor-pod25 weather_infrared5)
	(weather_calibration_storm-cell weather_sensor-pod25 weather_Star2)
	(weather_sensor-pod weather_sensor-pod26)
	(weather_supports weather_sensor-pod26 weather_image3)
	(weather_calibration_storm-cell weather_sensor-pod26 weather_Star4)
	(weather_sensor-pod weather_sensor-pod27)
	(weather_supports weather_sensor-pod27 weather_image2)
	(weather_supports weather_sensor-pod27 weather_infrared9)
	(weather_calibration_storm-cell weather_sensor-pod27 weather_GroundStation3)
	(weather_sensor-pod weather_sensor-pod28)
	(weather_supports weather_sensor-pod28 weather_spectrograph0)
	(weather_supports weather_sensor-pod28 weather_image4)
	(weather_supports weather_sensor-pod28 weather_thermograph7)
	(weather_calibration_storm-cell weather_sensor-pod28 weather_GroundStation1)
	(weather_on_board weather_sensor-pod22 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod23 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod24 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod25 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod26 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod27 weather_weather-balloon4)
	(weather_on_board weather_sensor-pod28 weather_weather-balloon4)
	(weather_battery_avail weather_weather-balloon4)
	(weather_facing weather_weather-balloon4 weather_Star16)
	(weather_spectrum weather_spectrograph6)
	(weather_spectrum weather_infrared1)
	(weather_spectrum weather_thermograph8)
	(weather_spectrum weather_infrared5)
	(weather_spectrum weather_image3)
	(weather_spectrum weather_infrared9)
	(weather_spectrum weather_image2)
	(weather_spectrum weather_thermograph7)
	(weather_spectrum weather_image4)
	(weather_spectrum weather_spectrograph0)
	(weather_wind-sector weather_Star0)
	(weather_wind-sector weather_Star2)
	(weather_wind-sector weather_Star4)
	(weather_wind-sector weather_GroundStation3)
	(weather_wind-sector weather_GroundStation1)
	(weather_wind-sector weather_Phenomenon5)
	(weather_wind-sector weather_Star6)
	(weather_wind-sector weather_Planet7)
	(weather_wind-sector weather_Phenomenon8)
	(weather_wind-sector weather_Planet9)
	(weather_wind-sector weather_Star10)
	(weather_wind-sector weather_Star11)
	(weather_wind-sector weather_Phenomenon12)
	(weather_wind-sector weather_Planet13)
	(weather_wind-sector weather_Phenomenon14)
	(weather_wind-sector weather_Planet15)
	(weather_wind-sector weather_Star16)
	(weather_wind-sector weather_Planet17)
	(weather_wind-sector weather_Planet18)
	(weather_wind-sector weather_Phenomenon19)
	(weather_wind-sector weather_Star20)
	(weather_wind-sector weather_Phenomenon21)
	(weather_wind-sector weather_Planet22)
	(weather_wind-sector weather_Star23)
	(weather_wind-sector weather_Star24)
)
(:goal (and
	(weather_facing weather_weather-balloon1 weather_Phenomenon19)
	(weather_have_image weather_Phenomenon5 weather_thermograph8)
	(weather_have_image weather_Phenomenon5 weather_spectrograph0)
	(weather_have_image weather_Phenomenon5 weather_image3)
	(weather_have_image weather_Star6 weather_spectrograph0)
	(weather_have_image weather_Star6 weather_spectrograph6)
	(weather_have_image weather_Star6 weather_image3)
	(weather_have_image weather_Planet7 weather_spectrograph6)
	(weather_have_image weather_Planet7 weather_infrared5)
	(weather_have_image weather_Planet7 weather_image2)
	(weather_have_image weather_Phenomenon8 weather_spectrograph6)
	(weather_have_image weather_Phenomenon8 weather_infrared5)
	(weather_have_image weather_Phenomenon8 weather_thermograph7)
	(weather_have_image weather_Planet9 weather_spectrograph6)
	(weather_have_image weather_Star10 weather_spectrograph6)
	(weather_have_image weather_Star11 weather_thermograph7)
	(weather_have_image weather_Star11 weather_image4)
	(weather_have_image weather_Star11 weather_image3)
	(weather_have_image weather_Phenomenon12 weather_image4)
	(weather_have_image weather_Planet13 weather_infrared5)
	(weather_have_image weather_Planet13 weather_spectrograph6)
	(weather_have_image weather_Planet13 weather_image2)
	(weather_have_image weather_Phenomenon14 weather_thermograph7)
	(weather_have_image weather_Planet15 weather_image3)
	(weather_have_image weather_Star16 weather_image3)
	(weather_have_image weather_Star16 weather_image4)
	(weather_have_image weather_Planet18 weather_infrared9)
	(weather_have_image weather_Planet18 weather_infrared5)
	(weather_have_image weather_Planet18 weather_thermograph7)
	(weather_have_image weather_Phenomenon19 weather_image2)
	(weather_have_image weather_Phenomenon19 weather_image4)
	(weather_have_image weather_Star20 weather_spectrograph0)
	(weather_have_image weather_Phenomenon21 weather_image4)
	(weather_have_image weather_Phenomenon21 weather_image2)
	(weather_have_image weather_Phenomenon21 weather_thermograph7)
	(weather_have_image weather_Planet22 weather_image2)
	(weather_have_image weather_Planet22 weather_spectrograph6)
	(weather_have_image weather_Star23 weather_image2)
	(weather_have_image weather_Star23 weather_infrared9)
	(weather_have_image weather_Star24 weather_spectrograph6)
	(weather_have_image weather_Star24 weather_infrared5)
))

)
