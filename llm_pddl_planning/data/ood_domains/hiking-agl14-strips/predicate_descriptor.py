def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (at_tent ?x1 - tent ?x2 - place)
    - (at_person ?x1 - person ?x2 - place)
    - (at_car ?x1 - car ?x2 - place)
    - (partners ?x1 - couple ?x2 - person ?x3 - person)
    - (up ?x1 - tent)
    - (down ?x1 - tent)
    - (walked ?x1 - couple ?x2 - place)
    - (next ?x1 - place ?x2 - place)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (at_tent ?x1 - tent ?x2 - place)
    if predicate_name == "at_tent":
        tent, place = predicate_args
        return f"Tent {tent} is at place {place}.", f"Tent {tent} is not at place {place}."

    # (at_person ?x1 - person ?x2 - place)
    elif predicate_name == "at_person":
        person, place = predicate_args
        return f"Person {person} is at place {place}.", f"Person {person} is not at place {place}."

    # (at_car ?x1 - car ?x2 - place)
    elif predicate_name == "at_car":
        car, place = predicate_args
        return f"Car {car} is at place {place}.", f"Car {car} is not at place {place}."

    # (partners ?x1 - couple ?x2 - person ?x3 - person)
    elif predicate_name == "partners":
        couple, person1, person2 = predicate_args
        return f"Person {person1} and person {person2} are partners in couple {couple}.", \
               f"Person {person1} and person {person2} are not partners in couple {couple}."

    # (up ?x1 - tent)
    elif predicate_name == "up":
        tent, = predicate_args
        return f"Tent {tent} is up.", f"Tent {tent} is not up."

    # (down ?x1 - tent)
    elif predicate_name == "down":
        tent, = predicate_args
        return f"Tent {tent} is down.", f"Tent {tent} is not down."

    # (walked ?x1 - couple ?x2 - place)
    elif predicate_name == "walked":
        couple, place = predicate_args
        return f"Couple {couple} has walked to place {place}.", f"Couple {couple} has not walked to place {place}."

    # (next ?x1 - place ?x2 - place)
    elif predicate_name == "next":
        place1, place2 = predicate_args
        return f"Place {place1} is next to place {place2}.", f"Place {place1} is not next to place {place2}."

    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")