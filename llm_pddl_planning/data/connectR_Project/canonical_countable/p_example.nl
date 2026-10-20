You are working in the `canonical` domain, which involves identical robots moving and building in a 3D coordinate space with orientations and support constraints. Robots are not individually named; they are tracked by position and by a count of how many remain outside the workspace.

Initially:
- The coordinates are `c0, c1, c2, c3, c4, c5`, where `plus_one` links each coordinate to the next (`c0 -> c1 -> c2 -> c3 -> c4 -> c5`).
- `plus_three` holds for `(c0, c3)`, `(c1, c4)` and `(c2, c5)`.
- `plus_four` holds for `(c0, c4)` and `(c1, c5)`.
- The robot counts are `s0, s1, s2`, where `robot_less` holds for `(s1, s0)` and `(s2, s1)`. Count `s2` is marked `is_outside`, meaning 2 robots remain outside the workspace.
- One robot is inside the workspace at coordinate `(c0, c3, c0)` with orientation `ang0`.
- The following cells are dynamically occupied:
  - `(c0, c3, c0)`
  - `(c1, c3, c0)`
  - `(c2, c3, c0)`
  - `(c3, c3, c0)`
- The following cells are supported:
  - `(c0, c3, c0)`
  - `(c1, c3, c0)`
  - `(c2, c3, c0)`
  - `(c3, c3, c0)`
- There is an aperture at coordinate `(c0, c3, c1)` with orientation `ang0`.

Your goal is to satisfy both of the following conditions:
- The cell `(c4, c4, c2)` must not be dynamically occupied.
- At least one of the following cells must be dynamically occupied:
  - `(c3, c4, c2)`
  - `(c5, c4, c2)`
  - `(c4, c3, c2)`
  - `(c4, c5, c2)`
  - `(c4, c4, c1)`
  - `(c4, c4, c3)`
