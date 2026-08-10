You are managing a team of couriers (riders) who must deliver objects (scrolls) using trucks (beasts) to various locations in a logistics environment.

Initially:
- There are three couriers: cour_rider1, cour_rider2, and cour_rider3.
- There are three trucks: cour_beast1, cour_beast2, and cour_beast3.
- There are six scrolls: cour_scroll1, cour_scroll2, cour_scroll3, cour_scroll4, cour_scroll5, and cour_scroll6.
- There are six locations: cour_s0, cour_s1, cour_s2, cour_p0-1, cour_p0-2, and cour_p2-1.
- Courier cour_rider1 is at location cour_s1 and is driving.
- Courier cour_rider2 is at location cour_s2 and is driving.
- Courier cour_rider3 is at location cour_s2 and is driving.
- Truck cour_beast1 is at location cour_s1 and is empty.
- Truck cour_beast2 is at location cour_s1 and is empty.
- Truck cour_beast3 is at location cour_s1 and is empty.
- Scroll cour_scroll1 is at location cour_s0.
- Scroll cour_scroll2 is at location cour_s2.
- Scroll cour_scroll3 is at location cour_s1.
- Scroll cour_scroll4 is at location cour_s1.
- Scroll cour_scroll5 is at location cour_s1.
- Scroll cour_scroll6 is at location cour_s0.
- Trails connect the following locations:
  - cour_s0 and cour_p0-1
  - cour_s1 and cour_p0-1
  - cour_s0 and cour_p0-2
  - cour_s2 and cour_p0-2
  - cour_s2 and cour_p2-1
  - cour_s1 and cour_p2-1
- Roads connect the following locations:
  - cour_s1 and cour_s0
  - cour_s1 and cour_s2
  - cour_s2 and cour_s0

Your goal is to achieve the following configuration:
- Courier cour_rider1 is at location cour_s0.
- Courier cour_rider2 is at location cour_s0.
- Truck cour_beast1 is at location cour_s1.
- Truck cour_beast2 is at location cour_s0.
- Scroll cour_scroll1 is at location cour_s0.
- Scroll cour_scroll2 is at location cour_s1.
- Scroll cour_scroll3 is at location cour_s1.
- Scroll cour_scroll4 is at location cour_s2.
- Scroll cour_scroll5 is at location cour_s0.
- Scroll cour_scroll6 is at location cour_s0.

Couriers can load and unload scrolls onto trucks, board and disembark trucks, drive trucks between locations connected by roads, and walk between locations connected by trails to fulfill these delivery tasks.