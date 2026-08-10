You are operating a fleet of weather balloons equipped with sensor pods to capture readings of various weather phenomena.

Initially:
- There are five weather balloons (weather_weather-balloon0 to weather_weather-balloon4) and ten sensor pods (weather_sensor-pod0 to weather_sensor-pod9).
- Each sensor pod supports capturing images in specific spectrums (weather_infrared0, weather_infrared1, weather_image2).
- Sensor pods are calibrated for storm cells at specific ground stations or stars (e.g., weather_sensor-pod0 is calibrated for weather_GroundStation2).
- All sensor pods are on board their respective weather balloons.
- Each weather balloon has available battery power.
- Weather balloons are facing specific wind sectors (e.g., weather_weather-balloon0 is facing weather_Planet50).
- There are numerous wind sectors, each representing a different location in the sky (e.g., weather_Star0, weather_GroundStation2, etc.).
- There are various weather phenomena that need to be captured (e.g., weather_Phenomenon5, weather_Phenomenon6, etc.).

Your goal is to:
- Have weather_weather-balloon1 face weather_Planet46.
- Have weather_weather-balloon2 face weather_Phenomenon48.
- Capture images of specific weather phenomena with the appropriate sensor pods in the correct spectrums. For example, capture an image of weather_Planet3 with a sensor pod that supports weather_infrared0, and similarly for other phenomena and spectrums listed in the goal conditions.

To achieve these goals, you will need to drift the weather balloons to the correct wind sectors, energize and de-energize sensor pods as needed, zero the sensors for calibration, and capture the readings of the weather phenomena.