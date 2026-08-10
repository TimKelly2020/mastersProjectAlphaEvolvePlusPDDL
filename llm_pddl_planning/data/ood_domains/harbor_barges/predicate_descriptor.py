def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (at ?harbor_x - harbor_locanchored-atable ?harbor_l - harbor_isle)
    - (harbor_in-hold ?harbor_p - harbor_cranchored-atefish ?harbor_t - harbor_barge ?harbor_a - harbor_bargearea)
    - (harbor_connected ?harbor_x ?harbor_y - harbor_isle)
    - (harbor_free ?harbor_a - harbor_bargearea ?harbor_t - harbor_barge)
    - (harbor_time-now ?harbor_t - harbor_time)
    - (harbor_next ?harbor_t1 - harbor_time ?harbor_t2 - harbor_time)
    - (harbor_le ?harbor_t1 - harbor_time ?harbor_t2 - harbor_time)
    - (harbor_land-canchored-atched ?harbor_p - harbor_cranchored-atefish ?harbor_l - harbor_isle ?harbor_t - harbor_time)
    - (harbor_anchored-at-destin-holdanchored-ation ?harbor_p - harbor_cranchored-atefish ?harbor_l - harbor_isle)
    - (harbor_nearer-channel ?harbor_a1 - harbor_bargearea ?harbor_a2 - harbor_bargearea)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (at ?harbor_x - harbor_locanchored-atable ?harbor_l - harbor_isle)
    if predicate_name == "at":
        harbor_x, harbor_l = predicate_args
        return f"{harbor_x} is at {harbor_l}.", f"{harbor_x} is not at {harbor_l}."
    # (harbor_in-hold ?harbor_p - harbor_cranchored-atefish ?harbor_t - harbor_barge ?harbor_a - harbor_bargearea)
    elif predicate_name == "harbor_in-hold":
        harbor_p, harbor_t, harbor_a = predicate_args
        return f"{harbor_p} is in the hold of {harbor_t} at {harbor_a}.", f"{harbor_p} is not in the hold of {harbor_t} at {harbor_a}."
    # (harbor_connected ?harbor_x ?harbor_y - harbor_isle)
    elif predicate_name == "harbor_connected":
        harbor_x, harbor_y = predicate_args
        return f"{harbor_x} is connected to {harbor_y}.", f"{harbor_x} is not connected to {harbor_y}."
    # (harbor_free ?harbor_a - harbor_bargearea ?harbor_t - harbor_barge)
    elif predicate_name == "harbor_free":
        harbor_a, harbor_t = predicate_args
        return f"Barge area {harbor_a} of {harbor_t} is free.", f"Barge area {harbor_a} of {harbor_t} is not free."
    # (harbor_time-now ?harbor_t - harbor_time)
    elif predicate_name == "harbor_time-now":
        (harbor_t,) = predicate_args
        return f"It is currently time {harbor_t}.", f"It is not currently time {harbor_t}."
    # (harbor_next ?harbor_t1 - harbor_time ?harbor_t2 - harbor_time)
    elif predicate_name == "harbor_next":
        harbor_t1, harbor_t2 = predicate_args
        return f"Time {harbor_t1} is followed by time {harbor_t2}.", f"Time {harbor_t1} is not followed by time {harbor_t2}."
    # (harbor_le ?harbor_t1 - harbor_time ?harbor_t2 - harbor_time)
    elif predicate_name == "harbor_le":
        harbor_t1, harbor_t2 = predicate_args
        return f"Time {harbor_t1} is less than or equal to time {harbor_t2}.", f"Time {harbor_t1} is not less than or equal to time {harbor_t2}."
    # (harbor_land-canchored-atched ?harbor_p - harbor_cranchored-atefish ?harbor_l - harbor_isle ?harbor_t - harbor_time)
    elif predicate_name == "harbor_land-canchored-atched":
        harbor_p, harbor_l, harbor_t = predicate_args
        return f"{harbor_p} is landed and matched at {harbor_l} at time {harbor_t}.", f"{harbor_p} is not landed and matched at {harbor_l} at time {harbor_t}."
    # (harbor_anchored-at-destin-holdanchored-ation ?harbor_p - harbor_cranchored-atefish ?harbor_l - harbor_isle)
    elif predicate_name == "harbor_anchored-at-destin-holdanchored-ation":
        harbor_p, harbor_l = predicate_args
        return f"{harbor_p} is anchored at its destination {harbor_l}.", f"{harbor_p} is not anchored at its destination {harbor_l}."
    # (harbor_nearer-channel ?harbor_a1 - harbor_bargearea ?harbor_a2 - harbor_bargearea)
    elif predicate_name == "harbor_nearer-channel":
        harbor_a1, harbor_a2 = predicate_args
        return f"Barge area {harbor_a1} is nearer to the channel than {harbor_a2}.", f"Barge area {harbor_a1} is not nearer to the channel than {harbor_a2}."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")