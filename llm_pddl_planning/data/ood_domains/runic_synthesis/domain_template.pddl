(define (domain runic_synthesis)
  (:requirements :negative-preconditions :equality)

  (:predicates)

  (:action arc_stabilize
    :parameters (?arc_c ?arc_v ?arc_n ?arc_s1 ?arc_s2)
    :precondition ()
    :effect ()
  )

  (:action arc_transmute
    :parameters (?arc_v ?arc_n1 ?arc_n2 ?arc_l1 ?arc_l2)
    :precondition ()
    :effect ()
  )

  (:action arc_destabilize
    :parameters (?arc_c ?arc_v ?arc_n ?arc_s1 ?arc_s2)
    :precondition ()
    :effect ()
  )

  (:action arc_reroute
    :parameters (?arc_n1 ?arc_n2 ?arc_l11 ?arc_l12 ?arc_l13 ?arc_l21 ?arc_l22)
    :precondition ()
    :effect ()
  )
)