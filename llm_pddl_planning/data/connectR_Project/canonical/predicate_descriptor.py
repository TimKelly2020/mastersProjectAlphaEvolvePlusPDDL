def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (supported ?x ?y ?z)
    - (at_robot ?a ?x ?y ?z ?ang)
    - (at_aperture ?x ?y ?z ?ang)
    - (plus_four ?c1 ?c2)
    - (plus_one ?c1 ?c2)
    - (plus_three ?c1 ?c2)
    - (dyn_at ?x ?y ?z)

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
        a, x, y, z, ang = predicate_args
        return (
            f"Agent {a} is at coordinate ({x}, {y}, {z}) with orientation {ang}.",
            f"Agent {a} is not at coordinate ({x}, {y}, {z}) with orientation {ang}.",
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

    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")