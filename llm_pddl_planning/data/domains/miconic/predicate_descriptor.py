def describe_miconic_predicate(predicate_name, predicate_args):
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
    # (origin ?person ?floor)
    if predicate_name == "origin":
        person, floor = predicate_args
        return f"Passenger {person}'s origin is floor {floor}.", \
               f"Passenger {person}'s origin is not floor {floor}."
    # (floor ?floor)
    elif predicate_name == "floor":
        (floor,) = predicate_args
        return f"Floor {floor} exists.", f"Floor {floor} does not exist."
    # (passenger ?passenger)
    elif predicate_name == "passenger":
        (passenger,) = predicate_args
        return f"Passenger {passenger} exists.", f"Passenger {passenger} does not exist."
    # (destin ?person ?floor)
    elif predicate_name == "destin":
        person, floor = predicate_args
        return f"Passenger {person}'s destination is floor {floor}.", \
               f"Passenger {person}'s destination is not floor {floor}."
    # (above ?floor1 ?floor2)
    elif predicate_name == "above":
        floor1, floor2 = predicate_args
        return f"Floor {floor1} is directly below floor {floor2}.", \
               f"Floor {floor1} is not directly below floor {floor2}."
    # (boarded ?person)
    elif predicate_name == "boarded":
        (person,) = predicate_args
        return f"Passenger {person} has boarded the elevator.", \
               f"Passenger {person} has not boarded the elevator."
    # (served ?person)
    elif predicate_name == "served":
        (person,) = predicate_args
        return f"Passenger {person} has been served (reached destination).", \
               f"Passenger {person} has not been served (not reached destination)."
    # (lift-at ?floor)
    elif predicate_name == "lift-at":
        (floor,) = predicate_args
        return f"The elevator is at floor {floor}.", \
               f"The elevator is not at floor {floor}."
    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")

# Example usages:
# For predicate (origin ?person ?floor)
describe_miconic_predicate("origin", ("Passenger1", "Floor2"))
# For predicate (lift-at ?floor)
describe_miconic_predicate("lift-at", ("Floor3",))