The garden floor-garden plot domain is designed for planning the activities of gardeners who are seeding different species of plants in a garden with multiple plots. The domain includes actions for switching seeds, seeding in different directions, and moving the gardener in different directions, all while keeping track of the total cost of these actions.

The actions defined in this domain include:

1. garden_switch-seed: This action allows a gardener to switch the type of seed they are holding. The preconditions are that the gardener must currently have a certain species of seed, and the new species of seed must be available. The effect is that the gardener no longer has the old seed and now has the new seed, and the total cost is increased by 5.

2. garden_seed-north: This action allows a gardener to plant a seed in a plot to the north of their current position. The preconditions are that the gardener has the seed, is at a certain plot, the plot to the north is fallow, and the gardener is adjacent to the north plot. The effect is that the north plot is no longer fallow and is now planted with the species, and the total cost is increased by 2.

3. paint-garden_south: This action allows a gardener to plant a seed in a plot to the south of their current position. The preconditions are that the gardener has the seed, is at a certain plot, the plot to the south is fallow, and the gardener is adjacent to the south plot. The effect is that the south plot is no longer fallow and is now planted with the species, and the total cost is increased by 2.

4. garden_north: This action allows a gardener to move to a plot to the north. The preconditions are that the gardener is at a certain plot, the plot to the north is fallow, and the gardener is adjacent to the north plot. The effect is that the gardener is now at the north plot, the south plot becomes fallow, the north plot is no longer fallow, and the total cost is increased by 3.

5. garden_south: This action allows a gardener to move to a plot to the south. The preconditions are that the gardener is at a certain plot, the plot to the south is fallow, and the gardener is adjacent to the south plot. The effect is that the gardener is now at the south plot, the north plot becomes fallow, the south plot is no longer fallow, and the total cost is increased by 1.

6. garden_east: This action allows a gardener to move to a plot to the east. The preconditions are that the gardener is at a certain plot, the plot to the east is fallow, and the gardener is adjacent to the east plot. The effect is that the gardener is now at the east plot, the west plot becomes fallow, the east plot is no longer fallow, and the total cost is increased by 1.

7. garden_west: This action allows a gardener to move to a plot to the west. The preconditions are that the gardener is at a certain plot, the plot to the west is fallow, and the gardener is adjacent to the west plot. The effect is that the gardener is now at the west plot, the east plot becomes fallow, the west plot is no longer fallow, and the total cost is increased by 1.

The goal of the problem instance is to have certain plots planted with the white species, and the metric is to minimize the total cost of the actions taken to achieve this goal.