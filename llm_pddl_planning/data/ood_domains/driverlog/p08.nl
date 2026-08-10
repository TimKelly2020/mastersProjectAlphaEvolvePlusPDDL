You are coordinating a logistics operation involving drivers, trucks, and packages. Drivers can walk or drive trucks between locations, and load or unload packages into trucks.

Initially:
- There are 3 drivers (driver1, driver2, driver3), 3 trucks (truck1, truck2, truck3), and 7 packages (package1 to package7).
- There are 3 standard locations (s0, s1, s2) and 3 paths between locations (p1-0, p2-0, p2-1).
- Each driver is at a specific location:
  - driver1 is at s2
  - driver2 is at s0
  - driver3 is at s1
- Each truck is at location s2 and is empty:
  - truck1 is at s2
  - truck2 is at s2
  - truck3 is at s2
- Each package is at a specific location:
  - package1 is at s0
  - package2 is at s1
  - package3 is at s0
  - package4 is at s0
  - package5 is at s1
  - package6 is at s2
  - package7 is at s2
- Paths and links connect locations, allowing drivers to walk and trucks to be driven between them. For example:
  - There is a path from s1 to p1-0 and from p1-0 to s1.
  - There is a path from s0 to p1-0 and from p1-0 to s0.
  - There is a path from s2 to p2-0 and from p2-0 to s2.
  - There is a path from s0 to p2-0 and from p2-0 to s0.
  - There is a path from s2 to p2-1 and from p2-1 to s2.
  - There is a path from s1 to p2-1 and from p2-1 to s1.
  - There is a link from s0 to s1 and from s1 to s0.
  - There is a link from s0 to s2 and from s2 to s0.
  - There is a link from s1 to s2 and from s2 to s1.

Your goal is to achieve the following configuration:
- Drivers must be at specific locations:
  - driver1 at s2
  - driver2 at s0
- Trucks must be at specific locations:
  - truck2 at s1
  - truck3 at s0
- Packages must be at specific locations:
  - package1 at s2
  - package2 at s0
  - package3 at s1
  - package4 at s2
  - package5 at s1
  - package6 at s2
  - package7 at s1