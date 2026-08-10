(define (domain beaver_damworks)
(:requirements :typing :negative-preconditions)
(:types
    dam_numb - dam_object
    dam_position - dam_object
)
(:predicates
    (dam_waterline ?dam_p - dam_position ?dam_h - dam_numb)
    (at ?dam_p - dam_position)
    (dam_has-log)
    ;
    ; dam_static predicates
    (dam_SUCC ?dam_n1 - dam_numb ?dam_n2 - dam_numb)
    (dam_NEIGHBOR ?dam_p1 - dam_position ?dam_p2 - dam_position)
    (dam_IS-DEPOT ?dam_p - dam_position)
)
(:action dam_waddle
    :parameters (?dam_from - dam_position ?dam_to - dam_position ?dam_h - dam_numb)
    :precondition
    (and
        (at ?dam_from)
        (dam_NEIGHBOR ?dam_from ?dam_to)
        (dam_waterline ?dam_from ?dam_h)
        (dam_waterline ?dam_to ?dam_h)
    )
    :effect
    (and
        (not (at ?dam_from))
        (at ?dam_to)
    )
)

(:action dam_waddle-up
    :parameters (?dam_from - dam_position ?dam_hfrom - dam_numb ?dam_to - dam_position ?dam_hto - dam_numb)
    :precondition
    (and
        (at ?dam_from)
        (dam_NEIGHBOR ?dam_from ?dam_to)
        (dam_waterline ?dam_from ?dam_hfrom)
        (dam_waterline ?dam_to ?dam_hto)
        (dam_SUCC ?dam_hto ?dam_hfrom)
    )
    :effect
    (and
        (not (at ?dam_from))
        (at ?dam_to)
    )
)

(:action dam_waddle-down
    :parameters (?dam_from - dam_position ?dam_hfrom - dam_numb ?dam_to - dam_position ?dam_hto - dam_numb)
    :precondition
    (and
        (at ?dam_from)
        (dam_NEIGHBOR ?dam_from ?dam_to)
        (dam_waterline ?dam_from ?dam_hfrom)
        (dam_waterline ?dam_to ?dam_hto)
        (dam_SUCC ?dam_hfrom ?dam_hto)
    )
    :effect
    (and
        (not (at ?dam_from))
        (at ?dam_to)
    )
)

(:action dam_place-log
    :parameters (?dam_rpos - dam_position ?dam_bpos - dam_position ?dam_hbefore - dam_numb ?dam_hafter - dam_numb)
    :precondition
    (and
        (at ?dam_rpos)
        (dam_NEIGHBOR ?dam_rpos ?dam_bpos)
        (dam_waterline ?dam_rpos ?dam_hbefore)
        (dam_waterline ?dam_bpos ?dam_hbefore)
        (dam_SUCC ?dam_hafter ?dam_hbefore)
        (dam_has-log)
        (not (dam_IS-DEPOT ?dam_bpos))
    )
    :effect
    (and
        (not (dam_waterline ?dam_bpos ?dam_hbefore))
        (dam_waterline ?dam_bpos ?dam_hafter)
        (not (dam_has-log))
    )
)

(:action dam_pull-log
    :parameters (?dam_rpos - dam_position ?dam_bpos - dam_position ?dam_hbefore - dam_numb ?dam_hafter - dam_numb)
    :precondition
    (and
        (at ?dam_rpos)
        (dam_NEIGHBOR ?dam_rpos ?dam_bpos)
        (dam_waterline ?dam_rpos ?dam_hafter)
        (dam_waterline ?dam_bpos ?dam_hbefore)
        (dam_SUCC ?dam_hbefore ?dam_hafter)
        (not (dam_has-log))
    )
    :effect
    (and
        (not (dam_waterline ?dam_bpos ?dam_hbefore))
        (dam_waterline ?dam_bpos ?dam_hafter)
        (dam_has-log)
    )
)

(:action dam_cut-log
    :parameters (?dam_p - dam_position)
    :precondition
    (and
        (at ?dam_p)
        (not (dam_has-log))
        (dam_IS-DEPOT ?dam_p)
    )
    :effect
    (and
        (dam_has-log)
    )
)

(:action dam_discard-log
    :parameters (?dam_p - dam_position)
    :precondition
    (and
        (at ?dam_p)
        (dam_has-log)
        (dam_IS-DEPOT ?dam_p)
    )
    :effect
    (and
        (not (dam_has-log))
    )
)

)