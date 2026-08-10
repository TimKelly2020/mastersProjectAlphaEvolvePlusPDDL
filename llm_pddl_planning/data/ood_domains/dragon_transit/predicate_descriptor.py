def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (at ?wyrm_x ?wyrm_c)
    - (wyrm_in ?wyrm_p ?wyrm_a)
    - (wyrm_mana-level ?wyrm_a ?wyrm_l)
    - (wyrm_next-rune ?wyrm_l1 ?wyrm_l2)
    - (wyrm_dragon ?wyrm_p)
    - (wyrm_rider ?wyrm_x)
    - (wyrm_citadel ?wyrm_x)
    - (wyrm_flevel ?wyrm_x)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (at ?wyrm_x ?wyrm_c)
    if predicate_name == "at":
        wyrm_x, wyrm_c = predicate_args
        return f"{wyrm_x} is at {wyrm_c}.", f"{wyrm_x} is not at {wyrm_c}."
    # (wyrm_in ?wyrm_p ?wyrm_a)
    elif predicate_name == "wyrm_in":
        wyrm_p, wyrm_a = predicate_args
        return f"{wyrm_p} is on {wyrm_a}.", f"{wyrm_p} is not on {wyrm_a}."
    # (wyrm_mana-level ?wyrm_a ?wyrm_l)
    elif predicate_name == "wyrm_mana-level":
        wyrm_a, wyrm_l = predicate_args
        return f"{wyrm_a} has mana level {wyrm_l}.", f"{wyrm_a} does not have mana level {wyrm_l}."
    # (wyrm_next-rune ?wyrm_l1 ?wyrm_l2)
    elif predicate_name == "wyrm_next-rune":
        wyrm_l1, wyrm_l2 = predicate_args
        return f"{wyrm_l1} is the next rune after {wyrm_l2}.", f"{wyrm_l1} is not the next rune after {wyrm_l2}."
    # (wyrm_dragon ?wyrm_p)
    elif predicate_name == "wyrm_dragon":
        (wyrm_p,) = predicate_args
        return f"{wyrm_p} is a dragon.", f"{wyrm_p} is not a dragon."
    # (wyrm_rider ?wyrm_x)
    elif predicate_name == "wyrm_rider":
        (wyrm_x,) = predicate_args
        return f"{wyrm_x} is a rider.", f"{wyrm_x} is not a rider."
    # (wyrm_citadel ?wyrm_x)
    elif predicate_name == "wyrm_citadel":
        (wyrm_x,) = predicate_args
        return f"{wyrm_x} is a citadel.", f"{wyrm_x} is not a citadel."
    # (wyrm_flevel ?wyrm_x)
    elif predicate_name == "wyrm_flevel":
        (wyrm_x,) = predicate_args
        return f"{wyrm_x} is a flight level.", f"{wyrm_x} is not a flight level."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")