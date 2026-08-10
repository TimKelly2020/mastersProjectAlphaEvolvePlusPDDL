You are operating a fleet of weather balloons, each equipped with sensor pods that can capture readings of various weather phenomena. The balloons can drift between wind sectors, and the sensor pods can be energized, de-energized, zeroed, and used to capture readings.

Initially:
- There are seven weather balloons (weather_weather-balloon0 to weather_weather-balloon6) and fifteen sensor pods (weather_sensor-pod0 to weather_sensor-pod14).
- Each sensor pod supports specific spectrums (weather_infrared0, weather_infrared1, weather_thermograph2) and is calibrated for a particular storm cell (e.g., weather_Star0, weather_Star2, weather_GroundStation1).
- Each weather balloon has one or more sensor pods on board and has available battery power.
- Each weather balloon is facing a specific wind sector (e.g., weather_weather-balloon0 is facing weather_Planet21).
- There are various wind sectors and phenomena, each identified by unique names (e.g., weather_Star0, weather_Phenomenon8).
- Each spectrum type is defined (weather_infrared0, weather_infrared1, weather_thermograph2).

Your goal is to achieve the following:
- Weather balloons must face specific wind sectors:
  - weather_weather-balloon0 must face weather_Planet29.
  - weather_weather-balloon1 must face weather_GroundStation1.
  - weather_weather-balloon5 must face weather_Phenomenon69.
  - weather_weather-balloon6 must face weather_Planet68.
- Capture images (readings) of various phenomena using sensor pods that support the required spectrum:
  - Capture an image of weather_Planet3 with a sensor pod supporting weather_infrared1.
  - Capture an image of weather_Star4 with a sensor pod supporting weather_infrared1.
  - Capture an image of weather_Planet5 with a sensor pod supporting weather_thermograph2.
  - Capture an image of weather_Star6 with a sensor pod supporting weather_infrared1.
  - Capture an image of weather_Star7 with a sensor pod supporting weather_infrared0.
  - Capture an image of weather_Phenomenon8 with a sensor pod supporting weather_thermograph2.
  - ... (and so on for each specified wind sector and corresponding spectrum).
- Ensure that all specified wind sectors have their corresponding phenomena captured with the appropriate sensor pod spectrum.