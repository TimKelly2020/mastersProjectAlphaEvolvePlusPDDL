You are managing two gardeners tasked with planting seeds in a garden composed of a 5x4 grid of plots. Each plot can be planted with either white or black seeds, and the gardeners can move in the four cardinal directions (north, south, east, west) and plant seeds in the adjacent plots. The goal is to plant specific plots with designated species while minimizing the total cost of actions.

Initially:
- The total cost of actions is 0.
- Gardener1 is at plot garden_plot_1-1 and has white seeds.
- Gardener2 is at plot garden_plot_0-3 and has black seeds.
- Both white and black seeds are available for switching.
- All plots in the garden are fallow (unplanted).
- The plots have the following adjacency relationships:
  - Each plot is adjacent to the plots directly north, south, east, and west of it, if such a plot exists within the grid boundaries.

Your goal is to have the following plots planted with the specified species:
- garden_plot_1-1 with white
- garden_plot_1-2 with black
- garden_plot_1-3 with white
- garden_plot_1-4 with black
- garden_plot_2-1 with black
- garden_plot_2-2 with white
- garden_plot_2-3 with black
- garden_plot_2-4 with white
- garden_plot_3-1 with white
- garden_plot_3-2 with black
- garden_plot_3-3 with white
- garden_plot_3-4 with black
- garden_plot_4-1 with black
- garden_plot_4-2 with white
- garden_plot_4-3 with black
- garden_plot_4-4 with white

The actions available to achieve this goal, along with their costs, are as follows:
- Switching seeds (garden_switch-seed) increases the total cost by 5.
- Planting a seed to the north (garden_seed-north) or south (paint-garden_south) of the gardener's current position increases the total cost by 2.
- Moving the gardener to a plot to the north (garden_north) increases the total cost by 3.
- Moving the gardener to a plot to the south (garden_south), east (garden_east), or west (garden_west) increases the total cost by 1.

The objective is to minimize the total cost while achieving the goal of having the specified plots planted with the correct species.