You control a team of four rovers (rover0, rover1, rover2, rover3) on a planetary surface, each with specific capabilities for soil analysis, rock analysis, and imaging. The rovers are tasked with navigating the terrain, collecting samples, capturing images, and transmitting data back to a lander.

Initially:
- The lander is located at waypoint0, and the communication channel with the lander is free.
- Rover0 is equipped for soil and rock analysis and is located at waypoint2 with an empty store (rover0store). It can traverse paths between waypoint2 and waypoints 0, 3, 4, as well as between waypoint0 and waypoint1, and between waypoint3 and waypoint5.
- Rover1 is equipped for rock analysis and imaging and is located at waypoint2 with an empty store (rover1store). It can traverse paths between waypoint2 and waypoints 0, 3, 5, as well as between waypoint0 and waypoint1, and between waypoint3 and waypoint4.
- Rover2 is equipped for rock analysis and imaging and is located at waypoint2 with an empty store (rover2store). It can traverse paths between waypoint2 and waypoints 0, 1, 4, 5, as well as between waypoint0 and waypoint3.
- Rover3 is equipped for soil analysis, rock analysis, and imaging and is located at waypoint3 with an empty store (rover3store). It can traverse paths between waypoint3 and waypoints 0, 2, 4, as well as between waypoint0 and waypoint1, and between waypoint2 and waypoint5.
- Cameras (camera0 to camera3) are on board the rovers, each with specific calibration targets and supported modes.
- Soil samples are located at waypoints 1, 3, and 4. Rock samples are located at waypoints 2, 3, 4, and 5.
- Objectives (objective0 to objective2) are visible from various waypoints.

Your goal is to achieve the following:
- Communicate soil data from waypoints 1, 3, and 4 to the lander.
- Communicate rock data from waypoints 5 and 4 to the lander.
- Communicate image data of objective0 in low_res and high_res, and objective2 in low_res to the lander.