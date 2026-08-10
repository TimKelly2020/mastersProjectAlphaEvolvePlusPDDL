You are operating a fleet of weather balloons, each equipped with sensor pods that can capture readings of various weather phenomena.

Initially:
- There are multiple weather balloons, each identified as weather_weather-balloon0 through weather_weather-balloon9.
- Each weather balloon has one or more sensor pods on board, identified as weather_sensor-pod0 through weather_sensor-pod23.
- Sensor pods support different types of readings, such as weather_thermograph1, weather_thermograph2, weather_image0, and weather_spectrograph3.
- Sensor pods are calibrated for specific storm cells, such as weather_Star0, weather_Star3, weather_Star4, etc.
- Each weather balloon has available battery power and is facing a specific wind sector, such as weather_Planet23, weather_GroundStation1, etc.
- There are various wind sectors, each identified as weather_Star0 through weather_Planet102, and weather_Phenomenon5 through weather_Phenomenon104.
- Each wind sector can be a star, planet, ground station, or phenomenon.
- Sensor pods can capture images (readings) of phenomena if they are zeroed, energized, and support the spectrum of the phenomenon being observed.

Your goal is to achieve the following:
- Weather balloon weather_weather-balloon8 must be facing wind sector weather_Phenomenon57.
- Capture images of various phenomena with specific sensor pods that support the required spectrum. For example:
  - Capture an image of weather_Phenomenon5 with a sensor pod supporting weather_thermograph1.
  - Capture an image of weather_Star6 with a sensor pod supporting weather_thermograph1.
  - Capture an image of weather_Star7 with a sensor pod supporting weather_spectrograph3.
  - And so on for each listed phenomenon and the corresponding sensor pod that supports the required spectrum for capturing an image of that phenomenon.
  
The list of phenomena and the corresponding sensor pod spectrum requirements are extensive, covering a wide range of phenomena from weather_Phenomenon5 to weather_Phenomenon104, and stars, planets, and ground stations from weather_Star0 to weather_Planet102. Each phenomenon must be captured with a sensor pod that supports the appropriate spectrum for that phenomenon.