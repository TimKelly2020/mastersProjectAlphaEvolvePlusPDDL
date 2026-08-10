def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (lib_uncovered ?lib_x)
    - (lib_rests-lib_rests-on-shelf ?lib_x)
    - (lib_arm-empty)
    - (lib_checkedout ?lib_x)
    - (lib_rests-on ?lib_x ?lib_y)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (lib_uncovered ?lib_x)
    if predicate_name == "lib_uncovered":
        (x,) = predicate_args
        return f"Book {x} is uncovered.", f"Book {x} is covered."
    # (lib_rests-lib_rests-on-shelf ?lib_x)
    elif predicate_name == "lib_rests-lib_rests-on-shelf":
        (x,) = predicate_args
        return f"Book {x} rests on the shelf.", f"Book {x} does not rest on the shelf."
    # (lib_arm-empty)
    elif predicate_name == "lib_arm-empty":
        return "Library arm is empty.", "Library arm is not empty."
    # (lib_checkedout ?lib_x)
    elif predicate_name == "lib_checkedout":
        (x,) = predicate_args
        return f"Book {x} is checked out.", f"Book {x} is not checked out."
    # (lib_rests-on ?lib_x ?lib_y)
    elif predicate_name == "lib_rests-on":
        (x, y) = predicate_args
        return f"Book {x} rests on book {y}.", f"Book {x} does not rest on book {y}."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")