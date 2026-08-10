The aviary roosting domain models a scenario where birds need to be moved between perches in an aviary. The goal is to rearrange the birds according to a specified configuration while minimizing the total cost of the moves.

The domain defines the following actions:

1. move-aviary_perch-to-aviary_perch: This action moves a bird from one perch to another. The preconditions are that the bird is clear (no other bird is behind it), the destination perch is clear, and the bird is currently at the source perch. The effect is that the bird is now at the destination perch, the destination perch is no longer clear, the source perch is clear, and the total cost is increased by 1.

2. move-aviary_perch-to-aviary_bird: This action moves a bird from a perch to a position behind another bird. The preconditions are that the moving bird is clear, the destination bird is clear, the moving bird is at the source perch, and the destination bird is at a perch. The effect is that the moving bird is now behind the destination bird, the source perch is clear, the destination bird is no longer clear, the moving bird is no longer at a perch, and the total cost is increased by 1.

3. move-aviary_bird-to-aviary_perch: This action moves a bird from behind another bird to a perch. The preconditions are that the moving bird is clear, the destination perch is clear, and the moving bird is behind the source bird. The effect is that the moving bird is now at the destination perch, the destination perch is no longer clear, the source bird is clear, the moving bird is no longer behind the source bird, and the total cost is increased by 1.

4. move-aviary_bird-to-aviary_bird: This action moves a bird from behind one bird to behind another bird. The preconditions are that the moving bird is clear, the destination bird is clear, the moving bird is behind the source bird, and the destination bird is at a perch. The effect is that the moving bird is now behind the destination bird, the source bird is clear, the destination bird is no longer clear, the moving bird is no longer behind the source bird, and the total cost is increased by 1.

The problem instance specifies the initial and goal configurations of birds on perches, and the objective is to achieve the goal configuration with the minimum possible cost, as indicated by the `aviary_total-cost` function.