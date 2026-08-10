You are in charge of a team of submarines exploring oceanic trenches, collecting samples, and scanning for anomalies, while maintaining communication with a mothership.

Initially:
- Trenches abyss_trench0, abyss_trench1, abyss_trench2, and abyss_trench3 are all visible from each other in various combinations.
- Coral specimens are located at abyss_trench0, abyss_trench1, and abyss_trench2.
- A sediment specimen is located at abyss_trench2.
- The mothership, abyss_general, is at abyss_trench0 and its communication channel is free.
- Submarine abyss_submarine0 is at abyss_trench1, available, has an empty cargo bay abyss_submarine0cargo-bay, and is equipped for sediment analysis, coral analysis, and imaging. It can traverse between abyss_trench1 and abyss_trench0, and between abyss_trench1 and abyss_trench3.
- Submarine abyss_submarine1 is at abyss_trench3, available, has an empty cargo bay abyss_submarine1cargo-bay, and is equipped for sediment analysis, coral analysis, and imaging. It can traverse between abyss_trench3 and abyss_trench0, abyss_trench3 and abyss_trench2, and abyss_trench0 and abyss_trench1.
- Sonar abyss_sonar0 is on board abyss_submarine0, calibrated for abyss_anomaly1, and supports abyss_low_res mode.
- Sonar abyss_sonar1 is on board abyss_submarine1, calibrated for abyss_anomaly0, and supports abyss_colour, abyss_high_res, and abyss_low_res modes.
- Anomalies abyss_anomaly0 and abyss_anomaly1 are visible from abyss_trench0 and abyss_trench1.

Your goal is to:
- Upload sediment data from abyss_trench2 to the mothership.
- Upload coral data from abyss_trench0 to the mothership.
- Scan abyss_anomaly0 with abyss_colour mode and upload the scan data to the mothership.