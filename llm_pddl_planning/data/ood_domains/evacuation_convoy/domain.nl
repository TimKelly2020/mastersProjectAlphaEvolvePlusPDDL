The convoy_evacuation domain models a scenario where evacuees must be escorted from checkpoints to shelters and eventually to a final destination. Shuttles are used to transport evacuees, and some evacuees are paired and must march together. Shelters can be packed up or put up at checkpoints.

The actions defined in this domain include:

1. convoy_pack: This action packs up a shelter at a checkpoint. The preconditions are that an evacuee is at the checkpoint, the shelter is at the checkpoint and is up. The effect is that the shelter is now down.

2. convoy_put_up: This action puts up a shelter at a checkpoint. The preconditions are that an evacuee is at the checkpoint, the shelter is at the checkpoint and is down. The effect is that the shelter is now up.

3. convoy_escort_passenger: This action escorts an evacuee and a passenger from one checkpoint to another using a shuttle. The preconditions are that the evacuee and the passenger are at the same checkpoint as the shuttle, and they are not the same person. The effect is that the evacuee, the passenger, and the shuttle are now at the destination checkpoint.

4. convoy_escort: This action escorts an evacuee from one checkpoint to another using a shuttle. The preconditions are that the evacuee is at the same checkpoint as the shuttle. The effect is that the evacuee and the shuttle are now at the destination checkpoint.

5. convoy_escort_shelter: This action escorts an evacuee and a shelter from one checkpoint to another using a shuttle. The preconditions are that the evacuee, the shelter, and the shuttle are at the same checkpoint, and the shelter is down. The effect is that the evacuee, the shelter, and the shuttle are now at the destination checkpoint.

6. convoy_escort_shelter_passenger: This action escorts an evacuee, a passenger, and a shelter from one checkpoint to another using a shuttle. The preconditions are that the evacuee, the passenger, the shelter, and the shuttle are at the same checkpoint, the shelter is down, and the evacuee and the passenger are not the same person. The effect is that the evacuee, the passenger, the shelter, and the shuttle are now at the destination checkpoint.

7. convoy_march_together: This action allows a pair of evacuees to march together from one checkpoint to an adjacent shelter that is up. The preconditions are that the shelter is at the checkpoint, the shelter is up, the pair of evacuees are at an adjacent checkpoint, and they have not yet marched to the shelter's checkpoint. The effect is that the pair of evacuees have now marched to the shelter's checkpoint.

These actions facilitate the movement and safety of evacuees during an evacuation process, ensuring that they can be transported to shelters and eventually reach their final destination.