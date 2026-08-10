You are managing gardeners who are tasked with planting seeds of different species in a garden with multiple plots. The gardeners can switch seeds, plant seeds in adjacent plots, and move in four cardinal directions (north, south, east, west). Each action incurs a cost, and the objective is to minimize the total cost while achieving the goal of planting specific species in certain plots.

Initially:
- The total cost of actions is 0.
- Gardener1 is at plot garden_plot_0-1 and has white seeds.
- Gardener2 is at plot garden_plot_2-2 and has black seeds.
- White and black seeds are available species.
- The following plots are fallow (unplanted): garden_plot_0-2, garden_plot_0-3, garden_plot_1-1, garden_plot_1-2, garden_plot_1-3, garden_plot_2-1, garden_plot_2-3, garden_plot_3-1, garden_plot_3-2, and garden_plot_3-3.
- Adjacency relationships for movement and planting are defined as follows:
  - North of garden_plot_0-1 is garden_plot_1-1, and so on for each plot in the grid.
  - South of garden_plot_1-1 is garden_plot_0-1, and so on for each plot in the grid.
  - East of garden_plot_0-1 is garden_plot_0-2, and so on for each plot in the grid.
  - West of garden_plot_0-2 is garden_plot_0-1, and so on for each plot in the grid.

Your goal is to have the following plots planted with the white species:
- garden_plot_1-1
- garden_plot_1-2
- garden_plot_1-3

The metric for success is to minimize the total cost incurred while achieving this goal.