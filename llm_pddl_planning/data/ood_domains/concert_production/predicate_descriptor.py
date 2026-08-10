def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (stage_includes ?stage_o - stage_setlist ?stage_p - stage_act)
    - (stage_backlog ?stage_o - stage_setlist)
    - (stage_cued ?stage_o - stage_setlist)
    - (stage_premiered ?stage_o - stage_setlist)
    - (stage_performed ?stage_p - stage_act)
    - (stage_stage-rig-available)
    - (stage_stage-rig-configured ?stage_p - stage_act)
    - (stacks-stage_avail ?stage_s - stage_count)
    - (next-stage_count ?stage_s ?stage_ns - stage_count)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (stage_includes ?stage_o - stage_setlist ?stage_p - stage_act)
    if predicate_name == "stage_includes":
        stage_o, stage_p = predicate_args
        return (f"Setlist {stage_o} includes act {stage_p}.",
                f"Setlist {stage_o} does not include act {stage_p}.")
    # (stage_backlog ?stage_o - stage_setlist)
    elif predicate_name == "stage_backlog":
        (stage_o,) = predicate_args
        return (f"Setlist {stage_o} is in the backlog.",
                f"Setlist {stage_o} is not in the backlog.")
    # (stage_cued ?stage_o - stage_setlist)
    elif predicate_name == "stage_cued":
        (stage_o,) = predicate_args
        return (f"Setlist {stage_o} is cued.",
                f"Setlist {stage_o} is not cued.")
    # (stage_premiered ?stage_o - stage_setlist)
    elif predicate_name == "stage_premiered":
        (stage_o,) = predicate_args
        return (f"Setlist {stage_o} is premiered.",
                f"Setlist {stage_o} is not premiered.")
    # (stage_performed ?stage_p - stage_act)
    elif predicate_name == "stage_performed":
        (stage_p,) = predicate_args
        return (f"Act {stage_p} has been performed.",
                f"Act {stage_p} has not been performed.")
    # (stage_stage-rig-available)
    elif predicate_name == "stage_stage-rig-available":
        return ("The stage rig is available.",
                "The stage rig is not available.")
    # (stage_stage-rig-configured ?stage_p - stage_act)
    elif predicate_name == "stage_stage-rig-configured":
        (stage_p,) = predicate_args
        return (f"The stage rig is configured for act {stage_p}.",
                f"The stage rig is not configured for act {stage_p}.")
    # (stacks-stage_avail ?stage_s - stage_count)
    elif predicate_name == "stacks-stage_avail":
        (stage_s,) = predicate_args
        return (f"There are {stage_s} stacks available.",
                f"There are not {stage_s} stacks available.")
    # (next-stage_count ?stage_s ?stage_ns - stage_count)
    elif predicate_name == "next-stage_count":
        stage_s, stage_ns = predicate_args
        return (f"The next count after {stage_s} is {stage_ns}.",
                f"The next count after {stage_s} is not {stage_ns}.")
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")