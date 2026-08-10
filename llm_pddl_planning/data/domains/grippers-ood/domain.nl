The gripper domain has been extended to include a new concept of a room being "prepared" before a robot can move into it. This domain models a scenario where robots, equipped with grippers, can move between rooms, pick up objects, and drop them in different rooms. The goal is typically to rearrange objects according to specified conditions.

The domain defines four actions:

1. move: This action allows a robot to move from one room to another. The preconditions are that the robot must be in the starting room and the destination room must be prepared. The effect is that the robot is now in the destination room, the destination room is no longer prepared (indicating that some preparation state has been consumed or altered), and the robot is no longer in the starting room.

2. pick: This action allows a robot to pick up an object using one of its grippers. The preconditions are that the object must be in the same room as the robot, the robot must be in that room, and the gripper must be free. The effect is that the robot is now carrying the object with the specified gripper, the object is no longer in the room, and the gripper is no longer free.

3. drop: This action allows a robot to drop an object it is carrying into a room. The preconditions are that the robot must be carrying the object with the specified gripper and must be in the room where the object is to be dropped. The effect is that the object is now in the room, the gripper is free again, and the robot is no longer carrying the object with that gripper.

4. prepare-room: This action prepares a room for a robot to enter. The precondition is that the room is not already prepared. The effect is that the room becomes prepared.

These actions allow for the manipulation of objects and the movement of robots in a way that requires rooms to be prepared before they can be entered, adding an extra layer of complexity to the planning problem.