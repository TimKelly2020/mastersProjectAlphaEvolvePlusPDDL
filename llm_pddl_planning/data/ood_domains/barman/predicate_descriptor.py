def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (ontable ?c - container)
    - (holding ?h - hand ?c - container)
    - (handempty ?h - hand)
    - (empty ?c - container)
    - (contains ?c - container ?b - beverage)
    - (clean ?c - container)
    - (used ?c - container ?b - beverage)
    - (dispenses ?d - dispenser ?i - ingredient)
    - (shaker-empty-level ?s - shaker ?l - level)
    - (shaker-level ?s - shaker ?l - level)
    - (next ?l1 ?l2 - level)
    - (unshaked ?s - shaker)
    - (shaked ?s - shaker)
    - (cocktail-part1 ?c - cocktail ?i - ingredient)
    - (cocktail-part2 ?c - cocktail ?i - ingredient)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (ontable ?c - container)
    if predicate_name == "ontable":
        (c,) = predicate_args
        return f"Container {c} is on the table.", f"Container {c} is not on the table."
    # (holding ?h - hand ?c - container)
    elif predicate_name == "holding":
        (h, c) = predicate_args
        return f"Hand {h} is holding container {c}.", f"Hand {h} is not holding container {c}."
    # (handempty ?h - hand)
    elif predicate_name == "handempty":
        (h,) = predicate_args
        return f"Hand {h} is empty.", f"Hand {h} is not empty."
    # (empty ?c - container)
    elif predicate_name == "empty":
        (c,) = predicate_args
        return f"Container {c} is empty.", f"Container {c} is not empty."
    # (contains ?c - container ?b - beverage)
    elif predicate_name == "contains":
        (c, b) = predicate_args
        return f"Container {c} contains beverage {b}.", f"Container {c} does not contain beverage {b}."
    # (clean ?c - container)
    elif predicate_name == "clean":
        (c,) = predicate_args
        return f"Container {c} is clean.", f"Container {c} is not clean."
    # (used ?c - container ?b - beverage)
    elif predicate_name == "used":
        (c, b) = predicate_args
        return f"Container {c} has been used with beverage {b}.", f"Container {c} has not been used with beverage {b}."
    # (dispenses ?d - dispenser ?i - ingredient)
    elif predicate_name == "dispenses":
        (d, i) = predicate_args
        return f"Dispenser {d} dispenses ingredient {i}.", f"Dispenser {d} does not dispense ingredient {i}."
    # (shaker-empty-level ?s - shaker ?l - level)
    elif predicate_name == "shaker-empty-level":
        (s, l) = predicate_args
        return f"Shaker {s} is at empty level {l}.", f"Shaker {s} is not at empty level {l}."
    # (shaker-level ?s - shaker ?l - level)
    elif predicate_name == "shaker-level":
        (s, l) = predicate_args
        return f"Shaker {s} is at level {l}.", f"Shaker {s} is not at level {l}."
    # (next ?l1 ?l2 - level)
    elif predicate_name == "next":
        (l1, l2) = predicate_args
        return f"Level {l1} is next to level {l2}.", f"Level {l1} is not next to level {l2}."
    # (unshaked ?s - shaker)
    elif predicate_name == "unshaked":
        (s,) = predicate_args
        return f"Shaker {s} is unshaked.", f"Shaker {s} has been shaked."
    # (shaked ?s - shaker)
    elif predicate_name == "shaked":
        (s,) = predicate_args
        return f"Shaker {s} has been shaked.", f"Shaker {s} is unshaked."
    # (cocktail-part1 ?c - cocktail ?i - ingredient)
    elif predicate_name == "cocktail-part1":
        (c, i) = predicate_args
        return f"Cocktail {c} includes ingredient {i} as part 1.", f"Cocktail {c} does not include ingredient {i} as part 1."
    # (cocktail-part2 ?c - cocktail ?i - ingredient)
    elif predicate_name == "cocktail-part2":
        (c, i) = predicate_args
        return f"Cocktail {c} includes ingredient {i} as part 2.", f"Cocktail {c} does not include ingredient {i} as part 2."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")