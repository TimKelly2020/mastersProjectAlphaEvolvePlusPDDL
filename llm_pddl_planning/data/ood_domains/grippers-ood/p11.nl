You are in charge of a single robot equipped with a left and right gripper in a world with two rooms and three objects (balls). The robot can move between rooms, pick up balls with its grippers, and drop balls in rooms. However, a room must be prepared before the robot can enter it.

Initially:
- Robot1 is in room1, with both its right gripper (rgripper1) and left gripper (lgripper1) free.
- All three balls (Ball1, Ball2, and Ball3) are in room1.
- The initial state does not specify which rooms, if any, are prepared. Therefore, it must be assumed that no rooms are prepared unless stated otherwise in the problem description.

Your goal is to have the balls in the following rooms:
- Ball1 in room1.
- Ball2 in room1.
- Ball3 in room2.

To achieve this, you will need to prepare room2 before the robot can move into it, then use the robot's grippers to move Ball3 to room2 while leaving Ball1 and Ball2 in room1.