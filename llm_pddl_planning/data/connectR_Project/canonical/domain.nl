The agent_canonical domain describes a 3D construction and navigation task for multiple agents. Agents can move through a structured coordinate space, build or extend supported lines of occupied cells, traverse either supported or unsupported regions depending on their orientation, and place structures such as horizontal lines, vertical segments, right-angle corners, and ceiling-like extensions. The domain uses coordinates, orientations, and support relations to control where agents can move and where new occupied cells can be created.

The domain includes many actions, which can be grouped into a few main categories:

1. insert: This action inserts an agent into the workspace at a new coordinate and creates a short supported segment of occupied cells.
   - Preconditions: One agent must be outside the workspace, another agent must already be positioned at a supporting location, the target coordinates must be consecutive according to the `plus_one` relations, and the target cells must not already be occupied (`dyn_at` must be false there).
   - Effects: The outside agent is moved into the workspace at the target coordinate with orientation `ang0`, and several adjacent cells become occupied and supported.

2. traverse_supported_plusX / traverse_supported_minusX: These actions move an agent horizontally along the X axis over supported terrain while facing `ang0`.
   - Preconditions: The agent must be at the starting position with orientation `ang0`, the destination must be aligned in Y and Z, the path must satisfy the required spacing constraints, and the relevant cells along the route must be supported and appropriately occupied or unoccupied depending on the direction.
   - Effects: The agent moves to the destination position, the old position is cleared of dynamic occupancy and support, and the destination becomes occupied and supported.

3. traverse_supported_plusY / traverse_supported_minusY: These actions move an agent horizontally along the Y axis over supported terrain while facing `ang90`.
   - Preconditions: The agent must be at the starting position with orientation `ang90`, the destination must match in X and Z, and the path must satisfy the required occupancy and support conditions.
   - Effects: The agent moves to the destination, the previous position loses occupancy and support, and the destination becomes occupied and supported.

4. traverse_supported_plusZ / traverse_supported_minusZ: These actions move an agent vertically along the Z axis while staying on supported structure.
   - Preconditions: The agent must be oriented `ang450`, the destination must be one level above or below as specified, and the surrounding cells must satisfy the required occupancy and support constraints.
   - Effects: The agent moves to the new vertical position, the old position is cleared, and the destination becomes occupied and supported.

5. traverse_hanging_plusX / traverse_hanging_minusX / traverse_hanging_plusY / traverse_hanging_minusY / traverse_hanging_plusZ / traverse_hanging_minusZ: These actions move an agent through hanging or unsupported regions.
   - Preconditions: The agent must be in the correct orientation, the path must satisfy the required coordinate relations, and the relevant cells must have the necessary occupancy/support pattern for a hanging traversal.
   - Effects: The agent moves to the destination, the previous position is cleared, and the destination may become occupied while support is removed or not added, reflecting traversal through unsupported space.

6. place_line_plusX / place_line_minusX / place_line_plusY / place_line_minusY / place_line_plusZ / place_line_minusZ: These actions place a straight line of occupied and supported cells in one of the three principal directions.
   - Preconditions: Two agents are involved: one performs the placement and the other acts as a supporting agent. The agents must be positioned appropriately, the target line must be clear of dynamic occupancy, and the support conditions must hold for the cells that will be created.
   - Effects: The acting agent moves to the far end of the line, the old cells are cleared, and a new line of occupied and supported cells is created at the destination.

7. place_right_angle_from_plusX_to_plusY / place_right_angle_from_plusX_to_minusY / place_right_angle_from_minusX_to_plusY / place_right_angle_from_minusX_to_minusY / place_right_angle_from_plusY_to_plusX / place_right_angle_from_plusY_to_minusX / place_right_angle_from_minusY_to_plusX / place_right_angle_from_minusY_to_minusX: These actions create right-angle turns between horizontal directions.
   - Preconditions: Two agents are again required, with one providing support. The acting agent must be at the start of the corner, the support agent must be at the appropriate supporting coordinate, and the target region must be free of conflicting dynamic occupancy.
   - Effects: The acting agent moves to the corner destination with the new orientation, the old cells are cleared, and the new corner structure becomes occupied and supported.

8. traverse_right_angle_from_plusX_to_plusY / traverse_right_angle_from_plusX_to_minusY / traverse_right_angle_from_plusY_to_plusX / traverse_right_angle_from_plusY_to_minusX: These actions move an agent through a right-angle turn while maintaining structural constraints.
   - Preconditions: The agent must start in the correct orientation, the path must satisfy the required coordinate relations, and the destination region must have the necessary support and occupancy pattern.
   - Effects: The agent moves to the new position and orientation, the old cells are cleared, and the destination cells become occupied and supported as appropriate.

9. traverse_vertical_from_plusX / traverse_vertical_from_plusY: These actions move an agent from a horizontal orientation into a vertical traversal.
   - Preconditions: The agent must be at a valid starting position, the destination must be vertically reachable, and the target area must be clear and supported.
   - Effects: The agent moves upward into orientation `ang450`, and the destination structure becomes occupied and supported.

10. traverse_horizontal_to_plusX / traverse_horizontal_to_minusX / traverse_horizontal_to_plusY / traverse_horizontal_to_minusY: These actions move an agent horizontally while in the `ang450` orientation.
    - Preconditions: The agent must be at the starting position with orientation `ang450`, the destination must satisfy the required coordinate relations, and the destination area must be clear while supported.
    - Effects: The agent moves to the destination with orientation `ang0` or `ang90` depending on direction, and the destination cells become occupied and supported.

11. place_ceiling_to_plusX / place_ceiling_to_minusX / place_ceiling_to_plusY / place_ceiling_to_minusY: These actions create elevated ceiling-like structures using two agents.
    - Preconditions: One agent performs the placement while another agent provides support at a related coordinate. The target region must be clear, and the support relation must hold at the supporting coordinate.
    - Effects: The acting agent moves to the new elevated position, and a set of cells at the destination becomes occupied; the old cells are cleared.

Overall, the domain models coordinated movement and construction in a 3D grid, where agents can build supported structures, traverse them, and create more complex shapes such as lines, corners, and ceilings.