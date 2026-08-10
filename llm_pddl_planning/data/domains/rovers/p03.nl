You control two rovers on a planetary surface with the mission to collect samples, capture images, and transmit data back to a lander.

Initially:
- The lander is located at waypoint0, and the communication channel with the lander is free.
- There are two rovers, rover0 and rover1, each with an associated empty store (rover0store and rover1store).
- Rover0 is equipped for soil analysis, rock analysis, and imaging, and is located at waypoint1.
- Rover1 is equipped for soil analysis, rock analysis, and imaging, and is located at waypoint3.
- Rover0 can traverse the path between waypoint1 and waypoint0, and between waypoint1 and waypoint3.
- Rover1 can traverse the path between waypoint3 and waypoint0, between waypoint3 and waypoint2, and between waypoint0 and waypoint1.
- There are two cameras, camera0 on board rover0 and camera1 on board rover1. Camera0 has objective1 as a calibration target and supports low_res mode. Camera1 has objective0 as a calibration target and supports colour, high_res, and low_res modes.
- Rock samples are located at waypoints 0 and 1, and a soil sample is located at waypoint2. Waypoint2 also has a rock sample.
- Objectives 0 and 1 are visible from waypoints 0 and 1.
- Visibility relationships between waypoints are established, allowing for navigation and data communication.

Your goal is to achieve the following:
- Communicate soil data from waypoint2 to the lander.
- Communicate rock data from waypoint0 to the lander.
- Communicate image data of objective0 in colour mode to the lander.