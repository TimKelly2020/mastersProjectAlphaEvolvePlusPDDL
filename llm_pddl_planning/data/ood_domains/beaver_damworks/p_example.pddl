(define (problem dam_prob)
(:domain beaver_damworks)
; dam_Initial dam_state:
;  0   0  dam_R0D
;  0   0   0
;  0   0   0
; Goal dam_state:
;  0   0   0
;  0   1   0
;  0   0   0
; dam_Maximal dam_waterline: 1
(:objects
    dam_n0 - dam_numb
    dam_n1 - dam_numb
    dam_pos-0-0 - dam_position
    dam_pos-0-1 - dam_position
    dam_pos-0-2 - dam_position
    dam_pos-1-0 - dam_position
    dam_pos-1-1 - dam_position
    dam_pos-1-2 - dam_position
    dam_pos-2-0 - dam_position
    dam_pos-2-1 - dam_position
    dam_pos-2-2 - dam_position
)
(:init
    (dam_waterline dam_pos-0-0 dam_n0)
    (dam_waterline dam_pos-0-1 dam_n0)
    (dam_waterline dam_pos-0-2 dam_n0)
    (dam_waterline dam_pos-1-0 dam_n0)
    (dam_waterline dam_pos-1-1 dam_n0)
    (dam_waterline dam_pos-1-2 dam_n0)
    (dam_waterline dam_pos-2-0 dam_n0)
    (dam_waterline dam_pos-2-1 dam_n0)
    (dam_waterline dam_pos-2-2 dam_n0)
    (at dam_pos-2-0)
    (dam_SUCC dam_n1 dam_n0)
    (dam_NEIGHBOR dam_pos-0-0 dam_pos-1-0)
    (dam_NEIGHBOR dam_pos-0-0 dam_pos-0-1)
    (dam_NEIGHBOR dam_pos-0-1 dam_pos-1-1)
    (dam_NEIGHBOR dam_pos-0-1 dam_pos-0-0)
    (dam_NEIGHBOR dam_pos-0-1 dam_pos-0-2)
    (dam_NEIGHBOR dam_pos-0-2 dam_pos-1-2)
    (dam_NEIGHBOR dam_pos-0-2 dam_pos-0-1)
    (dam_NEIGHBOR dam_pos-1-0 dam_pos-0-0)
    (dam_NEIGHBOR dam_pos-1-0 dam_pos-2-0)
    (dam_NEIGHBOR dam_pos-1-0 dam_pos-1-1)
    (dam_NEIGHBOR dam_pos-1-1 dam_pos-0-1)
    (dam_NEIGHBOR dam_pos-1-1 dam_pos-2-1)
    (dam_NEIGHBOR dam_pos-1-1 dam_pos-1-0)
    (dam_NEIGHBOR dam_pos-1-1 dam_pos-1-2)
    (dam_NEIGHBOR dam_pos-1-2 dam_pos-0-2)
    (dam_NEIGHBOR dam_pos-1-2 dam_pos-2-2)
    (dam_NEIGHBOR dam_pos-1-2 dam_pos-1-1)
    (dam_NEIGHBOR dam_pos-2-0 dam_pos-1-0)
    (dam_NEIGHBOR dam_pos-2-0 dam_pos-2-1)
    (dam_NEIGHBOR dam_pos-2-1 dam_pos-1-1)
    (dam_NEIGHBOR dam_pos-2-1 dam_pos-2-0)
    (dam_NEIGHBOR dam_pos-2-1 dam_pos-2-2)
    (dam_NEIGHBOR dam_pos-2-2 dam_pos-1-2)
    (dam_NEIGHBOR dam_pos-2-2 dam_pos-2-1)
    (dam_IS-DEPOT dam_pos-2-0)
)
(:goal
(and
    (dam_waterline dam_pos-0-0 dam_n0)
    (dam_waterline dam_pos-0-1 dam_n0)
    (dam_waterline dam_pos-0-2 dam_n0)
    (dam_waterline dam_pos-1-0 dam_n0)
    (dam_waterline dam_pos-1-1 dam_n1)
    (dam_waterline dam_pos-1-2 dam_n0)
    (dam_waterline dam_pos-2-0 dam_n0)
    (dam_waterline dam_pos-2-1 dam_n0)
    (dam_waterline dam_pos-2-2 dam_n0)
    (not (dam_has-log))
)
)
)