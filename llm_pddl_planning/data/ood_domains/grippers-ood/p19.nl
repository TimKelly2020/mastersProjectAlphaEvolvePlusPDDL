You are coordinating the actions of four robots, each with a left and right gripper, in a facility with five rooms and six objects (balls). The robots can move between rooms, pick up balls, and drop them in different rooms. However, a room must be prepared before a robot can enter it.

Initially:
- Robot1 is in room4, with both its right gripper (rgripper1) and left gripper (lgripper1) free.
- Robot2 is in room1, with both its right gripper (rgripper2) and left gripper (lgripper2) free.
- Robot3 is also in room4, with both its right gripper (rgripper3) and left gripper (lgripper3) free.
- Robot4 is in room4 as well, with both its right gripper (rgripper4) and left gripper (lgripper4) free.
- Ball1 and Ball2 are in room2.
- Ball3 is in room5.
- Ball4 is in room3.
- Ball5 is in room4.
- Ball6 is in room1.
- The initial state does not specify which rooms, if any, are prepared. Therefore, it must be assumed that no rooms are prepared unless stated otherwise in the problem description.

Your goal is to rearrange the balls so that they are in the following rooms:
- Ball1 in room3.
- Ball2 in room3.
- Ball3 in room1.
- Ball4 in room2.
- Ball5 in room1.
- Ball6 in room2.

To achieve this, you will need to prepare the rooms before the robots can move into them, then use the robots' grippers to move the balls to the specified rooms.