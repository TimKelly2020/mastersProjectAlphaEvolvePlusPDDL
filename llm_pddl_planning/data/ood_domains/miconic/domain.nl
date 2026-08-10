The Miconic domain models an elevator system in a building with multiple floors and passengers. Each passenger has an origin floor where they start and a destination floor where they want to go. The lift can move between floors, board passengers at their origin floor, and drop them off at their destination floor.

The domain includes four actions:

1. board: This action lets a passenger board the lift. The preconditions are that the location is a valid floor, the person is a passenger, the lift is currently at that floor, and that floor is the passenger’s origin floor. The effect is that the passenger becomes boarded.

2. depart: This action lets a boarded passenger leave the lift at their destination floor. The preconditions are that the location is a valid floor, the person is a passenger, the lift is at that floor, that floor is the passenger’s destination floor, and the passenger is currently boarded. The effect is that the passenger is no longer boarded and is marked as served.

3. up: This action moves the lift upward from one floor to another. The preconditions are that both floors are valid, the lift is currently at the lower floor, and the second floor is above the first. The effect is that the lift is now at the upper floor and no longer at the original floor.

4. down: This action moves the lift downward from one floor to another. The preconditions are that both floors are valid, the lift is currently at the higher floor, and the second floor is below the first. The effect is that the lift is now at the lower floor and no longer at the original floor.