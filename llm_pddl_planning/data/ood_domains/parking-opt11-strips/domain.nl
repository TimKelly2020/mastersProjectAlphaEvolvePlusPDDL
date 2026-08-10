The parking domain is a planning domain that simulates the task of parking cars along a curb. Cars can be moved from one curb to another or behind another car. The goal is to arrange the cars in a specific order with minimal movement cost.

The domain includes the following actions:

1. move-curb-to-curb: This action moves a car from one curb to another. The preconditions are that the car is clear (no car is parked behind it), the destination curb is clear, and the car is currently at the source curb. The effect is that the destination curb is no longer clear, the source curb becomes clear, the car is now at the destination curb, and the total cost is increased by 1.

2. move-curb-to-car: This action parks a car behind another car that is already parked at a curb. The preconditions are that the car to be moved is clear, the destination car is clear and at a curb, and the car to be moved is currently at a curb. The effect is that the destination car is no longer clear, the source curb becomes clear, the car is now behind the destination car, the car is no longer considered to be at a curb, and the total cost is increased by 1.

3. move-car-to-curb: This action moves a car from behind another car to a clear curb. The preconditions are that the car to be moved is clear, the destination curb is clear, and the car is currently behind another car. The effect is that the destination curb is no longer clear, the car that was in front of the moving car is now clear, the car is now at the destination curb, the car is no longer behind the other car, and the total cost is increased by 1.

4. move-car-to-car: This action moves a car from behind one car to behind another car. The preconditions are that the car to be moved is clear, the destination car is clear and at a curb, and the car to be moved is currently behind another car. The effect is that the destination car is no longer clear, the car that was in front of the moving car is now clear, the car is now behind the destination car, the car is no longer behind the original car, and the total cost is increased by 1.

The problem instance defines a specific initial state of cars parked at curbs and behind other cars, and a goal state that specifies the desired arrangement of cars. The metric to minimize is the total cost of moving the cars to achieve the goal state.