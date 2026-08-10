You are managing a logistics operation where two drivers can walk or drive trucks between locations and handle packages by loading or unloading them onto trucks.

Initially:
- There are 2 drivers (driver1 and driver2), both at location s0.
- There are 2 trucks (truck1 and truck2), with truck1 at location s0 and truck2 at location s1, both empty.
- There are 3 packages (package1, package2, and package3), with package1 at location s2, and packages 2 and 3 at location s1.
- There are 3 standard locations (s0, s1, s2) and 4 paths (p0-1, p0-2, p1-0, p2-1) connecting the locations.
- The paths are bidirectional, allowing movement between locations s0 and s1, s0 and s2, and s1 and s2.
- There are also direct links between all three locations (s0, s1, s2), facilitating direct movement without the need for intermediate paths.

Your goal is to achieve the following state:
- Driver1 must be at location s1.
- Driver2 must be at location s1.
- Truck1 must be at location s2.
- Truck2 must be at location s0.
- Package1 must be at location s0.
- Package2 must be at location s2.
- Package3 must be at location s0.

To achieve these goals, you can use the actions to load and unload packages onto trucks, have drivers board and disembark trucks, drive trucks between locations, and have drivers walk between locations.