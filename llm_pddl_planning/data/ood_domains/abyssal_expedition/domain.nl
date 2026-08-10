The abyss domain simulates a scenario where submarines are exploring oceanic trenches, collecting sediment and coral samples, and scanning for anomalies. The submarines are equipped with various instruments and can communicate with a mothership.

The domain includes the following actions:

1. abyss_dive: A submarine moves from one trench to another visible and adjacent trench. Preconditions include the ability to traverse between the trenches and the submarine being available. The effect is the submarine's location change.

2. abyss_specimen_sediment: A submarine collects a sediment sample from a trench. Preconditions include the submarine being at the trench with the sediment specimen, having the necessary equipment for sediment analysis, and having an empty cargo bay. The effect is the cargo bay becomes full, and the submarine has the sediment analysis.

3. abyss_specimen_coral: A submarine collects a coral sample from a trench. Preconditions are similar to sediment collection but require equipment for coral analysis. The effect is also similar, with the cargo bay becoming full and the submarine having the coral analysis.

4. abyss_drop: A submarine empties its cargo bay. Preconditions include the submarine having a full cargo bay. The effect is the cargo bay becomes empty.

5. abyss_tune: A submarine tunes its sonar to a specific anomaly. Preconditions include the submarine being equipped for imaging, having the sonar on board, and being at a trench visible from the anomaly. The effect is the sonar becomes tuned.

6. abyss_scan-anomaly: A submarine scans an anomaly using its sonar. Preconditions include the sonar being tuned, supporting the scanning mode, and the submarine being at a trench visible from the anomaly. The effect is the submarine has the scan data, and the sonar is no longer tuned.

7. abyss_uplink_sediment_data: A submarine uploads sediment data to the mothership. Preconditions include the submarine being at a trench visible from the mothership, having sediment analysis, and both the submarine and the mothership's communication channel being available. The effect is the sediment data is uploaded, and the submarine becomes available again.

8. abyss_uplink_coral_data: Similar to uploading sediment data, this action uploads coral data to the mothership.

9. abyss_uplink_scan_data: This action uploads scan data to the mothership. Preconditions and effects are similar to the previous uplink actions but pertain to scan data.

The goal of the problem is to have all specified sediment and coral data uploaded to the mothership and to have certain anomalies scanned with specific modes and their data uploaded as well.