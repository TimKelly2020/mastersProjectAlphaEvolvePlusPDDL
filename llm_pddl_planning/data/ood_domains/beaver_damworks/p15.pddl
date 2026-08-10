(define (problem dam_termes-00214-0060-4x3x5-random_towers_4x3_5_3_59)
(:domain beaver_damworks)
; dam_termes-00214-0060-4x3x5-random_towers_4x3_5_3_59
; dam_Initial dam_state:
;  0   0  dam_R0D  0
;  0   0   0   0
;  0   0   0   0
; Goal dam_state:
;  0   0   0   3
;  0   0   0   0
;  5   0   0   2
; dam_Maximal dam_waterline: 5
(:objects
    dam_n0 - dam_numb
    dam_n1 - dam_numb
    dam_n2 - dam_numb
    dam_n3 - dam_numb
    dam_n4 - dam_numb
    dam_n5 - dam_numb
    dam_pos-0-0 - dam_position
    dam_pos-0-1 - dam_position
    dam_pos-0-2 - dam_position
    dam_pos-1-0 - dam_position
    dam_pos-1-1 - dam_position
    dam_pos-1-2 - dam_position
    dam_pos-2-0 - dam_position
    dam_pos-2-1 - dam_position
    dam_pos-2-2 - dam_position
    dam_pos-3-0 - dam_position
    dam_pos-3-1 - dam_position
    dam_pos-3-2 - dam_position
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
    (dam_waterline dam_pos-3-0 dam_n0)
    (dam_waterline dam_pos-3-1 dam_n0)
    (dam_waterline dam_pos-3-2 dam_n0)
    (at dam_pos-2-0)
    (dam_SUCC dam_n1 dam_n0)
    (dam_SUCC dam_n2 dam_n1)
    (dam_SUCC dam_n3 dam_n2)
    (dam_SUCC dam_n4 dam_n3)
    (dam_SUCC dam_n5 dam_n4)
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
    (dam_NEIGHBOR dam_pos-2-0 dam_pos-3-0)
    (dam_NEIGHBOR dam_pos-2-0 dam_pos-2-1)
    (dam_NEIGHBOR dam_pos-2-1 dam_pos-1-1)
    (dam_NEIGHBOR dam_pos-2-1 dam_pos-3-1)
    (dam_NEIGHBOR dam_pos-2-1 dam_pos-2-0)
    (dam_NEIGHBOR dam_pos-2-1 dam_pos-2-2)
    (dam_NEIGHBOR dam_pos-2-2 dam_pos-1-2)
    (dam_NEIGHBOR dam_pos-2-2 dam_pos-3-2)
    (dam_NEIGHBOR dam_pos-2-2 dam_pos-2-1)
    (dam_NEIGHBOR dam_pos-3-0 dam_pos-2-0)
    (dam_NEIGHBOR dam_pos-3-0 dam_pos-3-1)
    (dam_NEIGHBOR dam_pos-3-1 dam_pos-2-1)
    (dam_NEIGHBOR dam_pos-3-1 dam_pos-3-0)
    (dam_NEIGHBOR dam_pos-3-1 dam_pos-3-2)
    (dam_NEIGHBOR dam_pos-3-2 dam_pos-2-2)
    (dam_NEIGHBOR dam_pos-3-2 dam_pos-3-1)
    (dam_IS-DEPOT dam_pos-2-0)
)
(:goal
(and
    (dam_waterline dam_pos-0-0 dam_n0)
    (dam_waterline dam_pos-0-1 dam_n0)
    (dam_waterline dam_pos-0-2 dam_n5)
    (dam_waterline dam_pos-1-0 dam_n0)
    (dam_waterline dam_pos-1-1 dam_n0)
    (dam_waterline dam_pos-1-2 dam_n0)
    (dam_waterline dam_pos-2-0 dam_n0)
    (dam_waterline dam_pos-2-1 dam_n0)
    (dam_waterline dam_pos-2-2 dam_n0)
    (dam_waterline dam_pos-3-0 dam_n3)
    (dam_waterline dam_pos-3-1 dam_n0)
    (dam_waterline dam_pos-3-2 dam_n2)
    (not (dam_has-log))
)
)
)