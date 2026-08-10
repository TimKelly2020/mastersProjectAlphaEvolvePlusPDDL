You control a team of three rovers (rover0, rover1, and rover2) on a planetary surface with the mission to collect data and communicate it back to a lander named "general".

Initially:
- The lander is located at waypoint3, and the communication channel with the lander is free.
- Rover0 is equipped for soil analysis, rock analysis, and imaging. It is located at waypoint2 with an empty store (rover0store) and can traverse paths to waypoints 0, 1, 3, and 5.
- Rover1 is equipped for rock analysis and is located at waypoint3 with an empty store (rover1store). It can traverse paths to waypoints 0, 2, and 4.
- Rover2 is equipped for soil analysis, rock analysis, and imaging. It is located at waypoint4 with an empty store (rover2store) and can traverse paths to waypoints 0, 1, 3, and 5.
- There are two cameras (camera0 and camera1). Camera0 is on board rover0, can capture colour and high_res images, and has objective0 as its calibration target. Camera1 is on board rover2, can capture high_res images, and has objective1 as its calibration target.
- Soil samples are located at waypoints 1 and 4. Rock samples are located at waypoints 2, 3, 4, and 5.
- Objectives 0 and 1 are visible from multiple waypoints.
- Visibility relationships between waypoints are established, allowing for navigation and data communication.

Your goal is to achieve the following:
- Communicate soil data from waypoints 4 and 1 to the lander.
- Communicate rock data from waypoints 3, 2, and 4 to the lander.
- Communicate high_res image data of objective0 to the lander.