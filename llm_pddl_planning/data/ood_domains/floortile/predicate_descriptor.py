def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (robot-at ?r - robot ?x - tile)
    - (up ?x - tile ?y - tile)
    - (down ?x - tile ?y - tile)
    - (right ?x - tile ?y - tile)
    - (left ?x - tile ?y - tile)
    - (clear ?x - tile)
    - (painted ?x - tile ?c - color)
    - (robot-has ?r - robot ?c - color)
    - (available-color ?c - color)
    - (free-color ?r - robot)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (robot-at ?r ?x)
    if predicate_name == "robot-at":
        r, x = predicate_args
        return f"Robot {r} is at tile {x}.", f"Robot {r} is not at tile {x}."
    # (up ?x ?y)
    elif predicate_name == "up":
        x, y = predicate_args
        return f"Tile {y} is up from tile {x}.", f"Tile {y} is not up from tile {x}."
    # (down ?x ?y)
    elif predicate_name == "down":
        x, y = predicate_args
        return f"Tile {y} is down from tile {x}.", f"Tile {y} is not down from tile {x}."
    # (right ?x ?y)
    elif predicate_name == "right":
        x, y = predicate_args
        return f"Tile {y} is to the right of tile {x}.", f"Tile {y} is not to the right of tile {x}."
    # (left ?x ?y)
    elif predicate_name == "left":
        x, y = predicate_args
        return f"Tile {y} is to the left of tile {x}.", f"Tile {y} is not to the left of tile {x}."
    # (clear ?x)
    elif predicate_name == "clear":
        (x,) = predicate_args
        return f"Tile {x} is clear.", f"Tile {x} is not clear."
    # (painted ?x ?c)
    elif predicate_name == "painted":
        x, c = predicate_args
        return f"Tile {x} is painted {c}.", f"Tile {x} is not painted {c}."
    # (robot-has ?r ?c)
    elif predicate_name == "robot-has":
        r, c = predicate_args
        return f"Robot {r} has color {c}.", f"Robot {r} does not have color {c}."
    # (available-color ?c)
    elif predicate_name == "available-color":
        (c,) = predicate_args
        return f"Color {c} is available.", f"Color {c} is not available."
    # (free-color ?r)
    elif predicate_name == "free-color":
        (r,) = predicate_args
        return f"Robot {r} is free of color.", f"Robot {r} is not free of color."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")