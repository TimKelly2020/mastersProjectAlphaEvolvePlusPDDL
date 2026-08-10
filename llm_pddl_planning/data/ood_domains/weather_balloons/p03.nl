You are operating a fleet of weather balloons, each equipped with sensor pods that can capture readings of various weather phenomena. The balloons can drift between wind sectors, and the sensor pods can be energized, de-energized, zeroed, and used to capture readings.

Initially:
- There are seven weather balloons (weather_weather-balloon0 to weather_weather-balloon6) and eighteen sensor pods (weather_sensor-pod0 to weather_sensor-pod17).
- Each sensor pod supports specific spectrums (weather_image1, weather_spectrograph2, weather_infrared0) and is calibrated for certain storm cells (weather_Star0 to weather_Star2).
- Each weather balloon has sensor pods on board and available battery power.
- The weather balloons are facing various wind sectors (weather_Star50, weather_Planet17, weather_Planet14, weather_Star3, weather_Star2, weather_Planet33, weather_Star0).
- There are numerous wind sectors, each representing a different weather phenomenon or celestial body (weather_Star2 to weather_Star52, weather_Planet14 to weather_Planet51, weather_Phenomenon5 to weather_Phenomenon44).

Your goal is to:
- Have weather_weather-balloon0 face weather_Star10.
- Have weather_weather-balloon1 face weather_Phenomenon34.
- Have weather_weather-balloon3 face weather_Star2.
- Have weather_weather-balloon4 face weather_Planet14.
- Capture images of various phenomena with the appropriate sensor pods, ensuring that each phenomenon has an image captured with the correct spectrum sensor. For example:
  - Capture an image of weather_Star3 with weather_infrared0.
  - Capture an image of weather_Star4 with weather_spectrograph2.
  - Capture an image of weather_Phenomenon5 with weather_spectrograph2.
  - And so on for each listed phenomenon and sensor spectrum combination, up to weather_Star52 with weather_image1.