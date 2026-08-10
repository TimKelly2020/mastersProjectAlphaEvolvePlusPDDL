You control a robot capable of building a dam by waddling around and manipulating logs.

The environment consists of a grid of positions and six waterline heights, numbered 0 through 5. The robot can waddle at the same waterline height, waddle up one waterline height, or waddle down one waterline height. It can also place or remove a log at a neighboring position, or create or destroy a log at the depot. A log's waterline height increases by one when placed and decreases by one when removed.

Initially:
- All positions on the grid have a waterline height of 0.
- The robot is at position dam_pos-2-0, which is the depot.
- The robot does not have a log.
- The positions have the following neighboring relationships:
  - dam_pos-0-0 neighbors dam_pos-1-0 and dam_pos-0-1
  - dam_pos-0-1 neighbors dam_pos-1-1, dam_pos-0-0, and dam_pos-0-2
  - dam_pos-0-2 neighbors dam_pos-1-2 and dam_pos-0-1
  - dam_pos-1-0 neighbors dam_pos-0-0, dam_pos-2-0, and dam_pos-1-1
  - dam_pos-1-1 neighbors dam_pos-0-1, dam_pos-2-1, dam_pos-1-0, and dam_pos-1-2
  - dam_pos-1-2 neighbors dam_pos-0-2, dam_pos-2-2, and dam_pos-1-1
  - dam_pos-2-0 neighbors dam_pos-1-0, dam_pos-3-0, and dam_pos-2-1, and is the depot
  - dam_pos-2-1 neighbors dam_pos-1-1, dam_pos-3-1, dam_pos-2-0, and dam_pos-2-2
  - dam_pos-2-2 neighbors dam_pos-1-2, dam_pos-3-2, and dam_pos-2-1
  - dam_pos-3-0 neighbors dam_pos-2-0 and dam_pos-3-1
  - dam_pos-3-1 neighbors dam_pos-2-1, dam_pos-3-0, and dam_pos-3-2
  - dam_pos-3-2 neighbors dam_pos-2-2 and dam_pos-3-1
- There are successor relationships between the numbers as follows:
  - dam_n1 succeeds dam_n0
  - dam_n2 succeeds dam_n1
  - dam_n3 succeeds dam_n2
  - dam_n4 succeeds dam_n3
  - dam_n5 succeeds dam_n4

Your goal is to achieve the following configuration:
- The waterline height at dam_pos-2-1 needs to be 5.
- All other positions must remain at waterline height 0.
- The robot should not have a log at the end of the task.