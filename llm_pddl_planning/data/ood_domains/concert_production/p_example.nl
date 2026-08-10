You are managing the setup and performance of acts for a stage show, ensuring that all acts included in setlists are performed and premiered according to the show's requirements.

Initially:
- The stage rig is available for setting up.
- There are 101 stage counts (stage_n0 to stage_n100) with defined next-stage counts, indicating the sequence from stage_n0 to stage_n100.
- There are stacks available, starting with stage_n0.
- There are 100 setlists (stage_o1 to stage_o100), each with a varying number of acts (stage_p1 to stage_p100) included in them. All setlists are currently in the backlog, waiting to be cued and performed.
- Each act is associated with one or more setlists, indicating that the act needs to be performed for those setlists to be premiered.

Your goal is to ensure that all 100 setlists (stage_o1 to stage_o100) are premiered. This involves managing the sequence of setting up and performing acts, starting setlists, and shipping them once all their included acts have been performed.

To achieve this, you will need to use the actions defined in the domain to:
1. Set up the stage rig for each act.
2. Perform each act that has its stage rig configured.
3. Start each setlist when it's in the backlog and there are enough stacks available.
4. Ship each setlist once all the acts included in it have been performed.
5. Open new stacks as necessary to ensure there are enough stacks available for the setlists and acts.

By carefully sequencing these actions, you will be able to premiere all setlists successfully.