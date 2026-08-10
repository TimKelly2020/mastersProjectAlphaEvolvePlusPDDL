You are in charge of a fleet of submarines exploring oceanic trenches, collecting samples, and scanning for anomalies. The submarines can communicate with a mothership and are equipped with various instruments for their tasks.

Initially:
- There are visible pathways between the following trenches:
  - abyss_trench0 is visible from abyss_trench6 and vice versa.
  - abyss_trench1 is visible from abyss_trench0 and vice versa.
  - abyss_trench1 is visible from abyss_trench2 and abyss_trench5, and vice versa for both.
  - abyss_trench2 is visible from abyss_trench0, abyss_trench4, and abyss_trench6, and vice versa for all.
  - abyss_trench3 is visible from abyss_trench5 and vice versa.
  - abyss_trench4 is visible from abyss_trench0, abyss_trench1, and abyss_trench3, and vice versa for all.
  - abyss_trench5 is visible from abyss_trench0 and abyss_trench6, and vice versa for both.
  - abyss_trench6 is visible from abyss_trench4 and vice versa.
- Sediment specimens are located at abyss_trench0, abyss_trench3, abyss_trench4, and abyss_trench6.
- Coral specimens are located at abyss_trench0, abyss_trench1, abyss_trench3, abyss_trench4, and abyss_trench6.
- The mothership is at abyss_trench1, and its communication channel is free.
- Submarine abyss_submarine0 is at abyss_trench4, available, with an empty cargo bay, and equipped for sediment and coral analysis. It can traverse to and from abyss_trench0, abyss_trench1, abyss_trench2, abyss_trench3, and abyss_trench6.
- Submarine abyss_submarine1 is at abyss_trench0, available, with an empty cargo bay, equipped for sediment analysis and imaging. It can traverse to and from abyss_trench1, abyss_trench2, and abyss_trench6.
- Submarine abyss_submarine2 is at abyss_trench3, available, with an empty cargo bay, equipped for coral analysis and imaging. It can traverse to and from abyss_trench4, abyss_trench5, abyss_trench0, abyss_trench1, and abyss_trench2.
- Submarine abyss_submarine3 is at abyss_trench1, available, with an empty cargo bay, and equipped for sediment analysis, coral analysis, and imaging. It can traverse to and from abyss_trench0, abyss_trench2, abyss_trench4, abyss_trench6, and abyss_trench3.
- Sonar abyss_sonar0 is on board abyss_submarine1, calibrated for abyss_anomaly2, and supports abyss_low_res mode.
- Sonar abyss_sonar1 is on board abyss_submarine1, calibrated for abyss_anomaly3, and supports abyss_colour mode.
- Sonar abyss_sonar2 is on board abyss_submarine1, calibrated for abyss_anomaly1, and supports abyss_colour and abyss_low_res modes.
- Sonar abyss_sonar3 is on board abyss_submarine1, calibrated for abyss_anomaly2, and supports abyss_high_res and abyss_low_res modes.
- Sonar abyss_sonar4 is on board abyss_submarine2, calibrated for abyss_anomaly0, and supports abyss_colour mode.
- Sonar abyss_sonar5 is on board abyss_submarine3, calibrated for abyss_anomaly0, and supports abyss_colour, abyss_high_res, and abyss_low_res modes.
- Anomalies abyss_anomaly0, abyss_anomaly1, abyss_anomaly2, and abyss_anomaly3 are visible from various trenches.

Your goal is to:
- Upload sediment data from abyss_trench6, abyss_trench0, abyss_trench3, and abyss_trench4 to the mothership.
- Upload coral data from abyss_trench4, abyss_trench3, abyss_trench0, and abyss_trench1 to the mothership.
- Scan abyss_anomaly3 with abyss_colour mode and upload the scan data to the mothership.
- Scan abyss_anomaly2 with abyss_colour mode and upload the scan data to the mothership.
- Scan abyss_anomaly3 with abyss_low_res mode and upload the scan data to the mothership.