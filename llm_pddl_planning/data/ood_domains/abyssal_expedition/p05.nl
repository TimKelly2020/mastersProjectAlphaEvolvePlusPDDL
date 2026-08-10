You are in charge of a team of submarines exploring oceanic trenches, collecting samples, and scanning for anomalies. The submarines can move between visible and adjacent trenches, collect sediment and coral samples, empty their cargo, tune and use sonar for scanning anomalies, and upload data to a mothership.

Initially:
- Trenches abyss_trench0, abyss_trench1, abyss_trench2, and abyss_trench3 are all visible from each other in various combinations.
- Coral specimens are located at abyss_trench0 and abyss_trench1.
- Sediment specimens are located at abyss_trench1, abyss_trench2, and abyss_trench3.
- The mothership, abyss_general, is at abyss_trench3, and its communication channel is free.
- Submarine abyss_submarine0 is at abyss_trench0, available, has an empty cargo bay, is equipped for coral analysis and imaging, and can traverse to abyss_trench1 and abyss_trench3.
- Submarine abyss_submarine1 is at abyss_trench0, available, has an empty cargo bay, is equipped for sediment analysis and imaging, and can traverse to abyss_trench1, abyss_trench2, and abyss_trench3.
- Sonar abyss_sonar0 is on board abyss_submarine1, calibrated for abyss_anomaly1, and supports high and low-resolution modes.
- Sonar abyss_sonar1 is on board abyss_submarine1, calibrated for abyss_anomaly1, and supports color and high-resolution modes.
- Sonar abyss_sonar2 is on board abyss_submarine0, calibrated for abyss_anomaly1, and supports color, high, and low-resolution modes.
- Anomalies abyss_anomaly0, abyss_anomaly1, and abyss_anomaly2 are visible from various trenches.

Your goal is to achieve the following:
- Upload sediment data from abyss_trench1 and abyss_trench2 to the mothership.
- Upload coral data from abyss_trench0 and abyss_trench1 to the mothership.
- Scan anomaly abyss_anomaly0 with high-resolution and color modes and upload the data to the mothership.
- Scan anomaly abyss_anomaly2 with high-resolution mode and upload the data to the mothership.