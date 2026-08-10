def describe_satellite_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (on_board ?i ?s)
    - (supports ?i ?m)
    - (pointing ?s ?d)
    - (power_avail ?s)
    - (power_on ?i)
    - (calibrated ?i)
    - (have_image ?d ?m)
    - (calibration_target ?i ?d)
    - (satellite ?x)
    - (direction ?x)
    - (instrument ?x)
    - (mode ?x)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (on_board ?i ?s)
    if predicate_name == "on_board":
        i, s = predicate_args
        return f"Instrument {i} is on board satellite {s}.", f"Instrument {i} is not on board satellite {s}."
    # (supports ?i ?m)
    elif predicate_name == "supports":
        i, m = predicate_args
        return f"Instrument {i} supports mode {m}.", f"Instrument {i} does not support mode {m}."
    # (pointing ?s ?d)
    elif predicate_name == "pointing":
        s, d = predicate_args
        return f"Satellite {s} is pointing to direction {d}.", f"Satellite {s} is not pointing to direction {d}."
    # (power_avail ?s)
    elif predicate_name == "power_avail":
        (s,) = predicate_args
        return f"Satellite {s} has power available.", f"Satellite {s} does not have power available."
    # (power_on ?i)
    elif predicate_name == "power_on":
        (i,) = predicate_args
        return f"Instrument {i} is powered on.", f"Instrument {i} is not powered on."
    # (calibrated ?i)
    elif predicate_name == "calibrated":
        (i,) = predicate_args
        return f"Instrument {i} is calibrated.", f"Instrument {i} is not calibrated."
    # (have_image ?d ?m)
    elif predicate_name == "have_image":
        d, m = predicate_args
        return f"Image of {d} in mode {m} is available.", f"Image of {d} in mode {m} is not available."
    # (calibration_target ?i ?d)
    elif predicate_name == "calibration_target":
        i, d = predicate_args
        return f"Direction {d} is a calibration target for instrument {i}.", f"Direction {d} is not a calibration target for instrument {i}."
    # (satellite ?x)
    elif predicate_name == "satellite":
        (x,) = predicate_args
        return f"{x} is a satellite.", f"{x} is not a satellite."
    # (direction ?x)
    elif predicate_name == "direction":
        (x,) = predicate_args
        return f"{x} is a direction.", f"{x} is not a direction."
    # (instrument ?x)
    elif predicate_name == "instrument":
        (x,) = predicate_args
        return f"{x} is an instrument.", f"{x} is not an instrument."
    # (mode ?x)
    elif predicate_name == "mode":
        (x,) = predicate_args
        return f"{x} is a mode.", f"{x} is not a mode."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")