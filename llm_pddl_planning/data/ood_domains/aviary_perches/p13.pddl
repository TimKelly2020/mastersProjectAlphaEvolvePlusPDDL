(define   (problem aviary_roosting)
  (:domain aviary_perches)
  (:objects
     aviary_bird_00  aviary_bird_01  aviary_bird_02  aviary_bird_03  aviary_bird_04  aviary_bird_05  aviary_bird_06  aviary_bird_07  aviary_bird_08  aviary_bird_09  aviary_bird_10  aviary_bird_11  aviary_bird_12  aviary_bird_13  aviary_bird_14  aviary_bird_15  aviary_bird_16  aviary_bird_17 - aviary_bird
     aviary_perch_0 aviary_perch_1 aviary_perch_2 aviary_perch_3 aviary_perch_4 aviary_perch_5 aviary_perch_6 aviary_perch_7 aviary_perch_8 aviary_perch_9 - aviary_perch
  )
  (:init
    (= (aviary_total-cost) 0)
    (aviary_at-perch aviary_bird_02)
    (aviary_at-perch-num aviary_bird_02 aviary_perch_0)
    (aviary_behind-tail-bird aviary_bird_15 aviary_bird_02)
    (aviary_bird-clear aviary_bird_15)
    (aviary_at-perch aviary_bird_01)
    (aviary_at-perch-num aviary_bird_01 aviary_perch_1)
    (aviary_behind-tail-bird aviary_bird_06 aviary_bird_01)
    (aviary_bird-clear aviary_bird_06)
    (aviary_at-perch aviary_bird_03)
    (aviary_at-perch-num aviary_bird_03 aviary_perch_2)
    (aviary_behind-tail-bird aviary_bird_13 aviary_bird_03)
    (aviary_bird-clear aviary_bird_13)
    (aviary_at-perch aviary_bird_00)
    (aviary_at-perch-num aviary_bird_00 aviary_perch_3)
    (aviary_behind-tail-bird aviary_bird_05 aviary_bird_00)
    (aviary_bird-clear aviary_bird_05)
    (aviary_at-perch aviary_bird_09)
    (aviary_at-perch-num aviary_bird_09 aviary_perch_4)
    (aviary_behind-tail-bird aviary_bird_07 aviary_bird_09)
    (aviary_bird-clear aviary_bird_07)
    (aviary_at-perch aviary_bird_10)
    (aviary_at-perch-num aviary_bird_10 aviary_perch_5)
    (aviary_behind-tail-bird aviary_bird_04 aviary_bird_10)
    (aviary_bird-clear aviary_bird_04)
    (aviary_at-perch aviary_bird_17)
    (aviary_at-perch-num aviary_bird_17 aviary_perch_6)
    (aviary_behind-tail-bird aviary_bird_11 aviary_bird_17)
    (aviary_bird-clear aviary_bird_11)
    (aviary_at-perch aviary_bird_16)
    (aviary_at-perch-num aviary_bird_16 aviary_perch_7)
    (aviary_behind-tail-bird aviary_bird_12 aviary_bird_16)
    (aviary_bird-clear aviary_bird_12)
    (aviary_at-perch aviary_bird_14)
    (aviary_at-perch-num aviary_bird_14 aviary_perch_8)
    (aviary_bird-clear aviary_bird_14)
    (aviary_at-perch aviary_bird_08)
    (aviary_at-perch-num aviary_bird_08 aviary_perch_9)
    (aviary_bird-clear aviary_bird_08)
  )
  (:goal
    (and
      (aviary_at-perch-num aviary_bird_00 aviary_perch_0)
      (aviary_behind-tail-bird aviary_bird_10 aviary_bird_00)
      (aviary_at-perch-num aviary_bird_01 aviary_perch_1)
      (aviary_behind-tail-bird aviary_bird_11 aviary_bird_01)
      (aviary_at-perch-num aviary_bird_02 aviary_perch_2)
      (aviary_behind-tail-bird aviary_bird_12 aviary_bird_02)
      (aviary_at-perch-num aviary_bird_03 aviary_perch_3)
      (aviary_behind-tail-bird aviary_bird_13 aviary_bird_03)
      (aviary_at-perch-num aviary_bird_04 aviary_perch_4)
      (aviary_behind-tail-bird aviary_bird_14 aviary_bird_04)
      (aviary_at-perch-num aviary_bird_05 aviary_perch_5)
      (aviary_behind-tail-bird aviary_bird_15 aviary_bird_05)
      (aviary_at-perch-num aviary_bird_06 aviary_perch_6)
      (aviary_behind-tail-bird aviary_bird_16 aviary_bird_06)
      (aviary_at-perch-num aviary_bird_07 aviary_perch_7)
      (aviary_behind-tail-bird aviary_bird_17 aviary_bird_07)
      (aviary_at-perch-num aviary_bird_08 aviary_perch_8)
      (aviary_at-perch-num aviary_bird_09 aviary_perch_9)
    )
  )
(:metric minimize (aviary_total-cost))
)
; =========== INIT =========== 
;  aviary_perch_0: aviary_bird_02 aviary_bird_15 
;  aviary_perch_1: aviary_bird_01 aviary_bird_06 
;  aviary_perch_2: aviary_bird_03 aviary_bird_13 
;  aviary_perch_3: aviary_bird_00 aviary_bird_05 
;  aviary_perch_4: aviary_bird_09 aviary_bird_07 
;  aviary_perch_5: aviary_bird_10 aviary_bird_04 
;  aviary_perch_6: aviary_bird_17 aviary_bird_11 
;  aviary_perch_7: aviary_bird_16 aviary_bird_12 
;  aviary_perch_8: aviary_bird_14 
;  aviary_perch_9: aviary_bird_08 
; ========== /INIT =========== 

; =========== GOAL =========== 
;  aviary_perch_0: aviary_bird_00 aviary_bird_10 
;  aviary_perch_1: aviary_bird_01 aviary_bird_11 
;  aviary_perch_2: aviary_bird_02 aviary_bird_12 
;  aviary_perch_3: aviary_bird_03 aviary_bird_13 
;  aviary_perch_4: aviary_bird_04 aviary_bird_14 
;  aviary_perch_5: aviary_bird_05 aviary_bird_15 
;  aviary_perch_6: aviary_bird_06 aviary_bird_16 
;  aviary_perch_7: aviary_bird_07 aviary_bird_17 
;  aviary_perch_8: aviary_bird_08 
;  aviary_perch_9: aviary_bird_09 
; =========== /GOAL =========== 
