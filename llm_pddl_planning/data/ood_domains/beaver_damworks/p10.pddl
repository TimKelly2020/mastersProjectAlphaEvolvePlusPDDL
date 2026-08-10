(define (problem dam_termes-00112-0080-5x4x4-random_towers_5x4_4_2_13)
(:domain beaver_damworks)
; dam_termes-00112-0080-5x4x4-random_towers_5x4_4_2_13
; dam_Initial dam_state:
;  0   0  dam_R0D  0   0 
;  0   0   0   0   0 
;  0   0   0   0   0 
;  0   0   0   0   0 
; Goal dam_state:
;  0   0   0   2   0 
;  0   0   0   0   0 
;  0   0   0   0   0 
;  0   0   4   0   0 
; dam_Maximal dam_waterline: 4
(:objects
    dam_n0 - dam_numb
    dam_n1 - dam_numb
    dam_n2 - dam_numb
    dam_n3 - dam_numb
    dam_n4 - dam_numb
    dam_pos-0-0 - dam_position
    dam_pos-0-1 - dam_position
    dam_pos-0-2 - dam_position
    dam_pos-0-3 - dam_position
    dam_pos-1-0 - dam_position
    dam_pos-1-1 - dam_position
    dam_pos-1-2 - dam_position
    dam_pos-1-3 - dam_position
    dam_pos-2-0 - dam_position
    dam_pos-2-1 - dam_position
    dam_pos-2-2 - dam_position
    dam_pos-2-3 - dam_position
    dam_pos-3-0 - dam_position
    dam_pos-3-1 - dam_position
    dam_pos-3-2 - dam_position
    dam_pos-3-3 - dam_position
    dam_pos-4-0 - dam_position
    dam_pos-4-1 - dam_position
    dam_pos-4-2 - dam_position
    dam_pos-4-3 - dam_position
)
(:init
    (dam_waterline dam_pos-0-0 dam_n0)
    (dam_waterline dam_pos-0-1 dam_n0)
    (dam_waterline dam_pos-0-2 dam_n0)
    (dam_waterline dam_pos-0-3 dam_n0)
    (dam_waterline dam_pos-1-0 dam_n0)
    (dam_waterline dam_pos-1-1 dam_n0)
    (dam_waterline dam_pos-1-2 dam_n0)
    (dam_waterline dam_pos-1-3 dam_n0)
    (dam_waterline dam_pos-2-0 dam_n0)
    (dam_waterline dam_pos-2-1 dam_n0)
    (dam_waterline dam_pos-2-2 dam_n0)
    (dam_waterline dam_pos-2-3 dam_n0)
    (dam_waterline dam_pos-3-0 dam_n0)
    (dam_waterline dam_pos-3-1 dam_n0)
    (dam_waterline dam_pos-3-2 dam_n0)
    (dam_waterline dam_pos-3-3 dam_n0)
    (dam_waterline dam_pos-4-0 dam_n0)
    (dam_waterline dam_pos-4-1 dam_n0)
    (dam_waterline dam_pos-4-2 dam_n0)
    (dam_waterline dam_pos-4-3 dam_n0)
    (at dam_pos-2-0)
    (dam_SUCC dam_n1 dam_n0)
    (dam_SUCC dam_n2 dam_n1)
    (dam_SUCC dam_n3 dam_n2)
    (dam_SUCC dam_n4 dam_n3)
    (dam_NEIGHBOR dam_pos-0-0 dam_pos-1-0)
    (dam_NEIGHBOR dam_pos-0-0 dam_pos-0-1)
    (dam_NEIGHBOR dam_pos-0-1 dam_pos-1-1)
    (dam_NEIGHBOR dam_pos-0-1 dam_pos-0-0)
    (dam_NEIGHBOR dam_pos-0-1 dam_pos-0-2)
    (dam_NEIGHBOR dam_pos-0-2 dam_pos-1-2)
    (dam_NEIGHBOR dam_pos-0-2 dam_pos-0-1)
    (dam_NEIGHBOR dam_pos-0-2 dam_pos-0-3)
    (dam_NEIGHBOR dam_pos-0-3 dam_pos-1-3)
    (dam_NEIGHBOR dam_pos-0-3 dam_pos-0-2)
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
    (dam_NEIGHBOR dam_pos-1-2 dam_pos-1-3)
    (dam_NEIGHBOR dam_pos-1-3 dam_pos-0-3)
    (dam_NEIGHBOR dam_pos-1-3 dam_pos-2-3)
    (dam_NEIGHBOR dam_pos-1-3 dam_pos-1-2)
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
    (dam_NEIGHBOR dam_pos-2-2 dam_pos-2-3)
    (dam_NEIGHBOR dam_pos-2-3 dam_pos-1-3)
    (dam_NEIGHBOR dam_pos-2-3 dam_pos-3-3)
    (dam_NEIGHBOR dam_pos-2-3 dam_pos-2-2)
    (dam_NEIGHBOR dam_pos-3-0 dam_pos-2-0)
    (dam_NEIGHBOR dam_pos-3-0 dam_pos-4-0)
    (dam_NEIGHBOR dam_pos-3-0 dam_pos-3-1)
    (dam_NEIGHBOR dam_pos-3-1 dam_pos-2-1)
    (dam_NEIGHBOR dam_pos-3-1 dam_pos-4-1)
    (dam_NEIGHBOR dam_pos-3-1 dam_pos-3-0)
    (dam_NEIGHBOR dam_pos-3-1 dam_pos-3-2)
    (dam_NEIGHBOR dam_pos-3-2 dam_pos-2-2)
    (dam_NEIGHBOR dam_pos-3-2 dam_pos-4-2)
    (dam_NEIGHBOR dam_pos-3-2 dam_pos-3-1)
    (dam_NEIGHBOR dam_pos-3-2 dam_pos-3-3)
    (dam_NEIGHBOR dam_pos-3-3 dam_pos-2-3)
    (dam_NEIGHBOR dam_pos-3-3 dam_pos-4-3)
    (dam_NEIGHBOR dam_pos-3-3 dam_pos-3-2)
    (dam_NEIGHBOR dam_pos-4-0 dam_pos-3-0)
    (dam_NEIGHBOR dam_pos-4-0 dam_pos-4-1)
    (dam_NEIGHBOR dam_pos-4-1 dam_pos-3-1)
    (dam_NEIGHBOR dam_pos-4-1 dam_pos-4-0)
    (dam_NEIGHBOR dam_pos-4-1 dam_pos-4-2)
    (dam_NEIGHBOR dam_pos-4-2 dam_pos-3-2)
    (dam_NEIGHBOR dam_pos-4-2 dam_pos-4-1)
    (dam_NEIGHBOR dam_pos-4-2 dam_pos-4-3)
    (dam_NEIGHBOR dam_pos-4-3 dam_pos-3-3)
    (dam_NEIGHBOR dam_pos-4-3 dam_pos-4-2)
    (dam_IS-DEPOT dam_pos-2-0)
)
(:goal (and
    (dam_waterline dam_pos-0-0 dam_n0)
    (dam_waterline dam_pos-0-1 dam_n0)
    (dam_waterline dam_pos-0-2 dam_n0)
    (dam_waterline dam_pos-0-3 dam_n0)
    (dam_waterline dam_pos-1-0 dam_n0)
    (dam_waterline dam_pos-1-1 dam_n0)
    (dam_waterline dam_pos-1-2 dam_n0)
    (dam_waterline dam_pos-1-3 dam_n0)
    (dam_waterline dam_pos-2-0 dam_n0)
    (dam_waterline dam_pos-2-1 dam_n0)
    (dam_waterline dam_pos-2-2 dam_n0)
    (dam_waterline dam_pos-2-3 dam_n4)
    (dam_waterline dam_pos-3-0 dam_n2)
    (dam_waterline dam_pos-3-1 dam_n0)
    (dam_waterline dam_pos-3-2 dam_n0)
    (dam_waterline dam_pos-3-3 dam_n0)
    (dam_waterline dam_pos-4-0 dam_n0)
    (dam_waterline dam_pos-4-1 dam_n0)
    (dam_waterline dam_pos-4-2 dam_n0)
    (dam_waterline dam_pos-4-3 dam_n0)
    (not (dam_has-log))
))
)