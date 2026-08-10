(define (problem problem_agent_canonical_C2_S11_E0) (:domain agent_canonical)
  (:objects 
	c1  - coord
	a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10  - agent
)
  (:init
	(plus_one c0 c1) 


	(at_robot a1 outC outC outC outA)
	(at_robot a2 outC outC outC outA)
	(at_robot a3 outC outC outC outA)
	(at_robot a4 outC outC outC outA)
	(at_robot a5 outC outC outC outA)
	(at_robot a6 outC outC outC outA)
	(at_robot a7 outC outC outC outA)
	(at_robot a8 outC outC outC outA)
	(at_robot a9 outC outC outC outA)
	(at_robot a10 outC outC outC outA)
	(at_robot a0 c0 c1 c0 ang0)
	(dyn_at c0 c1 c0)
	(dyn_at c1 c1 c0)
	(dyn_at c2 c1 c0)
	(dyn_at c3 c1 c0)
	(supported c0 c1 c0)
	(supported c1 c1 c0)
	(supported c2 c1 c0)
	(supported c3 c1 c0)
	(at_aperture c0 c1 c1 ang0)
)
(:goal (and
	(not (dyn_at c1 c1 c0))
	(or
		(dyn_at c0 c1 c0)
		(dyn_at c1 c0 c0)
		(dyn_at c1 c1 c1)
	)
))
)
