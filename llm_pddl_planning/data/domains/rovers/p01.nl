You control a single rover on a planetary surface with the mission to collect samples, capture images, and transmit data back to a lander.

Initially:
- The lander is located at waypoint0, and the communication channel with the lander is free.
- Rover0 is located at waypoint3, equipped for soil analysis, rock analysis, and imaging, and has an empty store (rover0store).
- Rover0 can traverse paths between waypoint3 and waypoint0, waypoint3 and waypoint1, and waypoint1 and waypoint2.
- Camera0 is on board rover0, calibrated for objective1, and supports colour and high_res modes.
- Soil samples are located at waypoints 0, 2, and 3.
- Rock samples are located at waypoints 1, 2, and 3.
- Objectives 0 and 1 are visible from all waypoints (0, 1, 2, and 3).
- Waypoints 0, 1, 2, and 3 are mutually visible.

Your goal is to achieve the following:
- Communicate soil data from waypoint2 to the lander.
- Communicate rock data from waypoint3 to the lander.
- Communicate image data of objective1 in high_res to the lander.