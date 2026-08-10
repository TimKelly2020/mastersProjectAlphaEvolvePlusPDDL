You are controlling an elevator in a building with 4 floors: f0, f1, f2, and f3. Two passengers, p0 and p1, must be transported to their destinations. The lift can move up or down between floors, passengers can board only at their origin floor, and they can depart only at their destination floor once they are boarded.

Initially:
- p0 is a passenger whose origin floor is f3 and whose destination floor is f0.
- p1 is a passenger whose origin floor is f0 and whose destination floor is f2.
- f0, f1, f2, and f3 are all valid floors.
- The floor ordering is given by the following above relations:
  - f0 is above f1, f2, and f3.
  - f1 is above f2 and f3.
  - f2 is above f3.
- The lift starts at floor f0.
- No other initial facts are stated.

Your goal is to ensure that:
- p0 is served.
- p1 is served.