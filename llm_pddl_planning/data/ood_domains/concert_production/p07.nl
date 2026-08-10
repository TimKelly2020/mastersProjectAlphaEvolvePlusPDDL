You are managing the setup and performance of acts for a stage show, ensuring that all acts are performed and setlists are premiered according to the show's requirements.

The environment consists of a stage rig, a set of acts, setlists, and a count of available stacks. The stage rig can be set up for acts, acts can be performed, setlists can be started and shipped, and new stacks can be opened.

Initially:
- The stage rig is available for setup.
- There are 11 stage counts (stage_n0 to stage_n10) with the following successor relationships:
  - stage_n0 is followed by stage_n1
  - stage_n1 is followed by stage_n2
  - stage_n2 is followed by stage_n3
  - stage_n3 is followed by stage_n4
  - stage_n4 is followed by stage_n5
  - stage_n5 is followed by stage_n6
  - stage_n6 is followed by stage_n7
  - stage_n7 is followed by stage_n8
  - stage_n8 is followed by stage_n9
  - stage_n9 is followed by stage_n10
- The number of available stacks is stage_n0.
- There are 10 setlists (stage_o1 to stage_o10) in the backlog, each including specific acts:
  - stage_o1 includes acts stage_p1, stage_p2, and stage_p9
  - stage_o2 includes acts stage_p5, stage_p8, and stage_p9
  - stage_o3 includes acts stage_p2, stage_p5, and stage_p10
  - stage_o4 includes acts stage_p4, stage_p7, and stage_p9
  - stage_o5 includes acts stage_p1, stage_p3, and stage_p6
  - stage_o6 includes acts stage_p3, stage_p4, and stage_p6
  - stage_o7 includes acts stage_p2, stage_p7, and stage_p10
  - stage_o8 includes acts stage_p4, stage_p5, and stage_p7
  - stage_o9 includes acts stage_p6, stage_p8, and stage_p10
  - stage_o10 includes acts stage_p1, stage_p3, and stage_p8

Your goal is to ensure that all setlists are premiered:
- stage_o1 must be premiered.
- stage_o2 must be premiered.
- stage_o3 must be premiered.
- stage_o4 must be premiered.
- stage_o5 must be premiered.
- stage_o6 must be premiered.
- stage_o7 must be premiered.
- stage_o8 must be premiered.
- stage_o9 must be premiered.
- stage_o10 must be premiered.

To achieve this, you will need to manage the stage rig setup, act performances, and setlist management using the available actions and adhering to the preconditions and effects described in the domain.