def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (museum_vacant ?museum_s - museum_vaulthall)
    - (museum_in ?museum_x - (either museum_vaulthall museum_relic) ?museum_p - museum_place)
    - (museum_available ?museum_h - museum_curator-raise)
    - (museum_raiseing ?museum_h - museum_curator-raise ?museum_c - museum_relic)
    - (at ?museum_h - museum_curator-raise ?museum_a - museum_hall)
    - (museum_on ?museum_c - museum_relic ?museum_s - museum_vaulthall)
    - (museum_connected ?museum_a1 ?museum_a2 - museum_hall)
    - (museum_compatible ?museum_c1 ?museum_c2 - museum_relic)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (museum_vacant ?museum_s - museum_vaulthall)
    if predicate_name == "museum_vacant":
        (museum_s,) = predicate_args
        return f"Vault hall {museum_s} is vacant.", f"Vault hall {museum_s} is not vacant."
    # (museum_in ?museum_x - (either museum_vaulthall museum_relic) ?museum_p - museum_place)
    elif predicate_name == "museum_in":
        museum_x, museum_p = predicate_args
        return f"{museum_x} is in place {museum_p}.", f"{museum_x} is not in place {museum_p}."
    # (museum_available ?museum_h - museum_curator-raise)
    elif predicate_name == "museum_available":
        (museum_h,) = predicate_args
        return f"Curator {museum_h} is available.", f"Curator {museum_h} is not available."
    # (museum_raiseing ?museum_h - museum_curator-raise ?museum_c - museum_relic)
    elif predicate_name == "museum_raiseing":
        museum_h, museum_c = predicate_args
        return f"Curator {museum_h} is raising relic {museum_c}.", f"Curator {museum_h} is not raising relic {museum_c}."
    # (at ?museum_h - museum_curator-raise ?museum_a - museum_hall)
    elif predicate_name == "at":
        museum_h, museum_a = predicate_args
        return f"Curator {museum_h} is at hall {museum_a}.", f"Curator {museum_h} is not at hall {museum_a}."
    # (museum_on ?museum_c - museum_relic ?museum_s - museum_vaulthall)
    elif predicate_name == "museum_on":
        museum_c, museum_s = predicate_args
        return f"Relic {museum_c} is on vault hall {museum_s}.", f"Relic {museum_c} is not on vault hall {museum_s}."
    # (museum_connected ?museum_a1 ?museum_a2 - museum_hall)
    elif predicate_name == "museum_connected":
        museum_a1, museum_a2 = predicate_args
        return f"Hall {museum_a1} is connected to hall {museum_a2}.", f"Hall {museum_a1} is not connected to hall {museum_a2}."
    # (museum_compatible ?museum_c1 ?museum_c2 - museum_relic)
    elif predicate_name == "museum_compatible":
        museum_c1, museum_c2 = predicate_args
        return f"Relic {museum_c1} is compatible with relic {museum_c2}.", f"Relic {museum_c1} is not compatible with relic {museum_c2}."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")