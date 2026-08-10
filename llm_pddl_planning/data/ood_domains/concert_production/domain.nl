The domain `stage_openspotlights-sequencedstrips` is designed to manage the setup and performance of acts included in setlists for a stage show. The domain includes actions for setting up the stage rig for an act, performing an act, starting a setlist, shipping a setlist, opening a new stack, and managing the availability of stage counts.

The actions defined in this domain include:

1. stage_setup-stage-rig: This action sets up the stage rig for a specific act. The preconditions are that the stage rig must be available, the act must not have been performed yet, and there must be a certain number of stacks available. The effect is that the stage rig is no longer available and is now configured for the specified act.

2. stage_perform-act: This action performs an act that has its stage rig configured. The preconditions are that the stage rig must be configured for the act, all setlists that include this act must be cued, and there must be a certain number of stacks available. The effect is that the stage rig is no longer configured for the act, the stage rig becomes available again, and the act is marked as performed.

3. start-stage_setlist: This action starts a setlist. The preconditions are that the setlist must be in the backlog, and there must be a certain number of stacks available. The effect is that the setlist is no longer in the backlog, it is now cued, and the number of available stacks is decremented.

4. ship-stage_setlist: This action ships a setlist. The preconditions are that the setlist must be cued, all acts included in the setlist must have been performed, and there must be a certain number of stacks available. The effect is that the setlist is no longer cued, it is marked as premiered, and the number of available stacks is incremented.

5. stage_open-new-stack: This action opens a new stack. The preconditions are that there must be a certain number of stacks available and the next count of stacks must be defined. The effect is that the current number of available stacks is decremented and the next count of stacks becomes available.

These actions are used to manage the sequence of setting up and performing acts, as well as managing the setlists to ensure that all acts are performed and setlists are premiered according to the requirements of the stage show.