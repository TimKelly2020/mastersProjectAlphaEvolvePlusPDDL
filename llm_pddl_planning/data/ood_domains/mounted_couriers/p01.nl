You are coordinating the actions of couriers (riders) who need to deliver objects (scrolls) using trucks to various locations.

The environment consists of locations connected by trails and roads, two couriers, two trucks (beasts), and two scrolls. Couriers can load and unload scrolls onto trucks, board and disembark trucks, drive trucks between locations connected by roads, and walk between locations connected by trails.

Initially:
- Courier rider1 is at location s2 and is driving.
- Courier rider2 is also at location s2 and is driving.
- Truck beast1 is at location s0, is empty, and is classified as a truck.
- Truck beast2 is at location s0, is empty, and is classified as a truck.
- Scroll1 is at location s0 and is classified as an object.
- Scroll2 is at location s0 and is classified as an object.
- Locations s0, s1, s2, p1-0, and p1-2 are all classified as locations.
- There are trails connecting the following locations:
  - s1 and p1-0
  - p1-0 and s1
  - s0 and p1-0
  - p1-0 and s0
  - s1 and p1-2
  - p1-2 and s1
  - s2 and p1-2
  - p1-2 and s2
- There are roads connecting the following locations:
  - s0 and s1
  - s1 and s0
  - s0 and s2
  - s2 and s0
  - s2 and s1
  - s1 and s2

Your goal is to achieve the following configuration:
- Courier rider1 must be at location s1.
- Truck beast1 must be at location s1.
- Scroll1 must be at location s0.
- Scroll2 must also be at location s0.