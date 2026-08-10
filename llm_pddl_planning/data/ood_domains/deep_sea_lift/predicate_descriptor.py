def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (sub_launch-depth ?sub_person ?sub_depth)
    - (sub_depth ?sub_depth)
    - (sub_diver ?sub_diver)
    - (sub_target-depth ?sub_person ?sub_depth)
    - (sub_above ?sub_depth1 ?sub_depth2)
    - (sub_dock-ined ?sub_person)
    - (sub_rescued ?sub_person)
    - (sub_submersible-at ?sub_depth)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (sub_launch-depth ?sub_person ?sub_depth)
    if predicate_name == "sub_launch-depth":
        sub_person, sub_depth = predicate_args
        return (f"Diver {sub_person} has a launch depth of {sub_depth}.",
                f"Diver {sub_person} does not have a launch depth of {sub_depth}.")

    # (sub_depth ?sub_depth)
    elif predicate_name == "sub_depth":
        (sub_depth,) = predicate_args
        return f"Depth {sub_depth} is a valid depth.", f"Depth {sub_depth} is not a valid depth."

    # (sub_diver ?sub_diver)
    elif predicate_name == "sub_diver":
        (sub_diver,) = predicate_args
        return f"{sub_diver} is a diver.", f"{sub_diver} is not a diver."

    # (sub_target-depth ?sub_person ?sub_depth)
    elif predicate_name == "sub_target-depth":
        sub_person, sub_depth = predicate_args
        return (f"Diver {sub_person} has a target depth of {sub_depth}.",
                f"Diver {sub_person} does not have a target depth of {sub_depth}.")

    # (sub_above ?sub_depth1 ?sub_depth2)
    elif predicate_name == "sub_above":
        sub_depth1, sub_depth2 = predicate_args
        return (f"Depth {sub_depth1} is above depth {sub_depth2}.",
                f"Depth {sub_depth1} is not above depth {sub_depth2}.")

    # (sub_dock-ined ?sub_person)
    elif predicate_name == "sub_dock-ined":
        (sub_person,) = predicate_args
        return (f"Diver {sub_person} is docked inside the submersible.",
                f"Diver {sub_person} is not docked inside the submersible.")

    # (sub_rescued ?sub_person)
    elif predicate_name == "sub_rescued":
        (sub_person,) = predicate_args
        return (f"Diver {sub_person} has been rescued.",
                f"Diver {sub_person} has not been rescued.")

    # (sub_submersible-at ?sub_depth)
    elif predicate_name == "sub_submersible-at":
        (sub_depth,) = predicate_args
        return (f"The submersible is at depth {sub_depth}.",
                f"The submersible is not at depth {sub_depth}.")

    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")