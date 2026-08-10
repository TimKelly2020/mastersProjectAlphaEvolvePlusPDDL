def describe_predicate(predicate_name, predicate_args):
    """
    Predicates:
    - (weather_on_board ?weather_i ?weather_s)
    - (weather_supports ?weather_i ?weather_m)
    - (weather_facing ?weather_s ?weather_d)
    - (weather_battery_avail ?weather_s)
    - (weather_battery_on ?weather_i)
    - (weather_zerod ?weather_i)
    - (weather_have_image ?weather_d ?weather_m)
    - (weather_calibration_storm-cell ?weather_i ?weather_d)
    - (weather_weather-balloon ?weather_x)
    - (weather_wind-sector ?weather_x)
    - (weather_sensor-pod ?weather_x)
    - (weather_spectrum ?weather_x)

    :param predicate_name: str
    :param predicate_args: Tuple[str]
    :return: Tuple[str, str] - (positive, negative)
    """
    # (weather_on_board ?weather_i ?weather_s)
    if predicate_name == "weather_on_board":
        weather_i, weather_s = predicate_args
        return (f"Sensor pod {weather_i} is on board weather balloon {weather_s}.",
                f"Sensor pod {weather_i} is not on board weather balloon {weather_s}.")

    # (weather_supports ?weather_i ?weather_m)
    elif predicate_name == "weather_supports":
        weather_i, weather_m = predicate_args
        return (f"Sensor pod {weather_i} supports spectrum {weather_m}.",
                f"Sensor pod {weather_i} does not support spectrum {weather_m}.")

    # (weather_facing ?weather_s ?weather_d)
    elif predicate_name == "weather_facing":
        weather_s, weather_d = predicate_args
        return (f"Weather balloon {weather_s} is facing wind sector {weather_d}.",
                f"Weather balloon {weather_s} is not facing wind sector {weather_d}.")

    # (weather_battery_avail ?weather_s)
    elif predicate_name == "weather_battery_avail":
        (weather_s,) = predicate_args
        return (f"Weather balloon {weather_s} has available battery power.",
                f"Weather balloon {weather_s} does not have available battery power.")

    # (weather_battery_on ?weather_i)
    elif predicate_name == "weather_battery_on":
        (weather_i,) = predicate_args
        return (f"Sensor pod {weather_i} is energized.",
                f"Sensor pod {weather_i} is not energized.")

    # (weather_zerod ?weather_i)
    elif predicate_name == "weather_zerod":
        (weather_i,) = predicate_args
        return (f"Sensor pod {weather_i} is zeroed.",
                f"Sensor pod {weather_i} is not zeroed.")

    # (weather_have_image ?weather_d ?weather_m)
    elif predicate_name == "weather_have_image":
        weather_d, weather_m = predicate_args
        return (f"An image of phenomenon {weather_m} in wind sector {weather_d} has been captured.",
                f"No image of phenomenon {weather_m} in wind sector {weather_d} has been captured.")

    # (weather_calibration_storm-cell ?weather_i ?weather_d)
    elif predicate_name == "weather_calibration_storm-cell":
        weather_i, weather_d = predicate_args
        return (f"Sensor pod {weather_i} is calibrated for the storm cell in wind sector {weather_d}.",
                f"Sensor pod {weather_i} is not calibrated for the storm cell in wind sector {weather_d}.")

    # (weather_weather-balloon ?weather_x)
    elif predicate_name == "weather_weather-balloon":
        (weather_x,) = predicate_args
        return (f"{weather_x} is a weather balloon.",
                f"{weather_x} is not a weather balloon.")

    # (weather_wind-sector ?weather_x)
    elif predicate_name == "weather_wind-sector":
        (weather_x,) = predicate_args
        return (f"{weather_x} is a wind sector.",
                f"{weather_x} is not a wind sector.")

    # (weather_sensor-pod ?weather_x)
    elif predicate_name == "weather_sensor-pod":
        (weather_x,) = predicate_args
        return (f"{weather_x} is a sensor pod.",
                f"{weather_x} is not a sensor pod.")

    # (weather_spectrum ?weather_x)
    elif predicate_name == "weather_spectrum":
        (weather_x,) = predicate_args
        return (f"{weather_x} is a spectrum.",
                f"{weather_x} is not a spectrum.")

    else:
        raise ValueError(f"Unknown predicate: {predicate_name}")