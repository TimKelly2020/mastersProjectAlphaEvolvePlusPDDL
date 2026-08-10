You are managing a team of couriers (riders) who must deliver objects (scrolls) using trucks to various locations.

The environment consists of locations connected by trails and roads. Couriers can walk on trails and drive trucks on roads. They can load and unload scrolls onto trucks, board and disembark from trucks, and drive trucks between locations.

Initially:
- Couriers rider1, rider2, and rider3 are at locations s1, s1, and s0, respectively, and they are all drivers.
- Trucks beast1 and beast2 are at locations s1 and s0, respectively, and both are empty.
- Scrolls scroll1 and scroll2 are at location s2, while scroll3 is at location s0, and scroll4 is at location s1.
- Locations s0, s1, s2, p0-1, p1-0, p1-2, and p2-1 are all distinct places in the environment.
- Trails connect locations as follows:
  - s0 is connected to p0-1, and vice versa.
  - s1 is connected to p0-1 and p1-2, and vice versa for both.
  - s2 is connected to p1-2, and vice versa.
- Roads connect locations as follows:
  - s0 is connected to s2 and s1, and vice versa for both.
  - s1 is connected to s0 and s2, and vice versa for both.
  - s2 is connected to s0 and s1, and vice versa for both.

Your goal is to achieve the following configuration:
- Rider1 must be at location s1.
- Rider2 must be at location s0.
- Rider3 must be at location s1.
- Truck beast1 must be at location s1.
- Truck beast2 must be at location s2.
- Scroll1 must be at location s1.
- Scroll2 must be at location s2.
- Scroll3 must be at location s2.
- Scroll4 must be at location s0.