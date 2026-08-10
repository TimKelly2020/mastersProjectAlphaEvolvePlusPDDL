You are tasked with controlling two robots to paint floor tiles in a checkerboard pattern on a 6x5 grid, using the least amount of total cost possible.

The environment consists of a 6x5 grid of tiles, with two robots and two colors of paint (white and black). Robots can move up, down, left, or right to adjacent tiles, change the color of paint they carry, and paint adjacent tiles. Changing color increases the total cost by 5, painting a tile increases the cost by 2, and moving in any direction increases the cost by 1, except moving up which increases the cost by 3.

Initially:
- The total cost is 0.
- Robot1 is at tile_1-2 and has white paint.
- Robot2 is at tile_0-5 and has black paint.
- Both white and black paints are available.
- All tiles except for the ones the robots are on are clear.
- The tiles have the following relationships:
  - The tile above each tile in rows 1 to 5 is the corresponding tile in the row above.
  - The tile below each tile in rows 0 to 4 is the corresponding tile in the row below.
  - The tile to the right of each tile in columns 1 to 4 is the corresponding tile in the column to the left.
  - The tile to the left of each tile in columns 2 to 5 is the corresponding tile in the column to the right.

Your goal is to have the following tiles painted in a checkerboard pattern:
- tile_1-1 painted white
- tile_1-2 painted black
- tile_1-3 painted white
- tile_1-4 painted black
- tile_1-5 painted white
- tile_2-1 painted black
- tile_2-2 painted white
- tile_2-3 painted black
- tile_2-4 painted white
- tile_2-5 painted black
- tile_3-1 painted white
- tile_3-2 painted black
- tile_3-3 painted white
- tile_3-4 painted black
- tile_3-5 painted white
- tile_4-1 painted black
- tile_4-2 painted white
- tile_4-3 painted black
- tile_4-4 painted white
- tile_4-5 painted black
- tile_5-1 painted white
- tile_5-2 painted black
- tile_5-3 painted white
- tile_5-4 painted black
- tile_5-5 painted white

The metric for success is to minimize the total cost of all actions taken to achieve the goal.