You are managing two gardeners tasked with planting seeds in a garden consisting of a 5x3 grid of plots. Each plot can be planted with either white or black species of seeds. The gardeners can switch seeds, plant seeds in adjacent plots, and move in four cardinal directions. Each action incurs a cost, and your goal is to minimize the total cost of planting the garden.

Initially:
- The total cost is 0.
- Gardener1 is at plot garden_plot_3-2 and has white seeds.
- Gardener2 is at plot garden_plot_4-1 and has black seeds.
- Both white and black seeds are available for use.
- All garden plots are fallow (unplanted).
- The plots have the following adjacency relationships:
  - Each plot has a north, south, east, and west adjacent plot, except for those on the borders of the grid.
  - For example, garden_plot_1-1 is north of garden_plot_2-1, south of garden_plot_0-1, east of garden_plot_1-2, and west of garden_plot_1-3 (similar relationships exist for all other plots).

Your goal is to have the following plots planted with the specified species:
- garden_plot_1-1 planted with white
- garden_plot_1-2 planted with black
- garden_plot_1-3 planted with white
- garden_plot_2-1 planted with black
- garden_plot_2-2 planted with white
- garden_plot_2-3 planted with black
- garden_plot_3-1 planted with white
- garden_plot_3-2 planted with black
- garden_plot_3-3 planted with white
- garden_plot_4-1 planted with black
- garden_plot_4-2 planted with white
- garden_plot_4-3 planted with black

Remember, the objective is to achieve this configuration with the least possible total cost.