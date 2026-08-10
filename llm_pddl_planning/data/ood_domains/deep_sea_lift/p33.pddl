(define (problem mixed-sub_f14-sub_p7-u0-v0-g0-a0-n0-A0-B0-N0-F0-r3)
   (:domain deep_sea_lift)
   (:objects sub_p0 sub_p1 sub_p2 sub_p3 sub_p4 sub_p5 sub_p6 
             sub_f0 sub_f1 sub_f2 sub_f3 sub_f4 sub_f5 sub_f6 sub_f7 sub_f8 sub_f9 
             sub_f10 sub_f11 sub_f12 sub_f13 )


(:init
(sub_diver sub_p0)
(sub_diver sub_p1)
(sub_diver sub_p2)
(sub_diver sub_p3)
(sub_diver sub_p4)
(sub_diver sub_p5)
(sub_diver sub_p6)
(sub_depth sub_f0)
(sub_depth sub_f1)
(sub_depth sub_f2)
(sub_depth sub_f3)
(sub_depth sub_f4)
(sub_depth sub_f5)
(sub_depth sub_f6)
(sub_depth sub_f7)
(sub_depth sub_f8)
(sub_depth sub_f9)
(sub_depth sub_f10)
(sub_depth sub_f11)
(sub_depth sub_f12)
(sub_depth sub_f13)

(sub_above sub_f0 sub_f1)
(sub_above sub_f0 sub_f2)
(sub_above sub_f0 sub_f3)
(sub_above sub_f0 sub_f4)
(sub_above sub_f0 sub_f5)
(sub_above sub_f0 sub_f6)
(sub_above sub_f0 sub_f7)
(sub_above sub_f0 sub_f8)
(sub_above sub_f0 sub_f9)
(sub_above sub_f0 sub_f10)
(sub_above sub_f0 sub_f11)
(sub_above sub_f0 sub_f12)
(sub_above sub_f0 sub_f13)

(sub_above sub_f1 sub_f2)
(sub_above sub_f1 sub_f3)
(sub_above sub_f1 sub_f4)
(sub_above sub_f1 sub_f5)
(sub_above sub_f1 sub_f6)
(sub_above sub_f1 sub_f7)
(sub_above sub_f1 sub_f8)
(sub_above sub_f1 sub_f9)
(sub_above sub_f1 sub_f10)
(sub_above sub_f1 sub_f11)
(sub_above sub_f1 sub_f12)
(sub_above sub_f1 sub_f13)

(sub_above sub_f2 sub_f3)
(sub_above sub_f2 sub_f4)
(sub_above sub_f2 sub_f5)
(sub_above sub_f2 sub_f6)
(sub_above sub_f2 sub_f7)
(sub_above sub_f2 sub_f8)
(sub_above sub_f2 sub_f9)
(sub_above sub_f2 sub_f10)
(sub_above sub_f2 sub_f11)
(sub_above sub_f2 sub_f12)
(sub_above sub_f2 sub_f13)

(sub_above sub_f3 sub_f4)
(sub_above sub_f3 sub_f5)
(sub_above sub_f3 sub_f6)
(sub_above sub_f3 sub_f7)
(sub_above sub_f3 sub_f8)
(sub_above sub_f3 sub_f9)
(sub_above sub_f3 sub_f10)
(sub_above sub_f3 sub_f11)
(sub_above sub_f3 sub_f12)
(sub_above sub_f3 sub_f13)

(sub_above sub_f4 sub_f5)
(sub_above sub_f4 sub_f6)
(sub_above sub_f4 sub_f7)
(sub_above sub_f4 sub_f8)
(sub_above sub_f4 sub_f9)
(sub_above sub_f4 sub_f10)
(sub_above sub_f4 sub_f11)
(sub_above sub_f4 sub_f12)
(sub_above sub_f4 sub_f13)

(sub_above sub_f5 sub_f6)
(sub_above sub_f5 sub_f7)
(sub_above sub_f5 sub_f8)
(sub_above sub_f5 sub_f9)
(sub_above sub_f5 sub_f10)
(sub_above sub_f5 sub_f11)
(sub_above sub_f5 sub_f12)
(sub_above sub_f5 sub_f13)

(sub_above sub_f6 sub_f7)
(sub_above sub_f6 sub_f8)
(sub_above sub_f6 sub_f9)
(sub_above sub_f6 sub_f10)
(sub_above sub_f6 sub_f11)
(sub_above sub_f6 sub_f12)
(sub_above sub_f6 sub_f13)

(sub_above sub_f7 sub_f8)
(sub_above sub_f7 sub_f9)
(sub_above sub_f7 sub_f10)
(sub_above sub_f7 sub_f11)
(sub_above sub_f7 sub_f12)
(sub_above sub_f7 sub_f13)

(sub_above sub_f8 sub_f9)
(sub_above sub_f8 sub_f10)
(sub_above sub_f8 sub_f11)
(sub_above sub_f8 sub_f12)
(sub_above sub_f8 sub_f13)

(sub_above sub_f9 sub_f10)
(sub_above sub_f9 sub_f11)
(sub_above sub_f9 sub_f12)
(sub_above sub_f9 sub_f13)

(sub_above sub_f10 sub_f11)
(sub_above sub_f10 sub_f12)
(sub_above sub_f10 sub_f13)

(sub_above sub_f11 sub_f12)
(sub_above sub_f11 sub_f13)

(sub_above sub_f12 sub_f13)



(sub_launch-depth sub_p0 sub_f7)
(sub_target-depth sub_p0 sub_f5)

(sub_launch-depth sub_p1 sub_f0)
(sub_target-depth sub_p1 sub_f13)

(sub_launch-depth sub_p2 sub_f9)
(sub_target-depth sub_p2 sub_f6)

(sub_launch-depth sub_p3 sub_f7)
(sub_target-depth sub_p3 sub_f2)

(sub_launch-depth sub_p4 sub_f13)
(sub_target-depth sub_p4 sub_f12)

(sub_launch-depth sub_p5 sub_f5)
(sub_target-depth sub_p5 sub_f12)

(sub_launch-depth sub_p6 sub_f0)
(sub_target-depth sub_p6 sub_f8)






(sub_submersible-at sub_f0)
)


(:goal (and 
(sub_rescued sub_p0)
(sub_rescued sub_p1)
(sub_rescued sub_p2)
(sub_rescued sub_p3)
(sub_rescued sub_p4)
(sub_rescued sub_p5)
(sub_rescued sub_p6)
))
)


