def describe_garden_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (garden_gardener-at ?garden_r - garden_gardener ?garden_x - garden_plot)
    - (garden_north ?garden_x - garden_plot ?garden_y - garden_plot)
    - (garden_south ?garden_x - garden_plot ?garden_y - garden_plot)
    - (garden_east ?garden_x - garden_plot ?garden_y - garden_plot)
    - (garden_west ?garden_x - garden_plot ?garden_y - garden_plot)
    - (garden_fallow ?garden_x - garden_plot)
    - (garden_planted ?garden_x - garden_plot ?garden_c - garden_species)
    - (garden_gardener-has ?garden_r - garden_gardener ?garden_c - garden_species)
    - (garden_available-species ?garden_c - garden_species)
    - (free-garden_species ?garden_r - garden_gardener)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (garden_gardener-at ?garden_r ?garden_x)
    if predicate_name == "garden_gardener-at":
        gardener, plot = predicate_args
        return f"Gardener {gardener} is at plot {plot}.", f"Gardener {gardener} is not at plot {plot}."
    # (garden_north ?garden_x ?garden_y)
    elif predicate_name == "garden_north":
        plot_x, plot_y = predicate_args
        return f"Plot {plot_y} is to the north of plot {plot_x}.", f"Plot {plot_y} is not to the north of plot {plot_x}."
    # (garden_south ?garden_x ?garden_y)
    elif predicate_name == "garden_south":
        plot_x, plot_y = predicate_args
        return f"Plot {plot_y} is to the south of plot {plot_x}.", f"Plot {plot_y} is not to the south of plot {plot_x}."
    # (garden_east ?garden_x ?garden_y)
    elif predicate_name == "garden_east":
        plot_x, plot_y = predicate_args
        return f"Plot {plot_y} is to the east of plot {plot_x}.", f"Plot {plot_y} is not to the east of plot {plot_x}."
    # (garden_west ?garden_x ?garden_y)
    elif predicate_name == "garden_west":
        plot_x, plot_y = predicate_args
        return f"Plot {plot_y} is to the west of plot {plot_x}.", f"Plot {plot_y} is not to the west of plot {plot_x}."
    # (garden_fallow ?garden_x)
    elif predicate_name == "garden_fallow":
        (plot,) = predicate_args
        return f"Plot {plot} is fallow.", f"Plot {plot} is not fallow."
    # (garden_planted ?garden_x ?garden_c)
    elif predicate_name == "garden_planted":
        plot, species = predicate_args
        return f"Plot {plot} is planted with species {species}.", f"Plot {plot} is not planted with species {species}."
    # (garden_gardener-has ?garden_r ?garden_c)
    elif predicate_name == "garden_gardener-has":
        gardener, species = predicate_args
        return f"Gardener {gardener} has species {species}.", f"Gardener {gardener} does not have species {species}."
    # (garden_available-species ?garden_c)
    elif predicate_name == "garden_available-species":
        (species,) = predicate_args
        return f"Species {species} is available.", f"Species {species} is not available."
    # (free-garden_species ?garden_r)
    elif predicate_name == "free-garden_species":
        (gardener,) = predicate_args
        return f"Gardener {gardener} is free to choose species.", f"Gardener {gardener} is not free to choose species."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")