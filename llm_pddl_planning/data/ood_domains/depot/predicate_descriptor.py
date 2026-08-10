def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (at ?x ?y)
    - (on ?x ?y)
    - (in ?x ?y)
    - (lifting ?x ?y)
    - (available ?x)
    - (clear ?x)
    - (place ?x)
    - (locatable ?x)
    - (depot ?x)
    - (distributor ?x)
    - (truck ?x)
    - (hoist ?x)
    - (surface ?x)
    - (pallet ?x)
    - (crate ?x)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    if predicate_name == "at":
        x, y = predicate_args
        return f"{x} is at {y}.", f"{x} is not at {y}."
    elif predicate_name == "on":
        x, y = predicate_args
        return f"{x} is on {y}.", f"{x} is not on {y}."
    elif predicate_name == "in":
        x, y = predicate_args
        return f"{x} is in {y}.", f"{x} is not in {y}."
    elif predicate_name == "lifting":
        x, y = predicate_args
        return f"{x} is lifting {y}.", f"{x} is not lifting {y}."
    elif predicate_name == "available":
        (x,) = predicate_args
        return f"{x} is available.", f"{x} is not available."
    elif predicate_name == "clear":
        (x,) = predicate_args
        return f"{x} is clear.", f"{x} is not clear."
    elif predicate_name == "place":
        (x,) = predicate_args
        return f"{x} is a place.", f"{x} is not a place."
    elif predicate_name == "locatable":
        (x,) = predicate_args
        return f"{x} is locatable.", f"{x} is not locatable."
    elif predicate_name == "depot":
        (x,) = predicate_args
        return f"{x} is a depot.", f"{x} is not a depot."
    elif predicate_name == "distributor":
        (x,) = predicate_args
        return f"{x} is a distributor.", f"{x} is not a distributor."
    elif predicate_name == "truck":
        (x,) = predicate_args
        return f"{x} is a truck.", f"{x} is not a truck."
    elif predicate_name == "hoist":
        (x,) = predicate_args
        return f"{x} is a hoist.", f"{x} is not a hoist."
    elif predicate_name == "surface":
        (x,) = predicate_args
        return f"{x} is a surface.", f"{x} is not a surface."
    elif predicate_name == "pallet":
        (x,) = predicate_args
        return f"{x} is a pallet.", f"{x} is not a pallet."
    elif predicate_name == "crate":
        (x,) = predicate_args
        return f"{x} is a crate.", f"{x} is not a crate."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")