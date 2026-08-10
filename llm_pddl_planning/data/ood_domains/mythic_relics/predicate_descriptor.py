def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (myth_relic ?myth_obj)
    - (myth_wyrm ?myth_wyrm)
    - (myth_gryphon ?myth_gryphon)
    - (myth_aerie ?myth_aerie)
    - (myth_sanctum ?myth_loc)
    - (myth_carried-in-myth_kcarried-ingdom ?myth_obj ?myth_kcarried-ingdom)
    - (myth_kcarried-ingdom ?myth_kcarried-ingdom)
    - (at ?myth_obj ?myth_loc)
    - (myth_carried-in ?myth_obj ?myth_obj)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (myth_relic ?myth_obj)
    if predicate_name == "myth_relic":
        (myth_obj,) = predicate_args
        return f"{myth_obj} is a relic.", f"{myth_obj} is not a relic."
    # (myth_wyrm ?myth_wyrm)
    elif predicate_name == "myth_wyrm":
        (myth_wyrm,) = predicate_args
        return f"{myth_wyrm} is a wyrm.", f"{myth_wyrm} is not a wyrm."
    # (myth_gryphon ?myth_gryphon)
    elif predicate_name == "myth_gryphon":
        (myth_gryphon,) = predicate_args
        return f"{myth_gryphon} is a gryphon.", f"{myth_gryphon} is not a gryphon."
    # (myth_aerie ?myth_aerie)
    elif predicate_name == "myth_aerie":
        (myth_aerie,) = predicate_args
        return f"{myth_aerie} is an aerie.", f"{myth_aerie} is not an aerie."
    # (myth_sanctum ?myth_loc)
    elif predicate_name == "myth_sanctum":
        (myth_loc,) = predicate_args
        return f"{myth_loc} is a sanctum.", f"{myth_loc} is not a sanctum."
    # (myth_carried-in-myth_kcarried-ingdom ?myth_obj ?myth_kcarried-ingdom)
    elif predicate_name == "myth_carried-in-myth_kcarried-ingdom":
        (myth_obj, myth_kcarried_ingdom) = predicate_args
        return f"{myth_obj} is carried within the kingdom {myth_kcarried_ingdom}.", \
               f"{myth_obj} is not carried within the kingdom {myth_kcarried_ingdom}."
    # (myth_kcarried-ingdom ?myth_kcarried-ingdom)
    elif predicate_name == "myth_kcarried-ingdom":
        (myth_kcarried_ingdom,) = predicate_args
        return f"{myth_kcarried_ingdom} is a kingdom.", f"{myth_kcarried_ingdom} is not a kingdom."
    # (at ?myth_obj ?myth_loc)
    elif predicate_name == "at":
        (myth_obj, myth_loc) = predicate_args
        return f"{myth_obj} is at {myth_loc}.", f"{myth_obj} is not at {myth_loc}."
    # (myth_carried-in ?myth_obj ?myth_obj)
    elif predicate_name == "myth_carried-in":
        (myth_obj, carrier) = predicate_args
        return f"{myth_obj} is carried by {carrier}.", f"{myth_obj} is not carried by {carrier}."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")