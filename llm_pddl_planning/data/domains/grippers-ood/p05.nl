You are in charge of two robots, each equipped with a left and right gripper, in a world with two rooms and five objects (balls). The robots can move between rooms, pick up balls with their grippers, and drop balls in rooms. However, a room must be prepared before a robot can enter it.

Initially:
- Robot1 is in room2, with both its right gripper (rgripper1) and left gripper (lgripper1) free.
- Robot2 is in room1, with both its right gripper (rgripper2) and left gripper (lgripper2) free.
- All five balls (ball1, ball2, ball3, ball4, and ball5) are in room1.
- The initial state does not specify which rooms, if any, are prepared. Therefore, it must be assumed that no rooms are prepared unless stated otherwise in the problem description.

Your goal is to have the balls in the following rooms:
- Ball1, Ball2, Ball4, and Ball5 in room1.
- Ball3 in room2.

To achieve this, you will need to prepare the rooms before the robots can move into them, then use the robots' grippers to move Ball3 to room2 while leaving the other balls in room1.