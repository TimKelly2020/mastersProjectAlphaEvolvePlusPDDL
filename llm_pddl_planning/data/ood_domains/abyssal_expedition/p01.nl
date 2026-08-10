You control a submarine exploring oceanic trenches, collecting samples, and scanning for anomalies while communicating with a mothership.

The environment consists of trenches, samples, a mothership, and various equipment on the submarine, including a sonar and cargo bay. The submarine can move between visible and adjacent trenches, collect sediment and coral samples, empty its cargo bay, tune its sonar to anomalies, scan anomalies, and upload data to the mothership.

Initially:
- Trenches abyss_trench0, abyss_trench1, abyss_trench2, and abyss_trench3 are all mutually visible to each other.
- Sediment specimens are located at abyss_trench0, abyss_trench2, and abyss_trench3.
- Coral specimens are located at abyss_trench1, abyss_trench2, and abyss_trench3.
- The mothership is at abyss_trench0, and its communication channel is free.
- The submarine abyss_submarine0 is at abyss_trench3 and is available.
- The cargo bay of abyss_submarine0, named abyss_submarine0cargo-bay, is empty.
- The submarine is equipped for sediment analysis, coral analysis, and imaging.
- The submarine can traverse between abyss_trench3 and abyss_trench0, abyss_trench3 and abyss_trench1, and abyss_trench1 and abyss_trench2.
- The sonar abyss_sonar0 is on board the submarine and is calibrated for abyss_anomaly1.
- The sonar supports both abyss_colour and abyss_high_res modes.
- Anomalies abyss_anomaly0 and abyss_anomaly1 are visible from all trenches.

Your goal is to achieve the following:
- Upload sediment data from abyss_trench2 to the mothership.
- Upload coral data from abyss_trench3 to the mothership.
- Scan anomaly abyss_anomaly1 with the abyss_high_res mode and upload the scan data to the mothership.