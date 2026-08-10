You are in control of three robots, each with a left and right gripper, in an environment with four rooms and four objects (balls). The robots can move between rooms, pick up balls with their grippers, and drop balls in rooms. However, a room must be prepared before a robot can enter it.

Initially:
- Robot1 is in room4, with both its right gripper (rgripper1) and left gripper (lgripper1) free.
- Robot2 is also in room4, with both its right gripper (rgripper2) and left gripper (lgripper2) free.
- Robot3 is in room1, with both its right gripper (rgripper3) and left gripper (lgripper3) free.
- Ball1, Ball2, and Ball3 are in room1.
- Ball4 is in room2.
- The initial state does not specify which rooms, if any, are prepared. Therefore, it must be assumed that no rooms are prepared unless stated otherwise in the problem description.

Your goal is to have the balls in the following rooms:
- Ball1 in room1.
- Ball2 in room1.
- Ball3 in room3.
- Ball4 in room2.

To achieve this, you will need to prepare the rooms before the robots can move into them, then use the robots' grippers to move the balls to the specified rooms.