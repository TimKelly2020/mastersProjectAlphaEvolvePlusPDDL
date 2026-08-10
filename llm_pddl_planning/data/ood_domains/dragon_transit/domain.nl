The Wyrm Zeno-Travel domain is a fantasy-themed domain that involves dragons (wyrms), their riders, citadels, and the concept of mana levels for flight. The domain defines actions for mounting and dismounting dragons, moving dragons between citadels, and managing the mana levels required for different types of flight.

The actions defined in this domain include:

1. wyrm_mount: This action allows a rider to mount a dragon at a citadel. The preconditions are that the rider and dragon must both be at the same citadel, and the citadel must be a location where mounting is possible. The effect is that the rider is now on the dragon and no longer at the citadel.

2. wyrm_dismount: This action allows a rider to dismount a dragon at a citadel. The preconditions are that the rider must be on the dragon, the dragon must be at the citadel, and the citadel must be a location where dismounting is possible. The effect is that the rider is now at the citadel and no longer on the dragon.

3. wyrm_glide: This action represents the dragon gliding from one citadel to another using mana. The preconditions are that the dragon must be at the starting citadel, the destination citadel must be a valid location, and the dragon must have the appropriate mana level. The effect is that the dragon is now at the destination citadel with a decreased mana level.

4. wyrm_blink-flight: This action represents the dragon performing a blink-flight, which is a more mana-intensive form of travel between citadels. The preconditions are similar to wyrm_glide but require additional mana. The effect is that the dragon is now at the destination citadel with a significantly decreased mana level.

5. wyrm_channel-mana: This action allows a dragon to channel mana at a citadel to increase its mana level. The preconditions are that the dragon must be at the citadel and have a certain mana level. The effect is that the dragon's mana level is increased.

These actions facilitate the movement of riders and dragons between citadels, with the goal of getting riders to specific destinations while managing the dragons' mana levels for flight.