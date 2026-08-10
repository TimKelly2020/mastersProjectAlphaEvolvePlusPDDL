You are in charge of a fleet of submarines exploring oceanic trenches, collecting samples, and scanning for anomalies. The submarines can communicate with a mothership and are equipped with various instruments for different tasks.

Initially:
- There are three submarines named abyss_submarine0, abyss_submarine1, and abyss_submarine2.
- There are six trenches named abyss_trench0 through abyss_trench5.
- There are two anomalies named abyss_anomaly0 and abyss_anomaly1.
- There are two sonars named abyss_sonar0 and abyss_sonar1.
- The submarines are at the following locations:
  - abyss_submarine0 is at abyss_trench2.
  - abyss_submarine1 is at abyss_trench3.
  - abyss_submarine2 is at abyss_trench4.
- All submarines have an empty cargo bay and are available for tasks.
- Submarine abyss_submarine0 is equipped for sediment analysis, coral analysis, and imaging. It has sonar abyss_sonar0 on board, which supports color and high-resolution modes and is calibrated for abyss_anomaly0.
- Submarine abyss_submarine1 is equipped for coral analysis.
- Submarine abyss_submarine2 is equipped for sediment analysis, coral analysis, and imaging. It has sonar abyss_sonar1 on board, which supports high-resolution mode and is calibrated for abyss_anomaly1.
- The mothership abyss_general is at abyss_trench3, and its communication channel is free.
- Sediment specimens are located at abyss_trench1 and abyss_trench4.
- Coral specimens are located at abyss_trench2, abyss_trench3, abyss_trench4, and abyss_trench5.
- Anomalies abyss_anomaly0 and abyss_anomaly1 are visible from all trenches.
- The trenches have the following visibility and traversal relationships:
  - abyss_trench0 is visible and traversable to and from abyss_trench1, abyss_trench2, abyss_trench3, abyss_trench4, and abyss_trench5.
  - abyss_trench1 is visible and traversable to and from abyss_trench0, abyss_trench2, and abyss_trench5.
  - abyss_trench2 is visible and traversable to and from abyss_trench0, abyss_trench1, abyss_trench3, and abyss_trench5.
  - abyss_trench3 is visible and traversable to and from abyss_trench0, abyss_trench2, and abyss_trench4.
  - abyss_trench4 is visible and traversable to and from abyss_trench0, abyss_trench3, and abyss_trench5.
  - abyss_trench5 is visible and traversable to and from abyss_trench0, abyss_trench2, and abyss_trench4.

Your goal is to:
- Upload sediment data from abyss_trench4 and abyss_trench1 to the mothership.
- Upload coral data from abyss_trench3, abyss_trench2, and abyss_trench4 to the mothership.
- Scan abyss_anomaly0 with high-resolution mode and upload the scan data to the mothership.