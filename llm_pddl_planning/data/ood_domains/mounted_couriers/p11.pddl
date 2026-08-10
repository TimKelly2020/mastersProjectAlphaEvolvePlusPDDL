(define (problem cour_DLOG-2-3-6)
	(:domain mounted_couriers)
	(:objects
	cour_rider1
	cour_rider2
	cour_beast1
	cour_beast2
	cour_beast3
	cour_scroll1
	cour_scroll2
	cour_scroll3
	cour_scroll4
	cour_scroll5
	cour_scroll6
	cour_s0
	cour_s1
	cour_s2
	cour_s3
	cour_s4
	cour_s5
	cour_s6
	cour_p0-3
	cour_p1-0
	cour_p1-5
	cour_p2-3
	cour_p2-6
	cour_p3-4
	cour_p4-0
	cour_p4-1
	cour_p4-2
	cour_p5-0
	cour_p6-3
	)
	(:init
	(at cour_rider1 cour_s6)
	(cour_DRIVER cour_rider1)
	(at cour_rider2 cour_s0)
	(cour_DRIVER cour_rider2)
	(at cour_beast1 cour_s0)
	(cour_empty cour_beast1)
	(cour_TRUCK cour_beast1)
	(at cour_beast2 cour_s2)
	(cour_empty cour_beast2)
	(cour_TRUCK cour_beast2)
	(at cour_beast3 cour_s2)
	(cour_empty cour_beast3)
	(cour_TRUCK cour_beast3)
	(at cour_scroll1 cour_s6)
	(cour_OBJ cour_scroll1)
	(at cour_scroll2 cour_s2)
	(cour_OBJ cour_scroll2)
	(at cour_scroll3 cour_s3)
	(cour_OBJ cour_scroll3)
	(at cour_scroll4 cour_s0)
	(cour_OBJ cour_scroll4)
	(at cour_scroll5 cour_s5)
	(cour_OBJ cour_scroll5)
	(at cour_scroll6 cour_s5)
	(cour_OBJ cour_scroll6)
	(cour_LOCATION cour_s0)
	(cour_LOCATION cour_s1)
	(cour_LOCATION cour_s2)
	(cour_LOCATION cour_s3)
	(cour_LOCATION cour_s4)
	(cour_LOCATION cour_s5)
	(cour_LOCATION cour_s6)
	(cour_LOCATION cour_p0-3)
	(cour_LOCATION cour_p1-0)
	(cour_LOCATION cour_p1-5)
	(cour_LOCATION cour_p2-3)
	(cour_LOCATION cour_p2-6)
	(cour_LOCATION cour_p3-4)
	(cour_LOCATION cour_p4-0)
	(cour_LOCATION cour_p4-1)
	(cour_LOCATION cour_p4-2)
	(cour_LOCATION cour_p5-0)
	(cour_LOCATION cour_p6-3)
	(cour_trail cour_s0 cour_p0-3)
	(cour_trail cour_p0-3 cour_s0)
	(cour_trail cour_s3 cour_p0-3)
	(cour_trail cour_p0-3 cour_s3)
	(cour_trail cour_s1 cour_p1-0)
	(cour_trail cour_p1-0 cour_s1)
	(cour_trail cour_s0 cour_p1-0)
	(cour_trail cour_p1-0 cour_s0)
	(cour_trail cour_s1 cour_p1-5)
	(cour_trail cour_p1-5 cour_s1)
	(cour_trail cour_s5 cour_p1-5)
	(cour_trail cour_p1-5 cour_s5)
	(cour_trail cour_s2 cour_p2-3)
	(cour_trail cour_p2-3 cour_s2)
	(cour_trail cour_s3 cour_p2-3)
	(cour_trail cour_p2-3 cour_s3)
	(cour_trail cour_s2 cour_p2-6)
	(cour_trail cour_p2-6 cour_s2)
	(cour_trail cour_s6 cour_p2-6)
	(cour_trail cour_p2-6 cour_s6)
	(cour_trail cour_s3 cour_p3-4)
	(cour_trail cour_p3-4 cour_s3)
	(cour_trail cour_s4 cour_p3-4)
	(cour_trail cour_p3-4 cour_s4)
	(cour_trail cour_s4 cour_p4-0)
	(cour_trail cour_p4-0 cour_s4)
	(cour_trail cour_s0 cour_p4-0)
	(cour_trail cour_p4-0 cour_s0)
	(cour_trail cour_s4 cour_p4-1)
	(cour_trail cour_p4-1 cour_s4)
	(cour_trail cour_s1 cour_p4-1)
	(cour_trail cour_p4-1 cour_s1)
	(cour_trail cour_s4 cour_p4-2)
	(cour_trail cour_p4-2 cour_s4)
	(cour_trail cour_s2 cour_p4-2)
	(cour_trail cour_p4-2 cour_s2)
	(cour_trail cour_s5 cour_p5-0)
	(cour_trail cour_p5-0 cour_s5)
	(cour_trail cour_s0 cour_p5-0)
	(cour_trail cour_p5-0 cour_s0)
	(cour_trail cour_s6 cour_p6-3)
	(cour_trail cour_p6-3 cour_s6)
	(cour_trail cour_s3 cour_p6-3)
	(cour_trail cour_p6-3 cour_s3)
	(cour_road cour_s0 cour_s2)
	(cour_road cour_s2 cour_s0)
	(cour_road cour_s0 cour_s5)
	(cour_road cour_s5 cour_s0)
	(cour_road cour_s1 cour_s0)
	(cour_road cour_s0 cour_s1)
	(cour_road cour_s1 cour_s3)
	(cour_road cour_s3 cour_s1)
	(cour_road cour_s1 cour_s4)
	(cour_road cour_s4 cour_s1)
	(cour_road cour_s1 cour_s6)
	(cour_road cour_s6 cour_s1)
	(cour_road cour_s2 cour_s1)
	(cour_road cour_s1 cour_s2)
	(cour_road cour_s2 cour_s4)
	(cour_road cour_s4 cour_s2)
	(cour_road cour_s3 cour_s6)
	(cour_road cour_s6 cour_s3)
	(cour_road cour_s4 cour_s0)
	(cour_road cour_s0 cour_s4)
	(cour_road cour_s5 cour_s1)
	(cour_road cour_s1 cour_s5)
	(cour_road cour_s5 cour_s2)
	(cour_road cour_s2 cour_s5)
	(cour_road cour_s6 cour_s0)
	(cour_road cour_s0 cour_s6)
	(cour_road cour_s6 cour_s2)
	(cour_road cour_s2 cour_s6)
	(cour_road cour_s6 cour_s4)
	(cour_road cour_s4 cour_s6)
	(cour_road cour_s6 cour_s5)
	(cour_road cour_s5 cour_s6)
)
	(:goal (and
	(at cour_rider2 cour_s4)
	(at cour_beast2 cour_s4)
	(at cour_scroll1 cour_s6)
	(at cour_scroll2 cour_s3)
	(at cour_scroll3 cour_s4)
	(at cour_scroll4 cour_s6)
	(at cour_scroll5 cour_s1)
	))


)
