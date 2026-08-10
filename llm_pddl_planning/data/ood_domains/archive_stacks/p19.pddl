

(define (problem lib_BW-rand-12)
(:domain archive_stacks)
(:objects lib_b1 lib_b2 lib_b3 lib_b4 lib_b5 lib_b6 lib_b7 lib_b8 lib_b9 lib_b10 lib_b11 lib_b12 )
(:init
(lib_arm-empty)
(lib_rests-lib_rests-on-shelf lib_b1)
(lib_rests-on lib_b2 lib_b5)
(lib_rests-on lib_b3 lib_b8)
(lib_rests-on lib_b4 lib_b12)
(lib_rests-on lib_b5 lib_b7)
(lib_rests-on lib_b6 lib_b1)
(lib_rests-on lib_b7 lib_b10)
(lib_rests-lib_rests-on-shelf lib_b8)
(lib_rests-lib_rests-on-shelf lib_b9)
(lib_rests-on lib_b10 lib_b11)
(lib_rests-lib_rests-on-shelf lib_b11)
(lib_rests-on lib_b12 lib_b9)
(lib_uncovered lib_b2)
(lib_uncovered lib_b3)
(lib_uncovered lib_b4)
(lib_uncovered lib_b6)
)
(:goal
(and
(lib_rests-on lib_b5 lib_b10)
(lib_rests-on lib_b6 lib_b12)
(lib_rests-on lib_b7 lib_b4)
(lib_rests-on lib_b8 lib_b3)
(lib_rests-on lib_b9 lib_b2)
(lib_rests-on lib_b10 lib_b8)
(lib_rests-on lib_b11 lib_b7)
(lib_rests-on lib_b12 lib_b11))
)
)


