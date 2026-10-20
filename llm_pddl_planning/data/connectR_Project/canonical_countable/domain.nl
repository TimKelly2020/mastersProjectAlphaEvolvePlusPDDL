The canonical domain describes a 3D construction and navigation task for a team of identical robots. Robots move through a structured coordinate space, build or extend supported lines of occupied cells, traverse either supported or unsupported regions depending on their orientation, and place structures such as horizontal lines, vertical segments, right-angle corners, and ceiling-like extensions. The domain uses coordinates, orientations, and support relations to control where robots can move and where new occupied cells can be created.

The domain is designed to keep the planning problem small:
- Robots are identical, so they are not individual objects with their own names. A robot is represented only by its position and orientation: `at_robot ?x ?y ?z ?ang`. No action takes a robot as a parameter.
- The number of robots still waiting outside the workspace is tracked with `countable` objects (`s0, s1, ...`). Exactly one countable object is marked `is_outside` at any time, and it stands for how many robots remain outside. The relation `robot_less ?c1 ?c2` says `?c1` is exactly one fewer than `?c2`. Inserting a robot moves the marker from `?c1` to `?c2`, so insertion stops when no robots remain.
- Only the canonical orientations `ang0`, `ang90` and `ang450` exist. A robot facing one way at a point is equivalent to the robot facing the opposite way at the far end of its length, and only one of these two descriptions is used.
- A single `coord` type is used for all three axes (x, y, z). Positions are related only through `plus_one`, `plus_three` and `plus_four` (the second coordinate is that many steps after the first); there is no arithmetic.
- Every robot occupies four consecutive cells. `dyn_at ?x ?y ?z` marks a cell occupied by a robot, so occupancy checks need only one test per cell and do not depend on which robot is there. `supported ?x ?y ?z` marks a cell with structural support.
- `at_aperture ?x ?y ?z ?ang` marks an entry point where a robot may be inserted.

The domain includes many actions, which can be grouped into a few main categories:

1. insert: This action brings a robot from outside into the workspace at an aperture and creates a short supported segment of occupied cells.
   - Preconditions: One countable object `?c1` is currently `is_outside` and `robot_less ?c1 ?c2` holds, so at least one robot is available; there is an aperture at the target cell with orientation `ang0`; the target coordinates are consecutive according to `plus_one`, and the cell below the aperture (`?end_pos1`, one step before `?z1`) is related to it by `plus_one`; the four target cells must not be occupied (`dyn_at` must be false).
   - Effects: The `is_outside` marker moves from `?c1` to `?c2`, a robot is placed at the target coordinate with orientation `ang0`, and four adjacent cells become occupied and supported.

2. traverse_supported_plusX / traverse_supported_minusX: These actions move a robot horizontally along the X axis over supported terrain while facing `ang0`.
   - Preconditions: A robot is at the starting position with orientation `ang0`, the destination is aligned in Y and Z, the cells along the route are related by `plus_one`, and the cells in the level below (`?un_z1`) are occupied and supported as required.
   - Effects: The robot moves to the destination, the old position loses occupancy and support, and the destination cells become occupied and supported.

3. traverse_supported_plusY / traverse_supported_minusY: These actions move a robot along the Y axis over supported terrain while facing `ang90`, with the same pattern of conditions and effects as above.

4. traverse_supported_plusZ / traverse_supported_minusZ: These actions move a robot vertically along the Z axis while staying on supported structure, with orientation `ang450`.

5. traverse_hanging_plusX / traverse_hanging_minusX / traverse_hanging_plusY / traverse_hanging_minusY / traverse_hanging_plusZ / traverse_hanging_minusZ: These actions move a robot through hanging or unsupported regions.
   - Preconditions: The robot is in the correct orientation, the path satisfies the required coordinate relations, and the surrounding cells have the occupancy and support pattern needed for a hanging traversal.
   - Effects: The robot moves to the destination, the previous position is cleared, and the destination becomes occupied while support is removed or not added.

6. place_line_plusX / place_line_minusX / place_line_plusY / place_line_minusY / place_line_plusZ / place_line_minusZ: These actions place a straight line of occupied and supported cells in one of the three principal directions.
   - Preconditions: A robot is at the start of the line and another robot, at a related coordinate, provides support. The target cells must be free of occupancy and the support conditions must hold for the cells that will be created.
   - Effects: The robot moves to the far end of the line, the old cells are cleared, and a new line of occupied and supported cells is created at the destination.

7. place_right_angle_plusX_to_plusY / place_right_angle_plusX_to_minusY / place_right_angle_minusX_to_plusY / place_right_angle_minusX_to_minusY / place_right_angle_plusY_to_plusX / place_right_angle_plusY_to_minusX / place_right_angle_minusY_to_plusX / place_right_angle_minusY_to_minusX: These actions create right-angle turns between horizontal directions.
   - Preconditions: A robot is at the start of the corner, another robot provides support at the appropriate coordinate, and the target region is free of conflicting occupancy.
   - Effects: The robot moves to the corner destination with the new orientation, the old cells are cleared, and the new corner structure becomes occupied and supported.

8. traverse_right_angle_from_plusX_to_plusY / traverse_right_angle_from_plusX_to_minusY / traverse_right_angle_from_plusY_to_plusX / traverse_right_angle_from_plusY_to_minusX: These actions move a robot through a right-angle turn while maintaining structural constraints.
   - Preconditions: The robot starts in the correct orientation, the path satisfies the required coordinate relations, and the destination region has the necessary support and occupancy pattern.
   - Effects: The robot moves to the new position and orientation, the old cells are cleared, and the destination cells become occupied and supported as appropriate.

9. traverse_vertical_from_plusX / traverse_vertical_from_plusY: These actions move a robot from a horizontal orientation into a vertical traversal.
   - Preconditions: The robot is at a valid starting position, the destination is vertically reachable, and the target area is clear and supported.
   - Effects: The robot moves upward into orientation `ang450`, and the destination structure becomes occupied and supported.

10. traverse_horizontal_to_plusX / traverse_horizontal_to_minusX / traverse_horizontal_to_plusY / traverse_horizontal_to_minusY: These actions move a robot horizontally while in the `ang450` orientation.
    - Preconditions: The robot is at the starting position with orientation `ang450`, the destination satisfies the required coordinate relations, and the destination area is clear and supported.
    - Effects: The robot moves to the destination with orientation `ang0` or `ang90` depending on direction, and the destination cells become occupied and supported.

11. place_ceiling_to_plusX / place_ceiling_to_minusX / place_ceiling_to_plusY / place_ceiling_to_minusY: These actions create elevated ceiling-like structures using two robots.
    - Preconditions: One robot performs the placement while another robot, at a related coordinate, provides support. The target region must be clear, and the support relation must hold at the supporting coordinate.
    - Effects: The placing robot moves to the new elevated position, a set of cells at the destination becomes occupied, and the old cells are cleared.

Overall, the domain models coordinated movement and construction in a 3D grid, where identical robots can build supported structures, traverse them, and create more complex shapes such as lines, corners, and ceilings.
