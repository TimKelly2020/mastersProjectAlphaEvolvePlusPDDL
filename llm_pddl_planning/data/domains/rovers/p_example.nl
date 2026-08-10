You control a team of rovers on a planetary surface tasked with various scientific objectives, including collecting soil and rock samples, capturing images, and transmitting data back to a lander.

Initially:
- The lander is located at waypoint84, and the communication channel with the lander is free.
- There are 14 rovers (rover0 to rover13), each with an associated empty store (rover0store to rover13store).
- Each rover has specific equipment and capabilities for soil analysis, rock analysis, and imaging.
- Rovers are located at different waypoints, and each rover can traverse specific paths between waypoints.
- There are 15 cameras (camera0 to camera15), each on board a rover, with specific calibration targets and supported modes.
- Various objectives (objective0 to objective13) are visible from multiple waypoints.
- Soil and rock samples are located at specific waypoints.
- Visibility relationships between waypoints are established, allowing for navigation and data communication.

Your goal is to achieve the following:
- Communicate soil data from waypoints 21, 62, 89, 80, 58, 77, 1, 3, 19, 5, 60, 42, 7, 14, 57, 31, 65, 50, 90, 85, 45, 78, 20, 6, 43, 74, 13, 2, 69, 23, 76, 34, 92, 8, 91, and 82 to the lander.
- Communicate rock data from waypoints 8, 3, 78, 67, 55, 45, 61, 23, 15, 37, 17, 11, 91, 77, 56, 74 to the lander.
- Communicate image data of objective11 in low_res, objective10 in low_res, objective13 in low_res, objective2 in low_res, objective12 in high_res, objective4 in colour, objective6 in high_res, objective13 in high_res, objective3 in colour, objective1 in high_res, and objective12 in low_res to the lander.