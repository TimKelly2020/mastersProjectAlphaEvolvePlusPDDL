You are managing a team of couriers (riders) who must deliver objects (scrolls) using trucks to various locations.

The environment consists of locations connected by trails and roads, and the couriers can walk along trails or drive trucks along roads. Couriers can load and unload scrolls onto trucks, board and disembark trucks, and drive trucks between locations.

Initially:
- Courier rider1 is at location s1 and is driving.
- Courier rider2 is at location s0 and is driving.
- Courier rider3 is at location s0 and is driving.
- Beast1, which is a truck, is at location s1 and is empty.
- Beast2, which is a truck, is at location s1 and is empty.
- Scroll1 is at location s0.
- Scroll2 is at location s0.
- Scroll3 is at location s2.
- Scroll4 is at location s2.
- Scroll5 is at location s1.
- Locations s0, s1, s2, p0-1, p0-2, and p1-2 are all specified.
- Trails connect the following locations:
  - s0 and p0-1
  - p0-1 and s0
  - s1 and p0-1
  - p0-1 and s1
  - s0 and p0-2
  - p0-2 and s0
  - s2 and p0-2
  - p0-2 and s2
  - s1 and p1-2
  - p1-2 and s1
  - s2 and p1-2
  - p1-2 and s2
- Roads connect the following locations:
  - s0 and s1
  - s1 and s0
  - s0 and s2
  - s2 and s0
  - s1 and s2
  - s2 and s1

Your goal is to achieve the following configuration:
- Courier rider2 must be at location s2.
- Beast1 must be at location s2.
- Beast2 must be at location s2.
- Scroll1 must be at location s1.
- Scroll2 must be at location s1.
- Scroll3 must be at location s1.
- Scroll4 must be at location s0.
- Scroll5 must be at location s1.