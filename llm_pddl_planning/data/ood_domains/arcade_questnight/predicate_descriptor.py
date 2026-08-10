def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (arcade_quest-rewound)
    - (arcade_timer-at-two-arcade_hours)
    - (arcade_timer-at-other-than-two-arcade_hours)
    - (arcade_timer-at-zero)
    - (have-arcade_tokens)
    - (have-arcade_boost)
    - (arcade_have-soda-orb)
    - (have-arcade_amber-snack)
    - (have-arcade_rune-crisps)
    - (arcade_tokens ?arcade_x)
    - (arcade_boost ?arcade_x)
    - (arcade_soda-orb ?arcade_x)
    - (arcade_amber-snack ?arcade_x)
    - (arcade_rune-crisps ?arcade_x)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    if predicate_name == "arcade_quest-rewound":
        return "The arcade quest has been rewound.", "The arcade quest has not been rewound."
    elif predicate_name == "arcade_timer-at-two-arcade_hours":
        return "The arcade timer is at two arcade hours.", "The arcade timer is not at two arcade hours."
    elif predicate_name == "arcade_timer-at-other-than-two-arcade_hours":
        return "The arcade timer is at a time other than two arcade hours.", "The arcade timer is not at a time other than two arcade hours."
    elif predicate_name == "arcade_timer-at-zero":
        return "The arcade timer is at zero.", "The arcade timer is not at zero."
    elif predicate_name == "have-arcade_tokens":
        return "The player has arcade tokens.", "The player does not have arcade tokens."
    elif predicate_name == "have-arcade_boost":
        return "The player has an arcade boost.", "The player does not have an arcade boost."
    elif predicate_name == "arcade_have-soda-orb":
        return "The player has a soda orb.", "The player does not have a soda orb."
    elif predicate_name == "have-arcade_amber-snack":
        return "The player has an amber snack.", "The player does not have an amber snack."
    elif predicate_name == "have-arcade_rune-crisps":
        return "The player has rune crisps.", "The player does not have rune crisps."
    elif predicate_name == "arcade_tokens":
        (x,) = predicate_args
        return f"Arcade tokens are available at location {x}.", f"Arcade tokens are not available at location {x}."
    elif predicate_name == "arcade_boost":
        (x,) = predicate_args
        return f"An arcade boost is available at location {x}.", f"An arcade boost is not available at location {x}."
    elif predicate_name == "arcade_soda-orb":
        (x,) = predicate_args
        return f"A soda orb is available at location {x}.", f"A soda orb is not available at location {x}."
    elif predicate_name == "arcade_amber-snack":
        (x,) = predicate_args
        return f"An amber snack is available at location {x}.", f"An amber snack is not available at location {x}."
    elif predicate_name == "arcade_rune-crisps":
        (x,) = predicate_args
        return f"Rune crisps are available at location {x}.", f"Rune crisps are not available at location {x}."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")