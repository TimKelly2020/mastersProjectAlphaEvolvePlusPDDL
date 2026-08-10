The dam_termes domain is a variant of the Termes domain, adapted to simulate the behavior of robotic agents working on a dam. These agents can waddle around, pick up logs, stack them to build structures, and remove logs from structures. The domain includes actions for moving the robot, placing and removing logs, and creating and destroying logs at a depot.

The actions defined in this domain include:

1. dam_waddle: This action allows the robot to waddle from one position to another at the same waterline height. The preconditions are that the robot is at the starting position, the starting position is a neighbor to the destination position, and both positions have the same waterline height. The effect is that the robot is no longer at the starting position and is now at the destination position.

2. dam_waddle-up: This action allows the robot to waddle from a lower position to a neighboring higher position. The preconditions are that the robot is at the starting position, the starting position is a neighbor to the destination position, the starting position has a certain waterline height, and the destination position's waterline height is one less than the starting position's waterline height. The effect is that the robot is no longer at the starting position and is now at the destination position.

3. dam_waddle-down: This action allows the robot to waddle from a higher position to a neighboring lower position. The preconditions are that the robot is at the starting position, the starting position is a neighbor to the destination position, the starting position has a certain waterline height, and the destination position's waterline height is one less than the starting position's waterline height. The effect is that the robot is no longer at the starting position and is now at the destination position.

4. dam_place-log: This action allows the robot to place a log at a neighboring position, increasing the waterline height of that position by one. The preconditions are that the robot is at a position next to the log position, both positions have the same waterline height, the robot has a log, and the log position is not a depot. The effect is that the waterline height of the log position is increased by one, and the robot no longer has a log.

5. dam_pull-log: This action allows the robot to remove a log from a neighboring position, decreasing the waterline height of that position by one. The preconditions are that the robot is at a position next to the log position, the robot's position is one waterline height unit higher than the log position, and the robot does not have a log. The effect is that the waterline height of the log position is decreased by one, and the robot now has a log.

6. dam_cut-log: This action allows the robot to create a log at a depot. The preconditions are that the robot is at the depot and does not have a log. The effect is that the robot now has a log.

7. dam_discard-log: This action allows the robot to destroy a log at a depot. The preconditions are that the robot is at the depot and has a log. The effect is that the robot no longer has a log.