You are coordinating a team of couriers (riders) who must deliver objects (scrolls) using trucks to various locations.

Initially:
- Courier `cour_rider1` is at location `cour_s1` and is driving.
- Courier `cour_rider2` is at location `cour_s0` and is driving.
- Truck `cour_beast1` is at location `cour_s1`, is empty, and is classified as a truck.
- Truck `cour_beast2` is at location `cour_s2`, is empty, and is classified as a truck.
- Scroll `cour_scroll1` is at location `cour_s0` and is classified as an object.
- Scroll `cour_scroll2` is at location `cour_s0` and is classified as an object.
- Scroll `cour_scroll3` is at location `cour_s1` and is classified as an object.
- Scroll `cour_scroll4` is at location `cour_s1` and is classified as an object.
- Locations `cour_s0`, `cour_s1`, `cour_s2`, `cour_p0-1`, `cour_p2-0`, and `cour_p2-1` are all classified as locations.
- Trails connect the following locations:
  - `cour_s0` and `cour_p0-1`
  - `cour_p0-1` and `cour_s0`
  - `cour_s1` and `cour_p0-1`
  - `cour_p0-1` and `cour_s1`
  - `cour_s2` and `cour_p2-0`
  - `cour_p2-0` and `cour_s2`
  - `cour_s0` and `cour_p2-0`
  - `cour_p2-0` and `cour_s0`
  - `cour_s2` and `cour_p2-1`
  - `cour_p2-1` and `cour_s2`
  - `cour_s1` and `cour_p2-1`
  - `cour_p2-1` and `cour_s1`
- Roads connect the following locations:
  - `cour_s1` and `cour_s0`
  - `cour_s0` and `cour_s1`
  - `cour_s1` and `cour_s2`
  - `cour_s2` and `cour_s1`
  - `cour_s2` and `cour_s0`
  - `cour_s0` and `cour_s2`

Your goal is to achieve the following:
- Courier `cour_rider2` must be at location `cour_s2`.
- Truck `cour_beast1` must be at location `cour_s1`.
- Truck `cour_beast2` must be at location `cour_s2`.
- Scroll `cour_scroll1` must be at location `cour_s1`.
- Scroll `cour_scroll2` must be at location `cour_s1`.
- Scroll `cour_scroll3` must be at location `cour_s2`.