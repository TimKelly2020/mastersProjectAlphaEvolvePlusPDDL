


(define (problem mixed-sub_f2-sub_p1-u0-v0-g0-a0-n0-A0-B0-N0-F0-r2)
   (:domain deep_sea_lift)
   (:objects sub_p0 
             sub_f0 sub_f1 )


(:init
(sub_diver sub_p0)
(sub_depth sub_f0)
(sub_depth sub_f1)
(sub_above sub_f0 sub_f1)



(sub_launch-depth sub_p0 sub_f1)
(sub_target-depth sub_p0 sub_f0)






(sub_submersible-at sub_f0)
)


(:goal (and 
(sub_rescued sub_p0)
))
)


