You are controlling an elevator in a building with 4 floors: f0, f1, f2, and f3. Two passengers, p0 and p1, need to be transported. The lift can move up or down between floors, passengers can board only at their origin floor, and they can depart only at their destination floor. A passenger is considered served once they have departed at their destination.

Initially:
- There are two passengers: p0 and p1.
- There are four floors: f0, f1, f2, and f3.
- The floor ordering is such that:
  - f1 is above f0
  - f2 is above f0
  - f3 is above f0
  - f2 is above f1
  - f3 is above f1
  - f3 is above f2
- Passenger p0 starts at origin floor f1 and has destination floor f3.
- Passenger p1 starts at origin floor f2 and has destination floor f3.
- The lift is initially at floor f0.

Your goal is to ensure that:
- Passenger p0 is served.
- Passenger p1 is served.