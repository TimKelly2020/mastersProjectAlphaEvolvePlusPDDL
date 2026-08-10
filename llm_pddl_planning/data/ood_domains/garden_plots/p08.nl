You are managing two gardeners tasked with planting seeds of different species in a garden composed of multiple plots arranged in a grid. The gardeners can switch seeds, seed plots in various directions, and move around the garden, all while keeping track of the total cost of their actions.

Initially:
- The total cost of actions is 0.
- Gardener1 is at plot garden_plot_4-2 and has white seeds.
- Gardener2 is at plot garden_plot_5-3 and has black seeds.
- Both white and black seeds are available for use.
- All garden plots from garden_plot_0-1 to garden_plot_5-3 are fallow (unplanted).
- The garden plots have the following adjacency relationships:
  - Each plot has a north, south, east, and west adjacent plot, forming a 6x3 grid.
  - The north relationship is defined for plots directly above each plot.
  - The south relationship is defined for plots directly below each plot.
  - The east relationship is defined for plots directly to the right of each plot.
  - The west relationship is defined for plots directly to the left of each plot.

Your goal is to have the following plots planted:
- garden_plot_1-1 with white species
- garden_plot_1-2 with black species
- garden_plot_1-3 with white species
- garden_plot_2-1 with black species
- garden_plot_2-2 with white species
- garden_plot_2-3 with black species
- garden_plot_3-1 with white species
- garden_plot_3-2 with black species
- garden_plot_3-3 with white species
- garden_plot_4-1 with black species
- garden_plot_4-2 with white species
- garden_plot_4-3 with black species
- garden_plot_5-1 with white species
- garden_plot_5-2 with black species
- garden_plot_5-3 with white species

The metric for success is to minimize the total cost of the actions taken to achieve this goal.