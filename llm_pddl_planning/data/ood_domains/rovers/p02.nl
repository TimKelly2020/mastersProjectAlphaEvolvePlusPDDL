You control a single rover on a planetary surface with the mission to collect samples, capture images, and transmit data back to a lander.

Initially:
- The lander, named general, is located at waypoint1, and the communication channel with the lander is free.
- Rover0 is at waypoint0 with an empty store named rover0store.
- Rover0 is equipped for soil analysis, rock analysis, and imaging.
- Rover0 can traverse paths between waypoint0 and waypoint1, waypoint0 and waypoint2, and waypoint0 and waypoint3.
- There are two cameras on board rover0:
  - Camera0 is calibrated for objective0 and supports colour, high_res, and low_res modes.
  - Camera1 is calibrated for objective1 and supports high_res mode.
- Soil and rock samples are located at waypoint0.
- Objective0 is visible from waypoint0, and objective1 is visible from waypoints 0, 1, and 2.
- Visibility relationships between waypoints are established, allowing for navigation and data communication.

Your goal is to achieve the following:
- Communicate soil data from waypoint0 to the lander.
- Communicate rock data from waypoint0 to the lander.
- Communicate image data of objective1 in low_res mode to the lander.