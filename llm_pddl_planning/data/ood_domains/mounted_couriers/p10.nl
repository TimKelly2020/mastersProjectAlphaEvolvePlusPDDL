You are managing a logistics operation with couriers (riders) who deliver objects (scrolls) using trucks across various locations.

Initially:
- Couriers `cour_rider1` and `cour_rider2` are at locations `cour_s4` and `cour_s0`, respectively, and both are drivers.
- Trucks `cour_beast1`, `cour_beast2`, and `cour_beast3` are at locations `cour_s0`, `cour_s4`, and `cour_s5`, respectively, and all are empty.
- Scrolls `cour_scroll1`, `cour_scroll2`, `cour_scroll3`, `cour_scroll4`, `cour_scroll5`, and `cour_scroll6` are at locations `cour_s1`, `cour_s0`, `cour_s4`, `cour_s4`, `cour_s4`, and `cour_s2`, respectively.
- There are several locations: `cour_s0`, `cour_s1`, `cour_s2`, `cour_s3`, `cour_s4`, `cour_s5`, `cour_p1-0`, `cour_p1-4`, `cour_p1-5`, `cour_p2-1`, `cour_p2-3`, `cour_p3-0`, `cour_p3-1`, `cour_p3-5`, and `cour_p4-5`.
- Trails connect various pairs of locations, allowing couriers to walk between them. The trails are bidirectional and connect the following pairs of locations:
  - `cour_s1` ↔ `cour_p1-0`
  - `cour_s0` ↔ `cour_p1-0`
  - `cour_s1` ↔ `cour_p1-4`
  - `cour_s4` ↔ `cour_p1-4`
  - `cour_s1` ↔ `cour_p1-5`
  - `cour_s5` ↔ `cour_p1-5`
  - `cour_s2` ↔ `cour_p2-1`
  - `cour_s1` ↔ `cour_p2-1`
  - `cour_s2` ↔ `cour_p2-3`
  - `cour_s3` ↔ `cour_p2-3`
  - `cour_s3` ↔ `cour_p3-0`
  - `cour_s0` ↔ `cour_p3-0`
  - `cour_s3` ↔ `cour_p3-1`
  - `cour_s1` ↔ `cour_p3-1`
  - `cour_s3` ↔ `cour_p3-5`
  - `cour_s5` ↔ `cour_p3-5`
  - `cour_s4` ↔ `cour_p4-5`
  - `cour_s5` ↔ `cour_p4-5`
- Roads connect various pairs of locations, allowing trucks to drive between them. The roads are bidirectional and connect the following pairs of locations:
  - `cour_s0` ↔ `cour_s5`
  - `cour_s1` ↔ `cour_s0`
  - `cour_s1` ↔ `cour_s2`
  - `cour_s1` ↔ `cour_s4`
  - `cour_s1` ↔ `cour_s5`
  - `cour_s2` ↔ `cour_s0`
  - `cour_s3` ↔ `cour_s0`
  - `cour_s3` ↔ `cour_s1`
  - `cour_s3` ↔ `cour_s2`
  - `cour_s3` ↔ `cour_s4`
  - `cour_s4` ↔ `cour_s0`
  - `cour_s5` ↔ `cour_s3`
  - `cour_s5` ↔ `cour_s4`

Your goal is to achieve the following configuration:
- Courier `cour_rider1` must be at location `cour_s1`.
- Courier `cour_rider2` must be at location `cour_s0`.
- Scroll `cour_scroll1` must be at location `cour_s5`.
- Scroll `cour_scroll2` must be at location `cour_s1`.
- Scroll `cour_scroll3` must be at location `cour_s5`.
- Scroll `cour_scroll4` must be at location `cour_s1`.
- Scroll `cour_scroll5` must be at location `cour_s3`.
- Scroll `cour_scroll6` must be at location `cour_s2`.