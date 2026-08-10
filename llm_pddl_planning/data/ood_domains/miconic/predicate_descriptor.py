def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (origin ?person ?floor)
    - (floor ?floor)
    - (passenger ?passenger)
    - (destin ?person ?floor)
    - (above ?floor1 ?floor2)
    - (boarded ?person)
    - (served ?person)
    - (lift-at ?floor)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    if predicate_name == "origin":
        person, floor = predicate_args
        return (
            f"Passenger {person} starts at floor {floor}.",
            f"Passenger {person} does not start at floor {floor}."
        )
    elif predicate_name == "floor":
        (floor,) = predicate_args
        return (
            f"{floor} is a floor.",
            f"{floor} is not a floor."
        )
    elif predicate_name == "passenger":
        (passenger,) = predicate_args
        return (
            f"{passenger} is a passenger.",
            f"{passenger} is not a passenger."
        )
    elif predicate_name == "destin":
        person, floor = predicate_args
        return (
            f"Passenger {person} wants to go to floor {floor}.",
            f"Passenger {person} does not want to go to floor {floor}."
        )
    elif predicate_name == "above":
        floor1, floor2 = predicate_args
        return (
            f"Floor {floor2} is above floor {floor1}.",
            f"Floor {floor2} is not above floor {floor1}."
        )
    elif predicate_name == "boarded":
        (person,) = predicate_args
        return (
            f"Passenger {person} has boarded the lift.",
            f"Passenger {person} has not boarded the lift."
        )
    elif predicate_name == "served":
        (person,) = predicate_args
        return (
            f"Passenger {person} has been served.",
            f"Passenger {person} has not been served."
        )
    elif predicate_name == "lift-at":
        (floor,) = predicate_args
        return (
            f"The lift is at floor {floor}.",
            f"The lift is not at floor {floor}."
        )
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")