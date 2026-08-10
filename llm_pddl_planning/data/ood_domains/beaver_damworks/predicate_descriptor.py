def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (dam_waterline ?dam_p - dam_position ?dam_h - dam_numb)
    - (at ?dam_p - dam_position)
    - (dam_has-log)
    - (dam_SUCC ?dam_n1 - dam_numb ?dam_n2 - dam_numb)
    - (dam_NEIGHBOR ?dam_p1 - dam_position ?dam_p2 - dam_position)
    - (dam_IS-DEPOT ?dam_p - dam_position)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (dam_waterline ?dam_p ?dam_h)
    if predicate_name == "dam_waterline":
        dam_p, dam_h = predicate_args
        return (f"Position {dam_p} has waterline height {dam_h}.",
                f"Position {dam_p} does not have waterline height {dam_h}.")
    # (at ?dam_p)
    elif predicate_name == "at":
        (dam_p,) = predicate_args
        return f"Robot is at position {dam_p}.", f"Robot is not at position {dam_p}."
    # (dam_has-log)
    elif predicate_name == "dam_has-log":
        return "Robot has a log.", "Robot does not have a log."
    # (dam_SUCC ?dam_n1 ?dam_n2)
    elif predicate_name == "dam_SUCC":
        dam_n1, dam_n2 = predicate_args
        return (f"Number {dam_n1} is the successor of number {dam_n2}.",
                f"Number {dam_n1} is not the successor of number {dam_n2}.")
    # (dam_NEIGHBOR ?dam_p1 ?dam_p2)
    elif predicate_name == "dam_NEIGHBOR":
        dam_p1, dam_p2 = predicate_args
        return (f"Position {dam_p1} is a neighbor of position {dam_p2}.",
                f"Position {dam_p1} is not a neighbor of position {dam_p2}.")
    # (dam_IS-DEPOT ?dam_p)
    elif predicate_name == "dam_IS-DEPOT":
        (dam_p,) = predicate_args
        return f"Position {dam_p} is a depot.", f"Position {dam_p} is not a depot."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")