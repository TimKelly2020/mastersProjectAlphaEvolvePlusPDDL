(define   (problem aviary_roosting)
  (:domain aviary_perches)
  (:objects
     aviary_bird_00  aviary_bird_01  aviary_bird_02  aviary_bird_03  aviary_bird_04  aviary_bird_05  aviary_bird_06  aviary_bird_07  aviary_bird_08  aviary_bird_09  aviary_bird_10  aviary_bird_11  aviary_bird_12  aviary_bird_13  aviary_bird_14  aviary_bird_15  aviary_bird_16  aviary_bird_17  aviary_bird_18  aviary_bird_19  aviary_bird_20  aviary_bird_21 - aviary_bird
     aviary_perch_00 aviary_perch_01 aviary_perch_02 aviary_perch_03 aviary_perch_04 aviary_perch_05 aviary_perch_06 aviary_perch_07 aviary_perch_08 aviary_perch_09 aviary_perch_10 aviary_perch_11 - aviary_perch
  )
  (:init
    (= (aviary_total-cost) 0)
    (aviary_at-perch aviary_bird_07)
    (aviary_at-perch-num aviary_bird_07 aviary_perch_00)
    (aviary_behind-tail-bird aviary_bird_16 aviary_bird_07)
    (aviary_bird-clear aviary_bird_16)
    (aviary_at-perch aviary_bird_12)
    (aviary_at-perch-num aviary_bird_12 aviary_perch_01)
    (aviary_behind-tail-bird aviary_bird_19 aviary_bird_12)
    (aviary_bird-clear aviary_bird_19)
    (aviary_at-perch aviary_bird_09)
    (aviary_at-perch-num aviary_bird_09 aviary_perch_02)
    (aviary_behind-tail-bird aviary_bird_18 aviary_bird_09)
    (aviary_bird-clear aviary_bird_18)
    (aviary_at-perch aviary_bird_14)
    (aviary_at-perch-num aviary_bird_14 aviary_perch_03)
    (aviary_behind-tail-bird aviary_bird_01 aviary_bird_14)
    (aviary_bird-clear aviary_bird_01)
    (aviary_at-perch aviary_bird_05)
    (aviary_at-perch-num aviary_bird_05 aviary_perch_04)
    (aviary_behind-tail-bird aviary_bird_11 aviary_bird_05)
    (aviary_bird-clear aviary_bird_11)
    (aviary_at-perch aviary_bird_00)
    (aviary_at-perch-num aviary_bird_00 aviary_perch_05)
    (aviary_behind-tail-bird aviary_bird_03 aviary_bird_00)
    (aviary_bird-clear aviary_bird_03)
    (aviary_at-perch aviary_bird_17)
    (aviary_at-perch-num aviary_bird_17 aviary_perch_06)
    (aviary_behind-tail-bird aviary_bird_04 aviary_bird_17)
    (aviary_bird-clear aviary_bird_04)
    (aviary_at-perch aviary_bird_15)
    (aviary_at-perch-num aviary_bird_15 aviary_perch_07)
    (aviary_behind-tail-bird aviary_bird_10 aviary_bird_15)
    (aviary_bird-clear aviary_bird_10)
    (aviary_at-perch aviary_bird_06)
    (aviary_at-perch-num aviary_bird_06 aviary_perch_08)
    (aviary_behind-tail-bird aviary_bird_20 aviary_bird_06)
    (aviary_bird-clear aviary_bird_20)
    (aviary_at-perch aviary_bird_21)
    (aviary_at-perch-num aviary_bird_21 aviary_perch_09)
    (aviary_behind-tail-bird aviary_bird_02 aviary_bird_21)
    (aviary_bird-clear aviary_bird_02)
    (aviary_at-perch aviary_bird_08)
    (aviary_at-perch-num aviary_bird_08 aviary_perch_10)
    (aviary_bird-clear aviary_bird_08)
    (aviary_at-perch aviary_bird_13)
    (aviary_at-perch-num aviary_bird_13 aviary_perch_11)
    (aviary_bird-clear aviary_bird_13)
  )
  (:goal
    (and
      (aviary_at-perch-num aviary_bird_00 aviary_perch_00)
      (aviary_behind-tail-bird aviary_bird_12 aviary_bird_00)
      (aviary_at-perch-num aviary_bird_01 aviary_perch_01)
      (aviary_behind-tail-bird aviary_bird_13 aviary_bird_01)
      (aviary_at-perch-num aviary_bird_02 aviary_perch_02)
      (aviary_behind-tail-bird aviary_bird_14 aviary_bird_02)
      (aviary_at-perch-num aviary_bird_03 aviary_perch_03)
      (aviary_behind-tail-bird aviary_bird_15 aviary_bird_03)
      (aviary_at-perch-num aviary_bird_04 aviary_perch_04)
      (aviary_behind-tail-bird aviary_bird_16 aviary_bird_04)
      (aviary_at-perch-num aviary_bird_05 aviary_perch_05)
      (aviary_behind-tail-bird aviary_bird_17 aviary_bird_05)
      (aviary_at-perch-num aviary_bird_06 aviary_perch_06)
      (aviary_behind-tail-bird aviary_bird_18 aviary_bird_06)
      (aviary_at-perch-num aviary_bird_07 aviary_perch_07)
      (aviary_behind-tail-bird aviary_bird_19 aviary_bird_07)
      (aviary_at-perch-num aviary_bird_08 aviary_perch_08)
      (aviary_behind-tail-bird aviary_bird_20 aviary_bird_08)
      (aviary_at-perch-num aviary_bird_09 aviary_perch_09)
      (aviary_behind-tail-bird aviary_bird_21 aviary_bird_09)
      (aviary_at-perch-num aviary_bird_10 aviary_perch_10)
      (aviary_at-perch-num aviary_bird_11 aviary_perch_11)
    )
  )
(:metric minimize (aviary_total-cost))
)
; =========== INIT =========== 
;  aviary_perch_00: aviary_bird_07 aviary_bird_16 
;  aviary_perch_01: aviary_bird_12 aviary_bird_19 
;  aviary_perch_02: aviary_bird_09 aviary_bird_18 
;  aviary_perch_03: aviary_bird_14 aviary_bird_01 
;  aviary_perch_04: aviary_bird_05 aviary_bird_11 
;  aviary_perch_05: aviary_bird_00 aviary_bird_03 
;  aviary_perch_06: aviary_bird_17 aviary_bird_04 
;  aviary_perch_07: aviary_bird_15 aviary_bird_10 
;  aviary_perch_08: aviary_bird_06 aviary_bird_20 
;  aviary_perch_09: aviary_bird_21 aviary_bird_02 
;  aviary_perch_10: aviary_bird_08 
;  aviary_perch_11: aviary_bird_13 
; ========== /INIT =========== 

; =========== GOAL =========== 
;  aviary_perch_00: aviary_bird_00 aviary_bird_12 
;  aviary_perch_01: aviary_bird_01 aviary_bird_13 
;  aviary_perch_02: aviary_bird_02 aviary_bird_14 
;  aviary_perch_03: aviary_bird_03 aviary_bird_15 
;  aviary_perch_04: aviary_bird_04 aviary_bird_16 
;  aviary_perch_05: aviary_bird_05 aviary_bird_17 
;  aviary_perch_06: aviary_bird_06 aviary_bird_18 
;  aviary_perch_07: aviary_bird_07 aviary_bird_19 
;  aviary_perch_08: aviary_bird_08 aviary_bird_20 
;  aviary_perch_09: aviary_bird_09 aviary_bird_21 
;  aviary_perch_10: aviary_bird_10 
;  aviary_perch_11: aviary_bird_11 
; =========== /GOAL =========== 
