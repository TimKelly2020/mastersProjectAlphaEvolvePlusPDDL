def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (at ?abyss_x - abyss_submarine ?abyss_y - abyss_trench)
    - (abyss_at_mothership ?abyss_x - abyss_mothership ?abyss_y - abyss_trench)
    - (abyss_can_traverse ?abyss_r - abyss_submarine ?abyss_x - abyss_trench ?abyss_y - abyss_trench)
    - (abyss_equipped_for_sediment_analysis ?abyss_r - abyss_submarine)
    - (abyss_equipped_for_coral_analysis ?abyss_r - abyss_submarine)
    - (abyss_equipped_for_imaging ?abyss_r - abyss_submarine)
    - (abyss_empty ?abyss_s - abyss_cargo-bay)
    - (abyss_have_coral_analysis ?abyss_r - abyss_submarine ?abyss_w - abyss_trench)
    - (abyss_have_sediment_analysis ?abyss_r - abyss_submarine ?abyss_w - abyss_trench)
    - (abyss_full ?abyss_s - abyss_cargo-bay)
    - (abyss_tuned ?abyss_c - abyss_sonar ?abyss_r - abyss_submarine)
    - (abyss_supports ?abyss_c - abyss_sonar ?abyss_m - abyss_mode)
    - (abyss_available ?abyss_r - abyss_submarine)
    - (abyss_visible ?abyss_w - abyss_trench ?abyss_p - abyss_trench)
    - (abyss_have_scan ?abyss_r - abyss_submarine ?abyss_o - abyss_anomaly ?abyss_m - abyss_mode)
    - (abyss_uplinkd_sediment_data ?abyss_w - abyss_trench)
    - (abyss_uplinkd_coral_data ?abyss_w - abyss_trench)
    - (abyss_uplinkd_scan_data ?abyss_o - abyss_anomaly ?abyss_m - abyss_mode)
    - (abyss_at_sediment_specimen ?abyss_w - abyss_trench)
    - (abyss_at_coral_specimen ?abyss_w - abyss_trench)
    - (abyss_visible_from ?abyss_o - abyss_anomaly ?abyss_w - abyss_trench)
    - (abyss_cargo-bay_of ?abyss_s - abyss_cargo-bay ?abyss_r - abyss_submarine)
    - (abyss_calibration_target ?abyss_i - abyss_sonar ?abyss_o - abyss_anomaly)
    - (abyss_on_board ?abyss_i - abyss_sonar ?abyss_r - abyss_submarine)
    - (abyss_channel_free ?abyss_l - abyss_mothership)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    if predicate_name == "at":
        r, y = predicate_args
        return f"Submarine {r} is at trench {y}.", f"Submarine {r} is not at trench {y}."
    elif predicate_name == "abyss_at_mothership":
        x, y = predicate_args
        return f"Mothership {x} is at trench {y}.", f"Mothership {x} is not at trench {y}."
    elif predicate_name == "abyss_can_traverse":
        r, x, y = predicate_args
        return f"Submarine {r} can traverse from trench {x} to trench {y}.", f"Submarine {r} cannot traverse from trench {x} to trench {y}."
    elif predicate_name == "abyss_equipped_for_sediment_analysis":
        (r,) = predicate_args
        return f"Submarine {r} is equipped for sediment analysis.", f"Submarine {r} is not equipped for sediment analysis."
    elif predicate_name == "abyss_equipped_for_coral_analysis":
        (r,) = predicate_args
        return f"Submarine {r} is equipped for coral analysis.", f"Submarine {r} is not equipped for coral analysis."
    elif predicate_name == "abyss_equipped_for_imaging":
        (r,) = predicate_args
        return f"Submarine {r} is equipped for imaging.", f"Submarine {r} is not equipped for imaging."
    elif predicate_name == "abyss_empty":
        (s,) = predicate_args
        return f"Cargo bay {s} is empty.", f"Cargo bay {s} is not empty."
    elif predicate_name == "abyss_have_coral_analysis":
        r, w = predicate_args
        return f"Submarine {r} has coral analysis for trench {w}.", f"Submarine {r} does not have coral analysis for trench {w}."
    elif predicate_name == "abyss_have_sediment_analysis":
        r, w = predicate_args
        return f"Submarine {r} has sediment analysis for trench {w}.", f"Submarine {r} does not have sediment analysis for trench {w}."
    elif predicate_name == "abyss_full":
        (s,) = predicate_args
        return f"Cargo bay {s} is full.", f"Cargo bay {s} is not full."
    elif predicate_name == "abyss_tuned":
        c, r = predicate_args
        return f"Sonar {c} is tuned for submarine {r}.", f"Sonar {c} is not tuned for submarine {r}."
    elif predicate_name == "abyss_supports":
        c, m = predicate_args
        return f"Sonar {c} supports mode {m}.", f"Sonar {c} does not support mode {m}."
    elif predicate_name == "abyss_available":
        (r,) = predicate_args
        return f"Submarine {r} is available.", f"Submarine {r} is not available."
    elif predicate_name == "abyss_visible":
        w, p = predicate_args
        return f"Trench {w} is visible from trench {p}.", f"Trench {w} is not visible from trench {p}."
    elif predicate_name == "abyss_have_scan":
        r, o, m = predicate_args
        return f"Submarine {r} has scan data for anomaly {o} in mode {m}.", f"Submarine {r} does not have scan data for anomaly {o} in mode {m}."
    elif predicate_name == "abyss_uplinkd_sediment_data":
        (w,) = predicate_args
        return f"Sediment data for trench {w} has been uploaded.", f"Sediment data for trench {w} has not been uploaded."
    elif predicate_name == "abyss_uplinkd_coral_data":
        (w,) = predicate_args
        return f"Coral data for trench {w} has been uploaded.", f"Coral data for trench {w} has not been uploaded."
    elif predicate_name == "abyss_uplinkd_scan_data":
        o, m = predicate_args
        return f"Scan data for anomaly {o} in mode {m} has been uploaded.", f"Scan data for anomaly {o} in mode {m} has not been uploaded."
    elif predicate_name == "abyss_at_sediment_specimen":
        (w,) = predicate_args
        return f"Sediment specimen is at trench {w}.", f"Sediment specimen is not at trench {w}."
    elif predicate_name == "abyss_at_coral_specimen":
        (w,) = predicate_args
        return f"Coral specimen is at trench {w}.", f"Coral specimen is not at trench {w}."
    elif predicate_name == "abyss_visible_from":
        o, w = predicate_args
        return f"Anomaly {o} is visible from trench {w}.", f"Anomaly {o} is not visible from trench {w}."
    elif predicate_name == "abyss_cargo-bay_of":
        s, r = predicate_args
        return f"Cargo bay {s} belongs to submarine {r}.", f"Cargo bay {s} does not belong to submarine {r}."
    elif predicate_name == "abyss_calibration_target":
        i, o = predicate_args
        return f"Sonar {i} is calibrated for anomaly {o}.", f"Sonar {i} is not calibrated for anomaly {o}."
    elif predicate_name == "abyss_on_board":
        i, r = predicate_args
        return f"Sonar {i} is on board submarine {r}.", f"Sonar {i} is not on board submarine {r}."
    elif predicate_name == "abyss_channel_free":
        (l,) = predicate_args
        return f"Communication channel of mothership {l} is free.", f"Communication channel of mothership {l} is not free."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")