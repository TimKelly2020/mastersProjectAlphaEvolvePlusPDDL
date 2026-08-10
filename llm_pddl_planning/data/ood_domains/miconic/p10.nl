You are controlling an elevator lift in a building with 6 floors, named f0 through f5, and 3 passengers, named p0, p1, and p2.

The lift can move upward or downward between floors, and passengers can board the lift at their origin floor and depart from the lift at their destination floor. A passenger is considered served only after departing at their destination floor.

Initially:
- All three passengers p0, p1, and p2 exist.
- All six floors f0, f1, f2, f3, f4, and f5 exist.
- The floor ordering is given by the following above relations:
  - f0 is above f1, f2, f3, f4, and f5.
  - f1 is above f2, f3, f4, and f5.
  - f2 is above f3, f4, and f5.
  - f3 is above f4 and f5.
  - f4 is above f5.
- Passenger p0 starts at origin floor f1 and wants to go to destination floor f4.
- Passenger p1 starts at origin floor f3 and wants to go to destination floor f1.
- Passenger p2 starts at origin floor f5 and wants to go to destination floor f1.
- The lift starts at floor f0.

Your goal is to ensure that all three passengers are served:
- p0 must be served.
- p1 must be served.
- p2 must be served.