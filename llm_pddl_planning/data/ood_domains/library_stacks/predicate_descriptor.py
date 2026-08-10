def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (lib_rests-on ?lib_x ?lib_y)
    - (lib_rests-onshelf ?lib_x)
    - (lib_uncovered ?lib_x)
    - (lib_librarian-free)
    - (lib_checkedout ?lib_x)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (lib_rests-on ?lib_x ?lib_y)
    if predicate_name == "lib_rests-on":
        (lib_x, lib_y) = predicate_args
        return (f"Book {lib_x} rests on book {lib_y}.",
                f"Book {lib_x} does not rest on book {lib_y}.")
    # (lib_rests-onshelf ?lib_x)
    elif predicate_name == "lib_rests-onshelf":
        (lib_x,) = predicate_args
        return (f"Book {lib_x} rests on the shelf.",
                f"Book {lib_x} does not rest on the shelf.")
    # (lib_uncovered ?lib_x)
    elif predicate_name == "lib_uncovered":
        (lib_x,) = predicate_args
        return (f"Book {lib_x} is uncovered.",
                f"Book {lib_x} is not uncovered.")
    # (lib_librarian-free)
    elif predicate_name == "lib_librarian-free":
        return ("The librarian is free.",
                "The librarian is not free.")
    # (lib_checkedout ?lib_x)
    elif predicate_name == "lib_checkedout":
        (lib_x,) = predicate_args
        return (f"Book {lib_x} is checked out.",
                f"Book {lib_x} is not checked out.")
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")