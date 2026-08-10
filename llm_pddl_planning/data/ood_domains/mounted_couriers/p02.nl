You are coordinating a team of couriers (riders) who must deliver objects (scrolls) using trucks (beasts) to various locations.

Initially:
- There are two couriers: `cour_rider1` and `cour_rider2`. Both are at location `cour_s0` and are drivers.
- There are two trucks: `cour_beast1` at location `cour_s0` and `cour_beast2` at location `cour_s1`. Both trucks are empty and are considered trucks (`cour_TRUCK`).
- There are three scrolls: `cour_scroll1` is at location `cour_s2`, `cour_scroll2` and `cour_scroll3` are at location `cour_s1`. All scrolls are objects (`cour_OBJ`).
- There are seven locations: `cour_s0`, `cour_s1`, `cour_s2`, `cour_p0-1`, `cour_p0-2`, `cour_p1-0`, and `cour_p2-1`. All are considered locations (`cour_LOCATION`).
- Trails connect the following locations:
  - `cour_s0` and `cour_p0-1`
  - `cour_s1` and `cour_p0-1`
  - `cour_s0` and `cour_p0-2`
  - `cour_s2` and `cour_p0-2`
  - `cour_s2` and `cour_p2-1`
  - `cour_s1` and `cour_p2-1`
- Roads connect the following locations:
  - `cour_s0` and `cour_s2`
  - `cour_s1` and `cour_s0`
  - `cour_s1` and `cour_s2`

Your goal is to achieve the following:
- `cour_rider1` must be at location `cour_s1`.
- `cour_rider2` must be at location `cour_s1`.
- `cour_beast1` (truck) must be at location `cour_s2`.
- `cour_beast2` (truck) must be at location `cour_s0`.
- `cour_scroll1` must be at location `cour_s0`.
- `cour_scroll2` must be at location `cour_s2`.
- `cour_scroll3` must be at location `cour_s0`.