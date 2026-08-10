You control a team of four rovers (rover0 to rover3) on a planetary surface with the mission to collect samples, capture images, and transmit data back to a lander.

Initially:
- The lander is located at waypoint4, and the communication channel with the lander is free.
- Rovers are equipped with different capabilities and are located at various waypoints:
  - rover0 is at waypoint5, equipped for imaging, and can traverse to waypoints 0, 1, 2, and 6.
  - rover1 is at waypoint2, equipped for rock analysis and imaging, and can traverse to waypoints 0, 1, 5, and 6.
  - rover2 is at waypoint0, equipped for soil analysis and imaging, and can traverse to waypoints 1, 3, and 6.
  - rover3 is at waypoint2, equipped for soil analysis and imaging, and can traverse to waypoints 0, 1, and 6.
- There are five cameras (camera0 to camera4), each on board a rover, with specific calibration targets and supported modes.
- Soil and rock samples are located at waypoints 0, 1, 3, 4, 5, and 6.
- Visibility relationships between waypoints are established, allowing for navigation and data communication.
- Objectives (objective0 to objective2) are visible from multiple waypoints.

Your goal is to achieve the following:
- Communicate soil data from waypoints 6, 4, and 0 to the lander.
- Communicate rock data from waypoints 6, 0, and 3 to the lander.
- Communicate image data of objective2 in low_res and colour to the lander.