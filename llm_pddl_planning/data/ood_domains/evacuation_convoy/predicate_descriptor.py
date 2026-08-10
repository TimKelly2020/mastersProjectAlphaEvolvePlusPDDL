def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (convoy_at_shelter ?x1 - convoy_shelter ?x2 - convoy_checkpoint)
    - (convoy_at_evacuee ?x1 - convoy_evacuee ?x2 - convoy_checkpoint)
    - (convoy_at_shuttle ?x1 - convoy_shuttle ?x2 - convoy_checkpoint)
    - (convoy_partners ?x1 - convoy_pair ?x2 - convoy_evacuee ?x3 - convoy_evacuee)
    - (convoy_up ?x1 - convoy_shelter)
    - (convoy_down ?x1 - convoy_shelter)
    - (convoy_marched ?x1 - convoy_pair ?x2 - convoy_checkpoint)
    - (convoy_adjacent ?x1 - convoy_checkpoint ?x2 - convoy_checkpoint)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (convoy_at_shelter ?x1 ?x2)
    if predicate_name == "convoy_at_shelter":
        x1, x2 = predicate_args
        return f"Shelter {x1} is at checkpoint {x2}.", f"Shelter {x1} is not at checkpoint {x2}."
    # (convoy_at_evacuee ?x1 ?x2)
    elif predicate_name == "convoy_at_evacuee":
        x1, x2 = predicate_args
        return f"Evacuee {x1} is at checkpoint {x2}.", f"Evacuee {x1} is not at checkpoint {x2}."
    # (convoy_at_shuttle ?x1 ?x2)
    elif predicate_name == "convoy_at_shuttle":
        x1, x2 = predicate_args
        return f"Shuttle {x1} is at checkpoint {x2}.", f"Shuttle {x1} is not at checkpoint {x2}."
    # (convoy_partners ?x1 ?x2 ?x3)
    elif predicate_name == "convoy_partners":
        x1, x2, x3 = predicate_args
        return f"Evacuees {x2} and {x3} are partners in pair {x1}.", f"Evacuees {x2} and {x3} are not partners in pair {x1}."
    # (convoy_up ?x1)
    elif predicate_name == "convoy_up":
        (x1,) = predicate_args
        return f"Shelter {x1} is up.", f"Shelter {x1} is not up."
    # (convoy_down ?x1)
    elif predicate_name == "convoy_down":
        (x1,) = predicate_args
        return f"Shelter {x1} is down.", f"Shelter {x1} is not down."
    # (convoy_marched ?x1 ?x2)
    elif predicate_name == "convoy_marched":
        x1, x2 = predicate_args
        return f"Pair {x1} has marched to checkpoint {x2}.", f"Pair {x1} has not marched to checkpoint {x2}."
    # (convoy_adjacent ?x1 ?x2)
    elif predicate_name == "convoy_adjacent":
        x1, x2 = predicate_args
        return f"Checkpoint {x1} is adjacent to checkpoint {x2}.", f"Checkpoint {x1} is not adjacent to checkpoint {x2}."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")