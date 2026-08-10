You control a robot capable of building structures by moving and manipulating blocks.

The environment consists of a 5x4 grid of positions and five heights, numbered 0 through 4. The robot can move at the same height, move up one height, or move down one height. It can also place or remove a block at a neighboring position, or create or destroy a block at the depot. A block's height increases by one when placed and decreases by one when removed.

Initially:
- All positions on the grid have a height of 0.
- The robot is at position pos-2-0, which is the depot.
- The robot does not have a block.
- The positions have the following neighboring relationships:
  - Each position pos-x-y (where x and y are the row and column indices respectively) is a neighbor to the positions immediately adjacent to it horizontally and vertically, if such positions exist within the grid boundaries.
- There is a successor relationship between the numbers n0 to n4, where n1 is the successor of n0, n2 is the successor of n1, n3 is the successor of n2, and n4 is the successor of n3.

Your goal is to achieve the following configuration:
- The height at pos-2-3 needs to be 4.
- The height at pos-3-0 needs to be 2.
- All other positions must remain at height 0.
- The robot should not have a block at the end of the task.