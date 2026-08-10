You are in charge of two submarines exploring oceanic trenches, collecting samples, and scanning for anomalies. The submarines can communicate with a mothership and are equipped with various instruments and sonars for different tasks.

Initially:
- There are six trenches (abyss_trench0 to abyss_trench5) and two anomalies (abyss_anomaly0 and abyss_anomaly1).
- The trenches are interconnected and visible from each other in the following pairs:
  - abyss_trench0 with abyss_trench1, abyss_trench2, abyss_trench3, and abyss_trench5
  - abyss_trench1 with abyss_trench0, abyss_trench3, abyss_trench4, and abyss_trench5
  - abyss_trench2 with abyss_trench0, abyss_trench3, and abyss_trench5
  - abyss_trench3 with abyss_trench0, abyss_trench1, abyss_trench2, abyss_trench4, and abyss_trench5
  - abyss_trench4 with abyss_trench1, abyss_trench3, and abyss_trench5
  - abyss_trench5 with abyss_trench0, abyss_trench2, abyss_trench3, and abyss_trench4
- Sediment specimens are located at abyss_trench1, abyss_trench2, abyss_trench3, abyss_trench4, and abyss_trench5.
- Coral specimens are located at abyss_trench0, abyss_trench2, abyss_trench3, and abyss_trench5.
- The mothership is at abyss_trench3, and its communication channel is free.
- Submarine abyss_submarine0 is at abyss_trench1, available, with an empty cargo bay, equipped for coral analysis and imaging, and can traverse to adjacent trenches.
- Submarine abyss_submarine1 is at abyss_trench4, available, with an empty cargo bay, equipped for sediment analysis and imaging, and can traverse to adjacent trenches.
- Sonar abyss_sonar0 is on board abyss_submarine0, calibrated for abyss_anomaly0, and supports colour and low-resolution modes.
- Sonar abyss_sonar1 is on board abyss_submarine0, calibrated for abyss_anomaly1, and supports colour and low-resolution modes.
- Sonar abyss_sonar2 is on board abyss_submarine1, calibrated for abyss_anomaly0, and supports colour and high-resolution modes.
- Anomalies abyss_anomaly0 and abyss_anomaly1 are visible from all trenches.

Your goal is to achieve the following:
- Upload sediment data from abyss_trench5, abyss_trench1, abyss_trench4, and abyss_trench2 to the mothership.
- Upload coral data from abyss_trench0, abyss_trench2, and abyss_trench3 to the mothership.
- Scan abyss_anomaly0 with colour mode and upload the scan data to the mothership.
- Scan abyss_anomaly1 with low-resolution mode and upload the scan data to the mothership.
- Scan abyss_anomaly0 with low-resolution mode and upload the scan data to the mothership.