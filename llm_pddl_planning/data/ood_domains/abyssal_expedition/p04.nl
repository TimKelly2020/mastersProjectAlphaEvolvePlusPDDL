You are in charge of a team of submarines exploring oceanic trenches, collecting samples, and scanning for anomalies. The submarines can communicate with a mothership and are equipped with various instruments for different tasks.

Initially:
- Trenches abyss_trench0, abyss_trench1, abyss_trench2, and abyss_trench3 are visible from each other in various combinations.
- Coral specimens are located at abyss_trench1 and abyss_trench3.
- Sediment specimens are located at abyss_trench2 and abyss_trench3.
- The mothership, abyss_general, is at abyss_trench2, and its communication channel is free.
- Submarine abyss_submarine0 is at abyss_trench3, available, has an empty cargo bay abyss_submarine0cargo-bay, is equipped for sediment analysis and imaging, and can traverse to and from abyss_trench1.
- Submarine abyss_submarine1 is at abyss_trench2, available, has an empty cargo bay abyss_submarine1cargo-bay, is equipped for sediment analysis, coral analysis, and imaging, and can traverse to and from abyss_trench1, abyss_trench0, and abyss_trench3.
- Sonar abyss_sonar0 is on board abyss_submarine1, calibrated for abyss_anomaly0, and supports colour and high-resolution modes.
- Sonar abyss_sonar1 is on board abyss_submarine0, calibrated for abyss_anomaly0, and supports colour and low-resolution modes.
- Sonar abyss_sonar2 is on board abyss_submarine0, calibrated for abyss_anomaly1, and supports low-resolution mode.
- Anomalies abyss_anomaly0 and abyss_anomaly1 are visible from all trenches, while abyss_anomaly2 is visible from abyss_trench0, abyss_trench1, and abyss_trench2.

Your goal is to:
- Upload sediment data from abyss_trench3 to the mothership.
- Upload coral data from abyss_trench1 to the mothership.
- Scan abyss_anomaly0 with a high-resolution mode and upload the scan data to the mothership.