You control a team of four rovers (rover0, rover1, rover2, rover3) on a planetary surface with the mission to collect data and communicate it back to a lander.

Initially:
- The lander, general, is located at waypoint1, and the communication channel with the lander is free.
- Rover0 is at waypoint4, available, with an empty store rover0store, and is equipped for both soil and rock analysis.
- Rover1 is at waypoint0, available, with an empty store rover1store, and is equipped for soil analysis and imaging.
- Rover2 is at waypoint3, available, with an empty store rover2store, and is equipped for rock analysis and imaging.
- Rover3 is at waypoint1, available, with an empty store rover3store, and is equipped for soil analysis, rock analysis, and imaging.
- Each rover can traverse specific paths between waypoints, which are visible to each other as defined by the visibility relationships.
- Soil samples are located at waypoints 0, 3, 4, and 6.
- Rock samples are located at waypoints 0, 1, 3, 4, and 6.
- There are six cameras (camera0 to camera5), each on board a rover, with specific calibration targets and supported modes.
- Objectives (objective0 to objective3) are visible from various waypoints.

Your goal is to achieve the following:
- Communicate soil data from waypoints 6, 0, 3, and 4 to the lander.
- Communicate rock data from waypoints 4, 3, 0, and 1 to the lander.
- Communicate image data of objective3 in colour, objective2 in colour, and objective3 in low_res to the lander.