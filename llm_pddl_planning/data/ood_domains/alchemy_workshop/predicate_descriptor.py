def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (alc_on-altar ?alc_c)
    - (alc_holding ?alc_h ?alc_c)
    - (alc_glyphdrain ?alc_h)
    - (alc_drain ?alc_c)
    - (alc_imbued-with ?alc_c ?alc_b)
    - (alc_purify ?alc_c)
    - (alc_tainted ?alc_c ?alc_b)
    - (alc_dispenses ?alc_d ?alc_i)
    - (alc_cauldron-alc_drain-alc_level ?alc_s ?alc_l)
    - (alc_cauldron-alc_level ?alc_s ?alc_l)
    - (alc_next ?alc_l1 ?alc_l2)
    - (alc_unbrewed ?alc_s)
    - (alc_brewed ?alc_s)
    - (alc_potion-part1 ?alc_c ?alc_i)
    - (alc_potion-part2 ?alc_c ?alc_i)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    if predicate_name == "alc_on-altar":
        (c,) = predicate_args
        return f"Container {c} is on the altar.", f"Container {c} is not on the altar."

    elif predicate_name == "alc_holding":
        h, c = predicate_args
        return f"Glyph {h} is holding container {c}.", f"Glyph {h} is not holding container {c}."

    elif predicate_name == "alc_glyphdrain":
        (h,) = predicate_args
        return f"Glyph {h} can drain.", f"Glyph {h} cannot drain."

    elif predicate_name == "alc_drain":
        (c,) = predicate_args
        return f"Container {c} is empty.", f"Container {c} is not empty."

    elif predicate_name == "alc_imbued-with":
        c, b = predicate_args
        return f"Container {c} is imbued with {b}.", f"Container {c} is not imbued with {b}."

    elif predicate_name == "alc_purify":
        (c,) = predicate_args
        return f"Container {c} is pure.", f"Container {c} is not pure."

    elif predicate_name == "alc_tainted":
        c, b = predicate_args
        return f"Container {c} is tainted with {b}.", f"Container {c} is not tainted with {b}."

    elif predicate_name == "alc_dispenses":
        d, i = predicate_args
        return f"Fountain {d} dispenses reagent {i}.", f"Fountain {d} does not dispense reagent {i}."

    elif predicate_name == "alc_cauldron-alc_drain-alc_level":
        s, l = predicate_args
        return f"Cauldron {s} has drain level {l}.", f"Cauldron {s} does not have drain level {l}."

    elif predicate_name == "alc_cauldron-alc_level":
        s, l = predicate_args
        return f"Cauldron {s} is at level {l}.", f"Cauldron {s} is not at level {l}."

    elif predicate_name == "alc_next":
        l1, l2 = predicate_args
        return f"Level {l1} is next after level {l2}.", f"Level {l1} is not next after level {l2}."

    elif predicate_name == "alc_unbrewed":
        (s,) = predicate_args
        return f"Cauldron {s} is unbrewed.", f"Cauldron {s} is not unbrewed."

    elif predicate_name == "alc_brewed":
        (s,) = predicate_args
        return f"Cauldron {s} is brewed.", f"Cauldron {s} is not brewed."

    elif predicate_name == "alc_potion-part1":
        c, i = predicate_args
        return f"Potion {c} has reagent {i} as part 1.", f"Potion {c} does not have reagent {i} as part 1."

    elif predicate_name == "alc_potion-part2":
        c, i = predicate_args
        return f"Potion {c} has reagent {i} as part 2.", f"Potion {c} does not have reagent {i} as part 2."

    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")