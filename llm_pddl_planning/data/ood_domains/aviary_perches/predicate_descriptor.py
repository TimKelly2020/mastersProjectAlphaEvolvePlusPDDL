def describe_aviary_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (aviary_at-perch ?aviary_bird)
    - (aviary_at-perch-num ?aviary_bird ?aviary_perch)
    - (aviary_behind-tail-bird ?aviary_bird ?front-aviary_bird)
    - (aviary_bird-clear ?aviary_bird)
    - (aviary_perch-clear ?aviary_perch)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (aviary_at-perch ?aviary_bird)
    if predicate_name == "aviary_at-perch":
        (aviary_bird,) = predicate_args
        return f"Bird {aviary_bird} is at a perch.", f"Bird {aviary_bird} is not at a perch."
    # (aviary_at-perch-num ?aviary_bird ?aviary_perch)
    elif predicate_name == "aviary_at-perch-num":
        aviary_bird, aviary_perch = predicate_args
        return f"Bird {aviary_bird} is at perch {aviary_perch}.", f"Bird {aviary_bird} is not at perch {aviary_perch}."
    # (aviary_behind-tail-bird ?aviary_bird ?front-aviary_bird)
    elif predicate_name == "aviary_behind-tail-bird":
        aviary_bird, front_aviary_bird = predicate_args
        return f"Bird {aviary_bird} is behind bird {front_aviary_bird}.", f"Bird {aviary_bird} is not behind bird {front_aviary_bird}."
    # (aviary_bird-clear ?aviary_bird)
    elif predicate_name == "aviary_bird-clear":
        (aviary_bird,) = predicate_args
        return f"Bird {aviary_bird} is clear.", f"Bird {aviary_bird} is not clear."
    # (aviary_perch-clear ?aviary_perch)
    elif predicate_name == "aviary_perch-clear":
        (aviary_perch,) = predicate_args
        return f"Perch {aviary_perch} is clear.", f"Perch {aviary_perch} is not clear."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")