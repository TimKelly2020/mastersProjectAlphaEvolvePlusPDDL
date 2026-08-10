You are operating a fleet of weather balloons, each equipped with sensor pods capable of capturing readings of various weather phenomena. The balloons can drift between wind sectors, and the sensor pods can be energized, de-energized, zeroed, and used to capture readings.

Initially:
- There are multiple weather balloons, each identified as weather_weather-balloon0 through weather_weather-balloon7.
- Each weather balloon has onboard sensor pods, identified as weather_sensor-pod0 through weather_sensor-pod19.
- Sensor pods support different spectrums, such as weather_infrared1, weather_infrared3, weather_thermograph2, and weather_spectrograph0.
- Sensor pods are calibrated for specific storm cells, corresponding to various wind sectors like weather_Star0, weather_Star1, weather_GroundStation3, and weather_Star2.
- Each weather balloon is facing a specific wind sector, such as weather_Star33, weather_Phenomenon13, weather_Star31, and others.
- All weather balloons have available battery power.
- There are numerous wind sectors, each identified as weather_Star0 through weather_Phenomenon73.
- There are various spectrums supported by the sensor pods, including weather_infrared3, weather_infrared1, weather_thermograph2, and weather_spectrograph0.

Your goal is to achieve the following:
- Weather balloons must face specific wind sectors:
  - weather_weather-balloon3 facing weather_Planet34
  - weather_weather-balloon4 facing weather_Phenomenon12
  - weather_weather-balloon6 facing weather_Planet41
  - weather_weather-balloon7 facing weather_Star6
- Capture images (readings) of specific weather phenomena using sensor pods that support the appropriate spectrum. For example:
  - Capture an image of weather_Planet4 with weather_thermograph2
  - Capture an image of weather_Planet5 with weather_spectrograph0
  - Capture an image of weather_Star6 with weather_thermograph2
  - ... (and so on for each listed phenomenon and corresponding sensor spectrum)
- The list of phenomena and corresponding spectrums for image capture extends to weather_Phenomenon73 with weather_thermograph2, covering a wide range of combinations as specified in the goal conditions.