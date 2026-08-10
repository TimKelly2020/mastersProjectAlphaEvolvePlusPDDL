You are managing two gardeners tasked with planting seeds in a garden that is divided into multiple plots. Each gardener can hold seeds of different species and can move in four cardinal directions (north, south, east, and west) to reach different plots. The gardeners can also switch the type of seed they are holding. The goal is to plant specific species in designated plots while minimizing the total cost of actions taken.

Initially:
- The total cost of actions is 0.
- Gardener1 is at plot garden_plot_4-1 and has white seeds.
- Gardener2 is at plot garden_plot_4-3 and has black seeds.
- Both white and black seeds are available for the gardeners to switch to.
- All garden plots from garden_plot_0-1 to garden_plot_4-3 are fallow (unplanted).
- The plots have the following adjacency relationships:
  - Each plot has a north, south, east, and west neighbor, corresponding to the plot in that direction (e.g., garden_plot_1-1 is north of garden_plot_2-1, south of garden_plot_0-1, east of garden_plot_1-2, and west of garden_plot_1-3).

Your goal is to have the following plots planted with the specified species:
- garden_plot_1-1, garden_plot_1-3, garden_plot_2-2, garden_plot_3-1, garden_plot_3-3, and garden_plot_4-2 planted with white species.
- garden_plot_1-2, garden_plot_2-1, garden_plot_2-3, garden_plot_3-2, garden_plot_4-1, and garden_plot_4-3 planted with black species.

The actions that can be taken, along with their costs, are as follows:
- Switching seeds increases the total cost by 5.
- Planting a seed to the north or south of the gardener's current position increases the total cost by 2.
- Moving to a plot to the north increases the total cost by 3.
- Moving to a plot to the south, east, or west increases the total cost by 1.

The metric for this problem is to minimize the total cost while achieving the goal of having the specified plots planted with the correct species.