def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (med_at_pharmacy_shell ?med_b - med_shell-portion)
    - (med_at_pharmacy_compound ?med_c - med_compound-portion)
    - (med_at_pharmacy_capsule ?med_s - med_capsule)
    - (med_no_allergen_shell ?med_b - med_shell-portion)
    - (med_no_allergen_compound ?med_c - med_compound-portion)
    - (med_oncart ?med_s - med_capsule ?med_t - med_cart)
    - (med_no_allergen_capsule ?med_s - med_capsule)
    - (med_sensitive_allergen ?med_c - med_patient)
    - (med_not_sensitive_allergen ?med_c - med_patient)
    - (med_administerd ?med_c - med_patient)
    - (med_queued ?med_c - med_patient ?med_p - med_place)
    - (at ?med_t - med_cart ?med_p - med_place)
    - (med_notexist ?med_s - med_capsule)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (med_at_pharmacy_shell ?med_b)
    if predicate_name == "med_at_pharmacy_shell":
        (med_b,) = predicate_args
        return f"Shell portion {med_b} is at the pharmacy.", f"Shell portion {med_b} is not at the pharmacy."
    # (med_at_pharmacy_compound ?med_c)
    elif predicate_name == "med_at_pharmacy_compound":
        (med_c,) = predicate_args
        return f"Compound portion {med_c} is at the pharmacy.", f"Compound portion {med_c} is not at the pharmacy."
    # (med_at_pharmacy_capsule ?med_s)
    elif predicate_name == "med_at_pharmacy_capsule":
        (med_s,) = predicate_args
        return f"Capsule {med_s} is at the pharmacy.", f"Capsule {med_s} is not at the pharmacy."
    # (med_no_allergen_shell ?med_b)
    elif predicate_name == "med_no_allergen_shell":
        (med_b,) = predicate_args
        return f"Shell portion {med_b} is allergen-free.", f"Shell portion {med_b} is not allergen-free."
    # (med_no_allergen_compound ?med_c)
    elif predicate_name == "med_no_allergen_compound":
        (med_c,) = predicate_args
        return f"Compound portion {med_c} is allergen-free.", f"Compound portion {med_c} is not allergen-free."
    # (med_oncart ?med_s ?med_t)
    elif predicate_name == "med_oncart":
        (med_s, med_t) = predicate_args
        return f"Capsule {med_s} is on cart {med_t}.", f"Capsule {med_s} is not on cart {med_t}."
    # (med_no_allergen_capsule ?med_s)
    elif predicate_name == "med_no_allergen_capsule":
        (med_s,) = predicate_args
        return f"Capsule {med_s} is allergen-free.", f"Capsule {med_s} is not allergen-free."
    # (med_sensitive_allergen ?med_c)
    elif predicate_name == "med_sensitive_allergen":
        (med_c,) = predicate_args
        return f"Patient {med_c} is sensitive to allergens.", f"Patient {med_c} is not sensitive to allergens."
    # (med_not_sensitive_allergen ?med_c)
    elif predicate_name == "med_not_sensitive_allergen":
        (med_c,) = predicate_args
        return f"Patient {med_c} is not sensitive to allergens.", f"Patient {med_c} is sensitive to allergens."
    # (med_administerd ?med_c)
    elif predicate_name == "med_administerd":
        (med_c,) = predicate_args
        return f"Patient {med_c} has been administered a capsule.", f"Patient {med_c} has not been administered a capsule."
    # (med_queued ?med_c ?med_p)
    elif predicate_name == "med_queued":
        (med_c, med_p) = predicate_args
        return f"Patient {med_c} is waiting at place {med_p}.", f"Patient {med_c} is not waiting at place {med_p}."
    # (at ?med_t ?med_p)
    elif predicate_name == "at":
        (med_t, med_p) = predicate_args
        return f"Cart {med_t} is at place {med_p}.", f"Cart {med_t} is not at place {med_p}."
    # (med_notexist ?med_s)
    elif predicate_name == "med_notexist":
        (med_s,) = predicate_args
        return f"Capsule {med_s} does not exist.", f"Capsule {med_s} exists."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")