def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (at ?dock_x ?dock_y)
    - (dock_on ?dock_x ?dock_y)
    - (dock_in ?dock_x ?dock_y)
    - (dock_hoist-uping ?dock_x ?dock_y)
    - (dock_available ?dock_x)
    - (dock_vacant ?dock_x)
    - (dock_berth ?dock_x)
    - (dock_locatable ?dock_x)
    - (dock_drydock ?dock_x)
    - (dock_pier ?dock_x)
    - (dock_submarine ?dock_x)
    - (dock_winch ?dock_x)
    - (dock_platform ?dock_x)
    - (dock_rack ?dock_x)
    - (dock_artifact ?dock_x)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (at ?dock_x ?dock_y)
    if predicate_name == "at":
        dock_x, dock_y = predicate_args
        return f"{dock_x} is at {dock_y}.", f"{dock_x} is not at {dock_y}."
    # (dock_on ?dock_x ?dock_y)
    elif predicate_name == "dock_on":
        dock_x, dock_y = predicate_args
        return f"{dock_x} is on {dock_y}.", f"{dock_x} is not on {dock_y}."
    # (dock_in ?dock_x ?dock_y)
    elif predicate_name == "dock_in":
        dock_x, dock_y = predicate_args
        return f"{dock_x} is in {dock_y}.", f"{dock_x} is not in {dock_y}."
    # (dock_hoist-uping ?dock_x ?dock_y)
    elif predicate_name == "dock_hoist-uping":
        dock_x, dock_y = predicate_args
        return f"{dock_x} is hoisting up {dock_y}.", f"{dock_x} is not hoisting up {dock_y}."
    # (dock_available ?dock_x)
    elif predicate_name == "dock_available":
        (dock_x,) = predicate_args
        return f"{dock_x} is available.", f"{dock_x} is not available."
    # (dock_vacant ?dock_x)
    elif predicate_name == "dock_vacant":
        (dock_x,) = predicate_args
        return f"{dock_x} is vacant.", f"{dock_x} is not vacant."
    # (dock_berth ?dock_x)
    elif predicate_name == "dock_berth":
        (dock_x,) = predicate_args
        return f"{dock_x} is a berth.", f"{dock_x} is not a berth."
    # (dock_locatable ?dock_x)
    elif predicate_name == "dock_locatable":
        (dock_x,) = predicate_args
        return f"{dock_x} is locatable.", f"{dock_x} is not locatable."
    # (dock_drydock ?dock_x)
    elif predicate_name == "dock_drydock":
        (dock_x,) = predicate_args
        return f"{dock_x} is a drydock.", f"{dock_x} is not a drydock."
    # (dock_pier ?dock_x)
    elif predicate_name == "dock_pier":
        (dock_x,) = predicate_args
        return f"{dock_x} is a pier.", f"{dock_x} is not a pier."
    # (dock_submarine ?dock_x)
    elif predicate_name == "dock_submarine":
        (dock_x,) = predicate_args
        return f"{dock_x} is a submarine.", f"{dock_x} is not a submarine."
    # (dock_winch ?dock_x)
    elif predicate_name == "dock_winch":
        (dock_x,) = predicate_args
        return f"{dock_x} is a winch.", f"{dock_x} is not a winch."
    # (dock_platform ?dock_x)
    elif predicate_name == "dock_platform":
        (dock_x,) = predicate_args
        return f"{dock_x} is a platform.", f"{dock_x} is not a platform."
    # (dock_rack ?dock_x)
    elif predicate_name == "dock_rack":
        (dock_x,) = predicate_args
        return f"{dock_x} is a rack.", f"{dock_x} is not a rack."
    # (dock_artifact ?dock_x)
    elif predicate_name == "dock_artifact":
        (dock_x,) = predicate_args
        return f"{dock_x} is an artifact.", f"{dock_x} is not an artifact."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")