def describe_storage_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (clear ?s - storearea)
    - (in ?x - (either storearea crate) ?p - place)
    - (available ?h - hoist)
    - (lifting ?h - hoist ?c - crate)
    - (at ?h - hoist ?a - area)
    - (on ?c - crate ?s - storearea)
    - (connected ?a1 ?a2 - area)
    - (compatible ?c1 ?c2 - crate)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (clear ?s - storearea)
    if predicate_name == "clear":
        (s,) = predicate_args
        return f"Store area {s} is clear.", f"Store area {s} is not clear."
    # (in ?x - (either storearea crate) ?p - place)
    elif predicate_name == "in":
        x, p = predicate_args
        return f"{x} is in place {p}.", f"{x} is not in place {p}."
    # (available ?h - hoist)
    elif predicate_name == "available":
        (h,) = predicate_args
        return f"Hoist {h} is available.", f"Hoist {h} is not available."
    # (lifting ?h - hoist ?c - crate)
    elif predicate_name == "lifting":
        h, c = predicate_args
        return f"Hoist {h} is lifting crate {c}.", f"Hoist {h} is not lifting crate {c}."
    # (at ?h - hoist ?a - area)
    elif predicate_name == "at":
        h, a = predicate_args
        return f"Hoist {h} is at area {a}.", f"Hoist {h} is not at area {a}."
    # (on ?c - crate ?s - storearea)
    elif predicate_name == "on":
        c, s = predicate_args
        return f"Crate {c} is on store area {s}.", f"Crate {c} is not on store area {s}."
    # (connected ?a1 ?a2 - area)
    elif predicate_name == "connected":
        a1, a2 = predicate_args
        return f"Area {a1} is connected to area {a2}.", f"Area {a1} is not connected to area {a2}."
    # (compatible ?c1 ?c2 - crate)
    elif predicate_name == "compatible":
        c1, c2 = predicate_args
        return f"Crate {c1} is compatible with crate {c2}.", f"Crate {c1} is not compatible with crate {c2}."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")