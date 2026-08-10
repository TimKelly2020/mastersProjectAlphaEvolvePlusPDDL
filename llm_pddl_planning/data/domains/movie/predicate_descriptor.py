def describe_predicate_movie(predicate_name, predicate_args):
    """
    Predicates:
    - (movie-rewound)
    - (counter-at-two-hours)
    - (counter-at-other-than-two-hours)
    - (counter-at-zero)
    - (have-chips)
    - (have-dip)
    - (have-pop)
    - (have-cheese)
    - (have-crackers)
    - (chips ?x)
    - (dip ?x)
    - (pop ?x)
    - (cheese ?x)
    - (crackers ?x)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (movie-rewound)
    if predicate_name == "movie-rewound":
        return "The movie is rewound.", "The movie is not rewound."
    # (counter-at-two-hours)
    elif predicate_name == "counter-at-two-hours":
        return "The counter is at two hours.", "The counter is not at two hours."
    # (counter-at-other-than-two-hours)
    elif predicate_name == "counter-at-other-than-two-hours":
        return "The counter is at a time other than two hours.", "The counter is at zero or two hours."
    # (counter-at-zero)
    elif predicate_name == "counter-at-zero":
        return "The counter is at zero.", "The counter is not at zero."
    # (have-chips)
    elif predicate_name == "have-chips":
        return "You have chips.", "You do not have chips."
    # (have-dip)
    elif predicate_name == "have-dip":
        return "You have dip.", "You do not have dip."
    # (have-pop)
    elif predicate_name == "have-pop":
        return "You have pop.", "You do not have pop."
    # (have-cheese)
    elif predicate_name == "have-cheese":
        return "You have cheese.", "You do not have cheese."
    # (have-crackers)
    elif predicate_name == "have-crackers":
        return "You have crackers.", "You do not have crackers."
    # (chips ?x)
    elif predicate_name == "chips":
        (x,) = predicate_args
        return f"Chips {x} are available.", f"Chips {x} are not available."
    # (dip ?x)
    elif predicate_name == "dip":
        (x,) = predicate_args
        return f"Dip {x} is available.", f"Dip {x} is not available."
    # (pop ?x)
    elif predicate_name == "pop":
        (x,) = predicate_args
        return f"Pop {x} is available.", f"Pop {x} is not available."
    # (cheese ?x)
    elif predicate_name == "cheese":
        (x,) = predicate_args
        return f"Cheese {x} is available.", f"Cheese {x} is not available."
    # (crackers ?x)
    elif predicate_name == "crackers":
        (x,) = predicate_args
        return f"Crackers {x} are available.", f"Crackers {x} are not available."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")