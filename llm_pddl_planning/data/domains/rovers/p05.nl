You control two rovers (rover0 and rover1) on a planetary surface with the mission to collect samples, capture images, and transmit data back to a lander.

Initially:
- The lander is located at waypoint3, and the communication channel with the lander is free.
- Rover0 is equipped for rock analysis and imaging, is available, and is located at waypoint0 with an empty store (rover0store).
- Rover1 is equipped for soil analysis and imaging, is available, and is located at waypoint0 with an empty store (rover1store).
- Rover0 can traverse paths between waypoint0 and waypoint1, and between waypoint0 and waypoint3.
- Rover1 can traverse paths between waypoint0 and waypoint1, between waypoint1 and waypoint2, and between waypoint1 and waypoint3.
- There are three cameras (camera0, camera1, and camera2):
  - Camera0 is on board rover1, can capture high_res and low_res images, and has objective1 as a calibration target.
  - Camera1 is on board rover1, can capture colour and high_res images, and has objective1 as a calibration target.
  - Camera2 is on board rover0, can capture colour, high_res, and low_res images, and has objective1 as a calibration target.
- Soil samples are located at waypoints 1, 2, and 3.
- Rock samples are located at waypoints 0 and 1.
- Objectives 0, 1, and 2 are visible from various waypoints.
- Visibility relationships between waypoints are established, allowing for navigation and data communication.

Your goal is to achieve the following:
- Communicate soil data from waypoints 1 and 2 to the lander.
- Communicate rock data from waypoints 0 and 1 to the lander.
- Communicate image data of objective0 in high_res and colour, and objective2 in high_res to the lander.