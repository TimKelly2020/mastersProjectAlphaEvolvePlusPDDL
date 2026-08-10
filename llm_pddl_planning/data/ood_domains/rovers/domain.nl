The Rover domain is designed to simulate the operations of rovers on a planetary surface, such as Mars. The rovers are tasked with navigating the terrain, collecting soil and rock samples, capturing images, and communicating the collected data back to a lander. The domain includes actions for moving the rover, analyzing soil and rock samples, taking images, calibrating cameras, and communicating data.

The actions defined in this domain include:

1. navigate: This action allows a rover to move from one waypoint to another if the rover can traverse the path between the waypoints, the rover is available, and the destination waypoint is visible from the current location. The effect is that the rover is no longer at the starting waypoint and is now at the destination waypoint.

2. sample_soil: This action allows a rover to collect a soil sample from a waypoint. The preconditions are that the rover is at the waypoint with the soil sample, the rover is equipped for soil analysis, and the rover's store is empty. The effect is that the store is now full, the rover has a soil analysis from that waypoint, and the soil sample is no longer at the waypoint.

3. sample_rock: This action allows a rover to collect a rock sample from a waypoint. The preconditions are that the rover is at the waypoint with the rock sample, the rover is equipped for rock analysis, and the rover's store is empty. The effect is that the store is now full, the rover has a rock analysis from that waypoint, and the rock sample is no longer at the waypoint.

4. drop: This action allows a rover to empty its store. The precondition is that the rover's store is full. The effect is that the store is now empty.

5. calibrate: This action calibrates a camera on board a rover for a specific objective. The preconditions are that the rover is equipped for imaging, the camera has the objective as a calibration target, the rover is at a waypoint from which the objective is visible, and the camera is on board the rover. The effect is that the camera is now calibrated.

6. take_image: This action allows a rover to take an image of an objective using a calibrated camera in a specific mode. The preconditions are that the camera is calibrated, on board the rover, the rover is equipped for imaging, the camera supports the mode, the objective is visible from the rover's waypoint, and the rover is at that waypoint. The effect is that the rover now has an image of the objective in the specified mode, and the camera is no longer calibrated.

7. communicate_soil_data: This action transmits soil data from a rover to a lander. The preconditions are that the rover is at a waypoint from which the lander's waypoint is visible, the rover has soil analysis data, the rover is available, and the communication channel with the lander is free. The effect is that the soil data has been communicated, and the rover is available again after the communication.

8. communicate_rock_data: This action transmits rock data from a rover to a lander. The preconditions are that the rover is at a waypoint from which the lander's waypoint is visible, the rover has rock analysis data, the rover is available, and the communication channel with the lander is free. The effect is that the rock data has been communicated, and the rover is available again after the communication.

9. communicate_image_data: This action transmits image data from a rover to a lander. The preconditions are that the rover is at a waypoint from which the lander's waypoint is visible, the rover has image data of an objective in a specific mode, the rover is available, and the communication channel with the lander is free. The effect is that the image data has been communicated, and the rover is available again after the communication.

The goal of the problem is to have all specified soil and rock data communicated to the lander, as well as images of various objectives in different modes.