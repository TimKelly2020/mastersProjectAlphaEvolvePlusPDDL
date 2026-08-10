def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (cour_OBJ ?cour_obj)
    - (cour_TRUCK ?cour_beast)
    - (cour_LOCATION ?cour_loc)
    - (cour_rider ?cour_d)
    - (at ?cour_obj ?cour_loc)
    - (cour_in ?cour_obj1 ?cour_obj)
    - (cour_driving ?cour_d ?cour_v)
    - (cour_road ?cour_x ?cour_y)
    - (cour_trail ?cour_x ?cour_y)
    - (cour_empty ?cour_v)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (cour_OBJ ?cour_obj)
    if predicate_name == "cour_OBJ":
        (cour_obj,) = predicate_args
        return f"Object {cour_obj} is a valid object.", f"Object {cour_obj} is not a valid object."
    # (cour_TRUCK ?cour_beast)
    elif predicate_name == "cour_TRUCK":
        (cour_beast,) = predicate_args
        return f"Truck {cour_beast} is a valid truck.", f"Truck {cour_beast} is not a valid truck."
    # (cour_LOCATION ?cour_loc)
    elif predicate_name == "cour_LOCATION":
        (cour_loc,) = predicate_args
        return f"Location {cour_loc} is a valid location.", f"Location {cour_loc} is not a valid location."
    # (cour_rider ?cour_d)
    elif predicate_name == "cour_rider":
        (cour_d,) = predicate_args
        return f"Courier {cour_d} is a valid rider.", f"Courier {cour_d} is not a valid rider."
    # (at ?cour_obj ?cour_loc)
    elif predicate_name == "at":
        (cour_obj, cour_loc) = predicate_args
        return f"Object {cour_obj} is at location {cour_loc}.", f"Object {cour_obj} is not at location {cour_loc}."
    # (cour_in ?cour_obj1 ?cour_obj)
    elif predicate_name == "cour_in":
        (cour_obj1, cour_obj) = predicate_args
        return f"Object {cour_obj1} is in {cour_obj}.", f"Object {cour_obj1} is not in {cour_obj}."
    # (cour_driving ?cour_d ?cour_v)
    elif predicate_name == "cour_driving":
        (cour_d, cour_v) = predicate_args
        return f"Courier {cour_d} is driving vehicle {cour_v}.", f"Courier {cour_d} is not driving vehicle {cour_v}."
    # (cour_road ?cour_x ?cour_y)
    elif predicate_name == "cour_road":
        (cour_x, cour_y) = predicate_args
        return f"There is a road between {cour_x} and {cour_y}.", f"There is no road between {cour_x} and {cour_y}."
    # (cour_trail ?cour_x ?cour_y)
    elif predicate_name == "cour_trail":
        (cour_x, cour_y) = predicate_args
        return f"There is a trail between {cour_x} and {cour_y}.", f"There is no trail between {cour_x} and {cour_y}."
    # (cour_empty ?cour_v)
    elif predicate_name == "cour_empty":
        (cour_v,) = predicate_args
        return f"Vehicle {cour_v} is empty.", f"Vehicle {cour_v} is not empty."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")