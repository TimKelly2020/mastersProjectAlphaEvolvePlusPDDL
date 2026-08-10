def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (reef_at-octopus ?reef_r - reef_octopus ?reef_x - reef_reef)
    - (at ?reef_o - reef_obj ?reef_x - reef_reef)
    - (reef_idle ?reef_r - reef_octopus ?reef_g - reef_tentacle)
    - (reef_cling ?reef_r - reef_octopus ?reef_o - reef_obj ?reef_g - reef_tentacle)
    - (reef_oxygenated ?reef_x - reef_reef)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (reef_at-octopus ?reef_r ?reef_x)
    if predicate_name == "reef_at-octopus":
        reef_r, reef_x = predicate_args
        return (f"Octopus {reef_r} is at reef part {reef_x}.",
                f"Octopus {reef_r} is not at reef part {reef_x}.")
    # (at ?reef_o ?reef_x)
    elif predicate_name == "at":
        reef_o, reef_x = predicate_args
        return (f"Object {reef_o} is at reef part {reef_x}.",
                f"Object {reef_o} is not at reef part {reef_x}.")
    # (reef_idle ?reef_r ?reef_g)
    elif predicate_name == "reef_idle":
        reef_r, reef_g = predicate_args
        return (f"Tentacle {reef_g} of octopus {reef_r} is idle.",
                f"Tentacle {reef_g} of octopus {reef_r} is not idle.")
    # (reef_cling ?reef_r ?reef_o ?reef_g)
    elif predicate_name == "reef_cling":
        reef_r, reef_o, reef_g = predicate_args
        return (f"Octopus {reef_r} is clinging to object {reef_o} with tentacle {reef_g}.",
                f"Octopus {reef_r} is not clinging to object {reef_o} with tentacle {reef_g}.")
    # (reef_oxygenated ?reef_x)
    elif predicate_name == "reef_oxygenated":
        (reef_x,) = predicate_args
        return (f"Reef part {reef_x} is oxygenated.",
                f"Reef part {reef_x} is not oxygenated.")
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")