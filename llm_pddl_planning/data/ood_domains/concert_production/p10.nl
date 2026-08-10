You are managing the setup and performance of acts for a stage show, ensuring that all setlists are prepared and premiered according to the show's schedule.

Initially:
- The stage rig is available for setting up.
- There are 21 stage counts (stage_n0 to stage_n20), with each count having a defined next count (e.g., stage_n0 is followed by stage_n1, stage_n1 by stage_n2, and so on).
- The available stacks are at count stage_n0.
- There are 20 setlists (stage_o1 to stage_o20), each with specific acts included in them. For example:
  - Setlist stage_o1 includes acts stage_p2, stage_p15, and stage_p18 and is in the backlog.
  - Setlist stage_o2 includes acts stage_p3, stage_p16, and stage_p19 and is in the backlog.
  - This pattern continues for all setlists, with each having a unique combination of acts included and all being in the backlog.

Your goal is to ensure that all 20 setlists (stage_o1 to stage_o20) are premiered. This means that for each setlist:
- The included acts must be performed.
- The setlist must be moved from the backlog to cued and then premiered.
- The stage rig must be set up for each act and then made available again after the act is performed.
- The stacks must be managed appropriately, with counts being decremented and incremented as setlists are started and premiered, respectively.

To achieve this, you will need to sequence the actions of setting up the stage rig for each act, performing the acts, starting the setlists, and shipping the setlists, while also opening new stacks as necessary to manage the availability of stage counts.