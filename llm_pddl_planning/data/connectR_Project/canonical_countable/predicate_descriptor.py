def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (supported ?x ?y ?z)
    - (at_robot ?x ?y ?z ?ang)
    - (at_aperture ?x ?y ?z ?ang)
    - (plus_four ?c1 ?c2)
    - (plus_one ?c1 ?c2)
    - (plus_three ?c1 ?c2)
    - (dyn_at ?x ?y ?z)
    - (robot_less ?c1 ?c2)
    - (is_outside ?c1)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    if predicate_name == "supported":
        x, y, z = predicate_args
        return (
            f"Cell ({x}, {y}, {z}) is supported.",
            f"Cell ({x}, {y}, {z}) is not supported.",
        )

    elif predicate_name == "at_robot":
        x, y, z, ang = predicate_args
        return (
            f"A robot is at coordinate ({x}, {y}, {z}) with orientation {ang}.",
            f"No robot is at coordinate ({x}, {y}, {z}) with orientation {ang}.",
        )

    elif predicate_name == "at_aperture":
        x, y, z, ang = predicate_args
        return (
            f"Aperture is at coordinate ({x}, {y}, {z}) with orientation {ang}.",
            f"Aperture is not at coordinate ({x}, {y}, {z}) with orientation {ang}.",
        )

    elif predicate_name == "plus_four":
        c1, c2 = predicate_args
        return (
            f"Coordinate {c2} is four steps after coordinate {c1}.",
            f"Coordinate {c2} is not four steps after coordinate {c1}.",
        )

    elif predicate_name == "plus_one":
        c1, c2 = predicate_args
        return (
            f"Coordinate {c2} is one step after coordinate {c1}.",
            f"Coordinate {c2} is not one step after coordinate {c1}.",
        )

    elif predicate_name == "plus_three":
        c1, c2 = predicate_args
        return (
            f"Coordinate {c2} is three steps after coordinate {c1}.",
            f"Coordinate {c2} is not three steps after coordinate {c1}.",
        )

    elif predicate_name == "dyn_at":
        x, y, z = predicate_args
        return (
            f"Cell ({x}, {y}, {z}) is dynamically occupied.",
            f"Cell ({x}, {y}, {z}) is not dynamically occupied.",
        )

    elif predicate_name == "robot_less":
        c1, c2 = predicate_args
        return (
            f"Robot count {c1} is exactly one less than robot count {c2}.",
            f"Robot count {c1} is not exactly one less than robot count {c2}.",
        )

    elif predicate_name == "is_outside":
        (c1,) = predicate_args
        return (
            f"The number of robots still outside the workspace is {c1}.",
            f"The number of robots still outside the workspace is not {c1}.",
        )

    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")
