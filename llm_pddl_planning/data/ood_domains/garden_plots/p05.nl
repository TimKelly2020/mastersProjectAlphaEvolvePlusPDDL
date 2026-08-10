You are managing two gardeners tasked with planting seeds in a garden with a grid of plots. Each plot can be planted with either white or black species of seeds. The gardeners can switch seeds, plant seeds in adjacent plots, and move in four cardinal directions. The goal is to plant specific plots with white or black seeds while minimizing the total cost of actions.

Initially:
- The total cost of actions is 0.
- Gardener1 is at plot garden_plot_4-1 and has white seeds.
- Gardener2 is at plot garden_plot_2-4 and has black seeds.
- Both white and black seeds are available for use.
- All garden plots from garden_plot_0-1 to garden_plot_4-4, except garden_plot_2-4 and garden_plot_4-1, are fallow (unplanted).
- The plots are arranged in a 5x4 grid with adjacent plots to the north, south, east, and west of each other, allowing for movement and planting in those directions.

Your goal is to have the following plots planted with the specified species:
- garden_plot_1-1 planted with white
- garden_plot_1-2 planted with black
- garden_plot_1-3 planted with white
- garden_plot_1-4 planted with black
- garden_plot_2-1 planted with black
- garden_plot_2-2 planted with white
- garden_plot_2-3 planted with black
- garden_plot_2-4 planted with white
- garden_plot_3-1 planted with white
- garden_plot_3-2 planted with black
- garden_plot_3-3 planted with white
- garden_plot_3-4 planted with black
- garden_plot_4-1 planted with black
- garden_plot_4-2 planted with white
- garden_plot_4-3 planted with black
- garden_plot_4-4 planted with white

The metric for success is to minimize the total cost incurred while achieving the goal.