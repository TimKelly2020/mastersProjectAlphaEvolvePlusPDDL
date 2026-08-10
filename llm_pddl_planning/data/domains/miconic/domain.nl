The miconic domain models an elevator system where passengers have specific origin and destination floors. The goal is to transport passengers from their origin to their destination floors using the elevator.

The domain includes the following actions:

1. board: This action allows a passenger to board the elevator. The preconditions are that the elevator is at a floor, the passenger is at the same floor, and the floor is the origin floor for the passenger. The effect is that the passenger is now considered to have boarded the elevator.

2. depart: This action allows a passenger to depart from the elevator. The preconditions are that the elevator is at a floor, the passenger is in the elevator, and the floor is the destination floor for the passenger. The effect is that the passenger is no longer in the elevator and is considered to have been served (i.e., has arrived at their destination).

3. up: This action moves the elevator up from one floor to a floor directly above it. The preconditions are that the elevator is at the lower floor and there is a floor directly above it. The effect is that the elevator is now at the higher floor and no longer at the lower floor.

4. down: This action moves the elevator down from one floor to a floor directly below it. The preconditions are that the elevator is at the higher floor and there is a floor directly below it. The effect is that the elevator is now at the lower floor and no longer at the higher floor.

These actions allow the elevator to pick up passengers from their origin floors, move between floors, and drop passengers off at their destination floors.