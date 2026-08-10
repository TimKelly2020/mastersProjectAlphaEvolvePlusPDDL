def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (OBJ ?obj)
    - (TRUCK ?truck)
    - (LOCATION ?loc)
    - (driver ?d)
    - (at ?obj ?loc)
    - (in ?obj1 ?obj)
    - (driving ?d ?v)
    - (link ?x ?y)
    - (path ?x ?y)
    - (empty ?v)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (OBJ ?obj)
    if predicate_name == "OBJ":
        (obj,) = predicate_args
        return f"Object {obj} exists.", f"Object {obj} does not exist."
    # (TRUCK ?truck)
    elif predicate_name == "TRUCK":
        (truck,) = predicate_args
        return f"Truck {truck} exists.", f"Truck {truck} does not exist."
    # (LOCATION ?loc)
    elif predicate_name == "LOCATION":
        (loc,) = predicate_args
        return f"Location {loc} exists.", f"Location {loc} does not exist."
    # (driver ?d)
    elif predicate_name == "driver":
        (d,) = predicate_args
        return f"Driver {d} exists.", f"Driver {d} does not exist."
    # (at ?obj ?loc)
    elif predicate_name == "at":
        (obj, loc) = predicate_args
        return f"{obj} is at location {loc}.", f"{obj} is not at location {loc}."
    # (in ?obj1 ?obj)
    elif predicate_name == "in":
        (obj1, obj) = predicate_args
        return f"{obj1} is in {obj}.", f"{obj1} is not in {obj}."
    # (driving ?d ?v)
    elif predicate_name == "driving":
        (d, v) = predicate_args
        return f"Driver {d} is driving vehicle {v}.", f"Driver {d} is not driving vehicle {v}."
    # (link ?x ?y)
    elif predicate_name == "link":
        (x, y) = predicate_args
        return f"There is a link between {x} and {y}.", f"There is no link between {x} and {y}."
    # (path ?x ?y)
    elif predicate_name == "path":
        (x, y) = predicate_args
        return f"There is a path between {x} and {y}.", f"There is no path between {x} and {y}."
    # (empty ?v)
    elif predicate_name == "empty":
        (v,) = predicate_args
        return f"Vehicle {v} is empty.", f"Vehicle {v} is not empty."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")