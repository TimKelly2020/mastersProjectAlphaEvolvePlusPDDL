You control two rovers (rover0 and rover1) on a planetary surface with the mission to collect data and communicate it back to a lander.

Initially:
- The lander is located at waypoint3, and the communication channel with the lander is free.
- Rover0 is at waypoint1, available, with an empty store (rover0store), equipped for rock analysis and imaging. It can traverse paths between waypoint1 and waypoints 0, 4, 2, 3, 5.
- Rover1 is at waypoint4, available, with an empty store (rover1store), equipped for soil analysis and imaging. It can traverse paths between waypoint4 and waypoints 1, 3, 5, and between waypoint1 and waypoint0, and between waypoint5 and waypoint2.
- Cameras are on board the rovers: camera0 and camera1 on rover0, and camera2 on rover1. Each camera has a calibration target (objective0 for camera0 and camera2, objective1 for camera1) and supports specific modes (colour and low_res for camera0 and camera1, colour and high_res for camera2).
- Soil and rock samples are located at waypoints 0, 1, 2, 3, 4, and 5.
- Objectives 0 and 1 are visible from all waypoints.
- Visibility relationships between waypoints are established, allowing for navigation and data communication.

Your goal is to achieve the following:
- Communicate soil data from waypoints 5, 1, 4, and 2 to the lander.
- Communicate rock data from waypoints 0, 2, and 3 to the lander.
- Communicate image data of objective0 in colour, objective1 in low_res, and objective0 in low_res to the lander.