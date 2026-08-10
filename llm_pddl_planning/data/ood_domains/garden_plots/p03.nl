You are managing two gardeners tasked with planting seeds in a garden with multiple plots. The garden is organized in a 5x3 grid, and the gardeners can switch seeds, seed plots in different directions, and move in different directions. The goal is to plant specific plots with white or black species while minimizing the total cost of actions.

Initially:
- The total cost of actions is 0.
- Gardener1 is at plot garden_plot_2-3 and has white seeds.
- Gardener2 is at plot garden_plot_1-1 and has black seeds.
- Both white and black seeds are available for use.
- The following plots are fallow (unplanted): garden_plot_0-1, garden_plot_0-2, garden_plot_0-3, garden_plot_1-2, garden_plot_1-3, garden_plot_2-1, garden_plot_2-2, garden_plot_3-1, garden_plot_3-2, garden_plot_3-3, garden_plot_4-1, garden_plot_4-2, and garden_plot_4-3.
- The plots have the following adjacency relationships:
  - North-South connections:
    - garden_plot_0-1 is north of garden_plot_1-1, which is north of garden_plot_2-1, and so on down to garden_plot_4-1.
    - garden_plot_0-2 is north of garden_plot_1-2, which is north of garden_plot_2-2, and so on down to garden_plot_4-2.
    - garden_plot_0-3 is north of garden_plot_1-3, which is north of garden_plot_2-3, and so on down to garden_plot_4-3.
  - East-West connections:
    - garden_plot_0-1 is west of garden_plot_0-2, which is west of garden_plot_0-3.
    - garden_plot_1-1 is west of garden_plot_1-2, which is west of garden_plot_1-3.
    - garden_plot_2-1 is west of garden_plot_2-2, which is west of garden_plot_2-3.
    - garden_plot_3-1 is west of garden_plot_3-2, which is west of garden_plot_3-3.
    - garden_plot_4-1 is west of garden_plot_4-2, which is west of garden_plot_4-3.

Your goal is to have the following plots planted:
- garden_plot_1-1, garden_plot_1-3, garden_plot_2-2, garden_plot_3-1, garden_plot_3-3, and garden_plot_4-2 with white species.
- garden_plot_1-2, garden_plot_2-1, garden_plot_2-3, garden_plot_3-2, garden_plot_4-1, and garden_plot_4-3 with black species.

You must achieve this goal while minimizing the total cost of the actions taken by the gardeners.