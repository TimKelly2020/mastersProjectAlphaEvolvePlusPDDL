(define (problem problem_canonical_C6_S3_E1) (:domain canonical)
  (:objects 
	c1 c2 c3 c4 c5  - coord
	s0 s1 s2  - countable
)
  (:init
	(is_outside s2)(robot_less s1 s0) (robot_less s2 s1) 
(plus_one c0 c1) (plus_one c1 c2) (plus_one c2 c3) (plus_one c3 c4) (plus_one c4 c5) 
(plus_three c0 c3) (plus_three c1 c4) (plus_three c2 c5) 
(plus_four c0 c4) (plus_four c1 c5) 
	(at_robot c0 c3 c0 ang0)
	(dyn_at c0 c3 c0)
	(dyn_at c1 c3 c0)
	(dyn_at c2 c3 c0)
	(dyn_at c3 c3 c0)
	(supported c0 c3 c0)
	(supported c1 c3 c0)
	(supported c2 c3 c0)
	(supported c3 c3 c0)
	(at_aperture c0 c3 c1 ang0)
)
(:goal (and
	(not (dyn_at c4 c4 c2))
	(or
		(dyn_at c3 c4 c2)
		(dyn_at c5 c4 c2)
		(dyn_at c4 c3 c2)
		(dyn_at c4 c5 c2)
		(dyn_at c4 c4 c1)
		(dyn_at c4 c4 c3)
	)
))
)
