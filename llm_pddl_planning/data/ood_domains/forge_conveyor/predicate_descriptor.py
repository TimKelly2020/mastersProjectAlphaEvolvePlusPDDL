def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (forge_positioned-on ?forge_c - forge_ingot ?forge_s - forge_anvil-lane)
    - (forge_heat-treatd ?forge_c - forge_ingot)
    - (forge_CYCLE-2 ?forge_s1 ?forge_s2 - forge_anvil-lane)
    - (forge_CYCLE-4 ?forge_s1 ?forge_s2 ?forge_s3 ?forge_s4 - forge_anvil-lane)
    - (forge_CYCLE-2-WITH-ANALYSIS ?forge_s1 ?forge_s2 - forge_anvil-lane)
    - (forge_CYCLE-4-WITH-ANALYSIS ?forge_s1 ?forge_s2 ?forge_s3 ?forge_s4 - forge_anvil-lane)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (forge_positioned-on ?forge_c ?forge_s)
    if predicate_name == "forge_positioned-on":
        forge_c, forge_s = predicate_args
        return (f"Ingot {forge_c} is positioned on anvil lane {forge_s}.",
                f"Ingot {forge_c} is not positioned on anvil lane {forge_s}.")
    # (forge_heat-treatd ?forge_c)
    elif predicate_name == "forge_heat-treatd":
        (forge_c,) = predicate_args
        return (f"Ingot {forge_c} is heat-treated.",
                f"Ingot {forge_c} is not heat-treated.")
    # (forge_CYCLE-2 ?forge_s1 ?forge_s2)
    elif predicate_name == "forge_CYCLE-2":
        forge_s1, forge_s2 = predicate_args
        return (f"A cycle exists between anvil lanes {forge_s1} and {forge_s2}.",
                f"No cycle exists between anvil lanes {forge_s1} and {forge_s2}.")
    # (forge_CYCLE-4 ?forge_s1 ?forge_s2 ?forge_s3 ?forge_s4)
    elif predicate_name == "forge_CYCLE-4":
        forge_s1, forge_s2, forge_s3, forge_s4 = predicate_args
        return (f"A cycle exists among anvil lanes {forge_s1}, {forge_s2}, {forge_s3}, and {forge_s4}.",
                f"No cycle exists among anvil lanes {forge_s1}, {forge_s2}, {forge_s3}, and {forge_s4}.")
    # (forge_CYCLE-2-WITH-ANALYSIS ?forge_s1 ?forge_s2)
    elif predicate_name == "forge_CYCLE-2-WITH-ANALYSIS":
        forge_s1, forge_s2 = predicate_args
        return (f"A cycle with analysis exists between anvil lanes {forge_s1} and {forge_s2}.",
                f"No cycle with analysis exists between anvil lanes {forge_s1} and {forge_s2}.")
    # (forge_CYCLE-4-WITH-ANALYSIS ?forge_s1 ?forge_s2 ?forge_s3 ?forge_s4)
    elif predicate_name == "forge_CYCLE-4-WITH-ANALYSIS":
        forge_s1, forge_s2, forge_s3, forge_s4 = predicate_args
        return (f"A cycle with analysis exists among anvil lanes {forge_s1}, {forge_s2}, {forge_s3}, and {forge_s4}.",
                f"No cycle with analysis exists among anvil lanes {forge_s1}, {forge_s2}, {forge_s3}, and {forge_s4}.")
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")