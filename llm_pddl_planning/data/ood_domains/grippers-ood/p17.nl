You are coordinating the actions of four robots, each with a left and right gripper, in an environment with two rooms and five objects (balls). The robots can move between rooms, pick up balls with their grippers, and drop balls in rooms. However, a room must be prepared before a robot can enter it.

Initially:
- Robot1 is in room1, with both its right gripper (rgripper1) and left gripper (lgripper1) free.
- Robot2 and Robot3 are in room2, with all their grippers (rgripper2, lgripper2, rgripper3, lgripper3) free.
- Robot4 is in room1, with both its right gripper (rgripper4) and left gripper (lgripper4) free.
- Ball1 and Ball5 are in room1.
- Ball2, Ball3, and Ball4 are in room2.
- The initial state does not specify which rooms, if any, are prepared. Therefore, it must be assumed that no rooms are prepared unless stated otherwise in the problem description.

Your goal is to rearrange the balls so that:
- Ball1, Ball2, and Ball4 are in room2.
- Ball3 and Ball5 are in room1.

To achieve this, you will need to prepare the rooms before the robots can move into them, then use the robots' grippers to move the balls to the specified rooms.