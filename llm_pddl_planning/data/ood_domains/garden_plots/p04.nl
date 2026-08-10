You are managing two gardeners tasked with planting seeds in a garden composed of a 5x4 grid of plots. Each plot can be planted with either white or black species of seeds. The gardeners can switch seeds, plant seeds in adjacent plots, and move in four cardinal directions: north, south, east, and west. Each action incurs a cost, and your goal is to minimize the total cost of planting the garden.

Initially:
- The total cost is 0.
- Gardener1 is at plot garden_plot_0-3 and has white seeds.
- Gardener2 is at plot garden_plot_3-4 and has black seeds.
- Both white and black seeds are available for use.
- All garden plots are fallow (unplanted).
- The garden plots have the following adjacency relationships:
  - Each plot is adjacent to the plots directly north, south, east, and west of it, if such plots exist within the grid boundaries.

Your goal is to have the following plots planted:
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

The metric for success is to minimize the total cost of all actions taken to achieve the goal.