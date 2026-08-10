You control two rovers on a planetary surface with the mission to collect samples, capture images, and transmit data back to a lander.

Initially:
- The lander is located at waypoint2, and the communication channel with the lander is free.
- There are two rovers, rover0 and rover1, each with an associated empty store (rover0store and rover1store).
- Rover0 is equipped for soil analysis and imaging, and is located at waypoint3. It can traverse the path between waypoint3 and waypoint1.
- Rover1 is equipped for soil analysis, rock analysis, and imaging, and is located at waypoint2. It can traverse paths between waypoint2 and waypoint1, waypoint2 and waypoint3, and waypoint1 and waypoint0.
- There are three cameras (camera0 to camera2):
  - Camera0 is on board rover1, calibrated for objective0, and supports colour and high_res modes.
  - Camera1 is on board rover0, calibrated for objective0, and supports colour and low_res modes.
  - Camera2 is on board rover0, calibrated for objective1, and supports low_res mode.
- Soil samples are located at waypoints 2 and 3, and rock samples are at waypoint1 and waypoint3.
- Objectives 0, 1, and 2 are visible from various waypoints.
- Visibility relationships between waypoints are established, allowing for navigation and data communication.

Your goal is to achieve the following:
- Communicate soil data from waypoint3 to the lander.
- Communicate rock data from waypoint1 to the lander.
- Communicate image data of objective0 in high_res to the lander.