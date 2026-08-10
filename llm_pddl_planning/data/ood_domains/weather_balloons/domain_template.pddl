(define (domain weather_balloons)
  (:requirements :equality :strips)
  (:predicates)

  (:action weather_drift-to
    :parameters (?weather_s ?weather_d_new ?weather_d_prev)
    :precondition ()
    :effect ()
  )

  (:action weather_energize
    :parameters (?weather_i ?weather_s)
    :precondition ()
    :effect ()
  )

  (:action weather_deenergize
    :parameters (?weather_i ?weather_s)
    :precondition ()
    :effect ()
  )

  (:action weather_zero
    :parameters (?weather_s ?weather_i ?weather_d)
    :precondition ()
    :effect ()
  )

  (:action weather_capture-reading
    :parameters (?weather_s ?weather_d ?weather_i ?weather_m)
    :precondition ()
    :effect ()
  )
)