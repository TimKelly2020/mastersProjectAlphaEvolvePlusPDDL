You are coordinating a logistics operation involving drivers, trucks, and packages. Drivers can walk or drive trucks between locations, and load or unload packages into trucks.

Initially:
- There are 2 drivers (driver1 and driver2), 3 trucks (truck1 to truck3), and 6 packages (package1 to package6).
- There are 12 standard locations (s0 to s11) and 35 paths between locations (p0-2 to p11-10).
- Each driver is at a specific location:
  - driver1 is at s0
  - driver2 is at s9
- Each truck is at a specific location and is empty:
  - truck1 is at s3
  - truck2 is at s9
  - truck3 is at s2
- Each package is at a specific location:
  - package1 is at s4
  - package2 is at s6
  - package3 is at s5
  - package4 is at s6
  - package5 is at s0
  - package6 is at s2
- Paths and links connect locations, allowing drivers to walk and trucks to be driven between them. For example:
  - There is a path from s0 to p0-2 and from p0-2 to s0.
  - There is a link from s0 to s2 and from s2 to s0.
  - (All other paths and links are similarly defined between locations.)

Your goal is to achieve the following configuration:
- Driver1 must be at location s11.
- Trucks must be at specific locations:
  - truck2 at s8
  - truck3 at s4
- Packages must be at specific locations:
  - package1 at s5
  - package2 at s0
  - package3 at s4
  - package4 at s0
  - package6 at s5