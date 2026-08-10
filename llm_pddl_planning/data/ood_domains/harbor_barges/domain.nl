The harbor domain simulates the operations of a harbor where barges are used to transport crates of fish between different isles. The domain includes actions for netting crates onto barges, off-netting them, moving barges between isles, and landing crates at their destination.

The actions defined in this domain include:

1. harbor_net: This action is for netting a crate of fish onto a barge. The preconditions are that the barge and the crate are at the same isle, the barge area is free, and all nearer barge areas to the channel are also free. The effect is that the crate is no longer at the isle, the barge area is no longer free, and the crate is now in the hold of the barge at the specified barge area.

2. harbor_offnet: This action is for off-netting a crate of fish from a barge. The preconditions are that the barge is at the isle, the crate is in the hold of the barge at the specified barge area, and all nearer barge areas to the channel are free. The effect is that the crate is now at the isle, the barge area is free, and the crate is no longer in the hold of the barge.

3. harbor_row: This action is for moving a barge from one isle to another. The preconditions are that the barge is at the starting isle, the starting isle is connected to the destination isle, and it is currently a certain time with a specified next time. The effect is that the barge is no longer at the starting isle, it is now at the destination isle, it is no longer the previous time, and it is now the next time.

4. harbor_land-catch: This action is for landing a crate of fish at its destination isle. The preconditions are that the crate is at the isle, it is currently a certain time, and the time is less than or equal to another specified time. The effect is that the crate is no longer at the isle, it is landed and matched at the isle at the specified time, and it is anchored at its destination.

These actions are used to plan the efficient movement and delivery of crates within the harbor, ensuring that all crates reach their destinations within the specified times.