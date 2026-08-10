(define (domain abyssal_expedition)
  (:requirements :typing)
  (:types abyss_submarine abyss_trench abyss_cargo-bay abyss_sonar abyss_mode abyss_mothership abyss_anomaly)

  (:predicates)

  (:action abyss_dive
    :parameters (?abyss_x - abyss_submarine ?abyss_y - abyss_trench ?abyss_z - abyss_trench)
    :precondition ()
    :effect ()
  )

  (:action abyss_specimen_sediment
    :parameters (?abyss_x - abyss_submarine ?abyss_s - abyss_cargo-bay ?abyss_p - abyss_trench)
    :precondition ()
    :effect ()
  )

  (:action abyss_specimen_coral
    :parameters (?abyss_x - abyss_submarine ?abyss_s - abyss_cargo-bay ?abyss_p - abyss_trench)
    :precondition ()
    :effect ()
  )

  (:action abyss_drop
    :parameters (?abyss_x - abyss_submarine ?abyss_y - abyss_cargo-bay)
    :precondition ()
    :effect ()
  )

  (:action abyss_tune
    :parameters (?abyss_r - abyss_submarine ?abyss_i - abyss_sonar ?abyss_t - abyss_anomaly ?abyss_w - abyss_trench)
    :precondition ()
    :effect ()
  )

  (:action abyss_scan-anomaly
    :parameters (?abyss_r - abyss_submarine ?abyss_p - abyss_trench ?abyss_o - abyss_anomaly ?abyss_i - abyss_sonar ?abyss_m - abyss_mode)
    :precondition ()
    :effect ()
  )

  (:action abyss_uplink_sediment_data
    :parameters (?abyss_r - abyss_submarine ?abyss_l - abyss_mothership ?abyss_p - abyss_trench ?abyss_x - abyss_trench ?abyss_y - abyss_trench)
    :precondition ()
    :effect ()
  )

  (:action abyss_uplink_coral_data
    :parameters (?abyss_r - abyss_submarine ?abyss_l - abyss_mothership ?abyss_p - abyss_trench ?abyss_x - abyss_trench ?abyss_y - abyss_trench)
    :precondition ()
    :effect ()
  )

  (:action abyss_uplink_scan_data
    :parameters (?abyss_r - abyss_submarine ?abyss_l - abyss_mothership ?abyss_o - abyss_anomaly ?abyss_m - abyss_mode ?abyss_x - abyss_trench ?abyss_y - abyss_trench)
    :precondition ()
    :effect ()
  )
)