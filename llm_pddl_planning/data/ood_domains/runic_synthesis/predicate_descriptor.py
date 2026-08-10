def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (arc_district ?arc_x)
    - (arc_constellation ?arc_x)
    - (arc_essence ?arc_x)
    - (arc_aura ?arc_x)
    - (arc_blight ?arc_x)
    - (arc_fuses-with ?arc_n1 ?arc_n2)
    - (arc_seeks ?arc_v ?arc_n)
    - (arc_avoids ?arc_c ?arc_v)
    - (arc_stored-at ?arc_n ?arc_a)
    - (arc_attuned ?arc_v ?arc_s)
    - (arc_linked-to ?arc_i ?arc_j)
    - (arc_circles ?arc_i ?arc_j)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (arc_district ?arc_x)
    if predicate_name == "arc_district":
        (arc_x,) = predicate_args
        return f"District {arc_x} exists.", f"District {arc_x} does not exist."
    # (arc_constellation ?arc_x)
    elif predicate_name == "arc_constellation":
        (arc_x,) = predicate_args
        return f"Constellation {arc_x} exists.", f"Constellation {arc_x} does not exist."
    # (arc_essence ?arc_x)
    elif predicate_name == "arc_essence":
        (arc_x,) = predicate_args
        return f"Essence {arc_x} exists.", f"Essence {arc_x} does not exist."
    # (arc_aura ?arc_x)
    elif predicate_name == "arc_aura":
        (arc_x,) = predicate_args
        return f"Aura {arc_x} exists.", f"Aura {arc_x} does not exist."
    # (arc_blight ?arc_x)
    elif predicate_name == "arc_blight":
        (arc_x,) = predicate_args
        return f"Blight {arc_x} exists.", f"Blight {arc_x} does not exist."
    # (arc_fuses-with ?arc_n1 ?arc_n2)
    elif predicate_name == "arc_fuses-with":
        (arc_n1, arc_n2) = predicate_args
        return f"Essence {arc_n1} fuses with essence {arc_n2}.", f"Essence {arc_n1} does not fuse with essence {arc_n2}."
    # (arc_seeks ?arc_v ?arc_n)
    elif predicate_name == "arc_seeks":
        (arc_v, arc_n) = predicate_args
        return f"Aura {arc_v} seeks essence {arc_n}.", f"Aura {arc_v} does not seek essence {arc_n}."
    # (arc_avoids ?arc_c ?arc_v)
    elif predicate_name == "arc_avoids":
        (arc_c, arc_v) = predicate_args
        return f"Constellation {arc_c} avoids aura {arc_v}.", f"Constellation {arc_c} does not avoid aura {arc_v}."
    # (arc_stored-at ?arc_n ?arc_a)
    elif predicate_name == "arc_stored-at":
        (arc_n, arc_a) = predicate_args
        return f"Essence {arc_n} is stored at {arc_a}.", f"Essence {arc_n} is not stored at {arc_a}."
    # (arc_attuned ?arc_v ?arc_s)
    elif predicate_name == "arc_attuned":
        (arc_v, arc_s) = predicate_args
        return f"Aura {arc_v} is attuned to constellation {arc_s}.", f"Aura {arc_v} is not attuned to constellation {arc_s}."
    # (arc_linked-to ?arc_i ?arc_j)
    elif predicate_name == "arc_linked-to":
        (arc_i, arc_j) = predicate_args
        return f"Location {arc_i} is linked to location {arc_j}.", f"Location {arc_i} is not linked to location {arc_j}."
    # (arc_circles ?arc_i ?arc_j)
    elif predicate_name == "arc_circles":
        (arc_i, arc_j) = predicate_args
        return f"Constellation {arc_i} circles constellation {arc_j}.", f"Constellation {arc_i} does not circle constellation {arc_j}."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")