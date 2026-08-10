def describe_predicate_gripper(predicate_name, predicate_args):
    """
    Predicates:
    - (at-robby ?r - robot ?x - room)
    - (at ?o - obj ?x - room)
    - (free ?r - robot ?g - gripper)
    - (carry ?r - robot ?o - obj ?g - gripper)
    
    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (at-robby ?r ?x)
    if predicate_name == "at-robby":
        r, x = predicate_args
        return f"Robot {r} is in room {x}.", f"Robot {r} is not in room {x}."
    # (at ?o ?x)
    elif predicate_name == "at":
        o, x = predicate_args
        return f"Object {o} is in room {x}.", f"Object {o} is not in room {x}."
    # (free ?r ?g)
    elif predicate_name == "free":
        r, g = predicate_args
        return f"Robot {r}'s gripper {g} is free.", f"Robot {r}'s gripper {g} is not free."
    # (carry ?r ?o ?g)
    elif predicate_name == "carry":
        r, o, g = predicate_args
        return f"Robot {r} is carrying object {o} with gripper {g}.", f"Robot {r} is not carrying object {o} with gripper {g}."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")