You control a fleet of submarines exploring oceanic trenches, collecting samples, and scanning for anomalies while communicating with a mothership.

Initially:
- There are visible and adjacent pathways between the trenches:
  - abyss_trench0 is adjacent to abyss_trench1, abyss_trench3, abyss_trench2, and abyss_trench4.
  - abyss_trench1 is adjacent to abyss_trench0, abyss_trench5, abyss_trench2, and abyss_trench4.
  - abyss_trench2 is adjacent to abyss_trench0, abyss_trench1, abyss_trench3, abyss_trench4, and abyss_trench5.
  - abyss_trench3 is adjacent to abyss_trench0, abyss_trench2, abyss_trench4, and abyss_trench5.
  - abyss_trench4 is adjacent to abyss_trench2, abyss_trench3, abyss_trench0, abyss_trench1, and abyss_trench5.
  - abyss_trench5 is adjacent to abyss_trench1, abyss_trench3, abyss_trench2, and abyss_trench4.
- Sediment specimens are located at abyss_trench1, abyss_trench3, and abyss_trench4.
- Coral specimens are located at abyss_trench2, abyss_trench3, abyss_trench4, and abyss_trench5.
- The mothership is at abyss_trench0, and its communication channel is free.
- Submarines abyss_submarine0, abyss_submarine1, abyss_submarine2, and abyss_submarine3 are at abyss_trench2 and abyss_trench3, respectively, and are available.
- Each submarine has an associated empty cargo bay.
- Submarines are equipped with various instruments:
  - abyss_submarine0 is equipped for sediment and coral analysis.
  - abyss_submarine1 and abyss_submarine2 are equipped for coral analysis and imaging.
  - abyss_submarine3 is equipped for sediment analysis, coral analysis, and imaging.
- Submarines can traverse between specific trenches.
- Sonars abyss_sonar0, abyss_sonar1, abyss_sonar2, and abyss_sonar3 are on board submarines abyss_submarine3, abyss_submarine3, abyss_submarine1, and abyss_submarine2, respectively.
- Sonars are calibrated for specific anomalies and support various scanning modes:
  - abyss_sonar0 is calibrated for abyss_anomaly1 and supports colour, high_res, and low_res modes.
  - abyss_sonar1 is calibrated for abyss_anomaly0 and supports colour and high_res modes.
  - abyss_sonar2 is calibrated for abyss_anomaly0 and supports colour, high_res, and low_res modes.
  - abyss_sonar3 is calibrated for abyss_anomaly1 and supports colour and low_res modes.
- Anomalies abyss_anomaly0, abyss_anomaly1, and abyss_anomaly2 are visible from specific trenches.

Your goal is to achieve the following:
- Upload sediment data from abyss_trench1, abyss_trench3, and abyss_trench4 to the mothership.
- Upload coral data from abyss_trench5 and abyss_trench4 to the mothership.
- Scan and upload data for abyss_anomaly0 in both low_res and high_res modes to the mothership.
- Scan and upload data for abyss_anomaly2 in low_res mode to the mothership.