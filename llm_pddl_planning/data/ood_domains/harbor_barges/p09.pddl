(define (problem harbor_barge-9)
(:domain harbor_barges)
(:objects
	harbor_barge1 - harbor_barge
	harbor_cranchored-atefish1 - harbor_cranchored-atefish
	harbor_cranchored-atefish2 - harbor_cranchored-atefish
	harbor_cranchored-atefish3 - harbor_cranchored-atefish
	harbor_cranchored-atefish4 - harbor_cranchored-atefish
	harbor_cranchored-atefish5 - harbor_cranchored-atefish
	harbor_cranchored-atefish6 - harbor_cranchored-atefish
	harbor_cranchored-atefish7 - harbor_cranchored-atefish
	harbor_cranchored-atefish8 - harbor_cranchored-atefish
	harbor_l1 - harbor_isle
	harbor_l2 - harbor_isle
	harbor_l3 - harbor_isle
	harbor_l4 - harbor_isle
	harbor_t0 - harbor_time
	harbor_t1 - harbor_time
	harbor_t2 - harbor_time
	harbor_t3 - harbor_time
	harbor_t4 - harbor_time
	harbor_t5 - harbor_time
	harbor_t6 - harbor_time
	harbor_t7 - harbor_time
	harbor_t8 - harbor_time
	harbor_t9 - harbor_time
	harbor_t10 - harbor_time
	harbor_t11 - harbor_time
	harbor_t12 - harbor_time
	harbor_a1 - harbor_bargearea
	harbor_a2 - harbor_bargearea
	harbor_a3 - harbor_bargearea)

(:init
	(at harbor_barge1 harbor_l3)
	(harbor_free harbor_a1 harbor_barge1)
	(harbor_free harbor_a2 harbor_barge1)
	(harbor_free harbor_a3 harbor_barge1)
	(harbor_nearer-channel harbor_a1 harbor_a2)
	(harbor_nearer-channel harbor_a1 harbor_a3)
	(harbor_nearer-channel harbor_a2 harbor_a3)
	(at harbor_cranchored-atefish1 harbor_l3)
	(at harbor_cranchored-atefish2 harbor_l3)
	(at harbor_cranchored-atefish3 harbor_l3)
	(at harbor_cranchored-atefish4 harbor_l3)
	(at harbor_cranchored-atefish5 harbor_l3)
	(at harbor_cranchored-atefish6 harbor_l3)
	(at harbor_cranchored-atefish7 harbor_l1)
	(at harbor_cranchored-atefish8 harbor_l1)
	(harbor_connected harbor_l1 harbor_l2)
	(harbor_connected harbor_l1 harbor_l3)
	(harbor_connected harbor_l1 harbor_l4)
	(harbor_connected harbor_l2 harbor_l1)
	(harbor_connected harbor_l2 harbor_l3)
	(harbor_connected harbor_l2 harbor_l4)
	(harbor_connected harbor_l3 harbor_l1)
	(harbor_connected harbor_l3 harbor_l2)
	(harbor_connected harbor_l3 harbor_l4)
	(harbor_connected harbor_l4 harbor_l1)
	(harbor_connected harbor_l4 harbor_l2)
	(harbor_connected harbor_l4 harbor_l3)
	(harbor_time-now harbor_t0)
	(harbor_le harbor_t1 harbor_t1)
	(harbor_le harbor_t1 harbor_t2)
	(harbor_le harbor_t1 harbor_t3)
	(harbor_le harbor_t1 harbor_t4)
	(harbor_le harbor_t1 harbor_t5)
	(harbor_le harbor_t1 harbor_t6)
	(harbor_le harbor_t1 harbor_t7)
	(harbor_le harbor_t1 harbor_t8)
	(harbor_le harbor_t1 harbor_t9)
	(harbor_le harbor_t1 harbor_t10)
	(harbor_le harbor_t1 harbor_t11)
	(harbor_le harbor_t1 harbor_t12)
	(harbor_le harbor_t2 harbor_t2)
	(harbor_le harbor_t2 harbor_t3)
	(harbor_le harbor_t2 harbor_t4)
	(harbor_le harbor_t2 harbor_t5)
	(harbor_le harbor_t2 harbor_t6)
	(harbor_le harbor_t2 harbor_t7)
	(harbor_le harbor_t2 harbor_t8)
	(harbor_le harbor_t2 harbor_t9)
	(harbor_le harbor_t2 harbor_t10)
	(harbor_le harbor_t2 harbor_t11)
	(harbor_le harbor_t2 harbor_t12)
	(harbor_le harbor_t3 harbor_t3)
	(harbor_le harbor_t3 harbor_t4)
	(harbor_le harbor_t3 harbor_t5)
	(harbor_le harbor_t3 harbor_t6)
	(harbor_le harbor_t3 harbor_t7)
	(harbor_le harbor_t3 harbor_t8)
	(harbor_le harbor_t3 harbor_t9)
	(harbor_le harbor_t3 harbor_t10)
	(harbor_le harbor_t3 harbor_t11)
	(harbor_le harbor_t3 harbor_t12)
	(harbor_le harbor_t4 harbor_t4)
	(harbor_le harbor_t4 harbor_t5)
	(harbor_le harbor_t4 harbor_t6)
	(harbor_le harbor_t4 harbor_t7)
	(harbor_le harbor_t4 harbor_t8)
	(harbor_le harbor_t4 harbor_t9)
	(harbor_le harbor_t4 harbor_t10)
	(harbor_le harbor_t4 harbor_t11)
	(harbor_le harbor_t4 harbor_t12)
	(harbor_le harbor_t5 harbor_t5)
	(harbor_le harbor_t5 harbor_t6)
	(harbor_le harbor_t5 harbor_t7)
	(harbor_le harbor_t5 harbor_t8)
	(harbor_le harbor_t5 harbor_t9)
	(harbor_le harbor_t5 harbor_t10)
	(harbor_le harbor_t5 harbor_t11)
	(harbor_le harbor_t5 harbor_t12)
	(harbor_le harbor_t6 harbor_t6)
	(harbor_le harbor_t6 harbor_t7)
	(harbor_le harbor_t6 harbor_t8)
	(harbor_le harbor_t6 harbor_t9)
	(harbor_le harbor_t6 harbor_t10)
	(harbor_le harbor_t6 harbor_t11)
	(harbor_le harbor_t6 harbor_t12)
	(harbor_le harbor_t7 harbor_t7)
	(harbor_le harbor_t7 harbor_t8)
	(harbor_le harbor_t7 harbor_t9)
	(harbor_le harbor_t7 harbor_t10)
	(harbor_le harbor_t7 harbor_t11)
	(harbor_le harbor_t7 harbor_t12)
	(harbor_le harbor_t8 harbor_t8)
	(harbor_le harbor_t8 harbor_t9)
	(harbor_le harbor_t8 harbor_t10)
	(harbor_le harbor_t8 harbor_t11)
	(harbor_le harbor_t8 harbor_t12)
	(harbor_le harbor_t9 harbor_t9)
	(harbor_le harbor_t9 harbor_t10)
	(harbor_le harbor_t9 harbor_t11)
	(harbor_le harbor_t9 harbor_t12)
	(harbor_le harbor_t10 harbor_t10)
	(harbor_le harbor_t10 harbor_t11)
	(harbor_le harbor_t10 harbor_t12)
	(harbor_le harbor_t11 harbor_t11)
	(harbor_le harbor_t11 harbor_t12)
	(harbor_le harbor_t12 harbor_t12)
	(harbor_next harbor_t0 harbor_t1)
	(harbor_next harbor_t1 harbor_t2)
	(harbor_next harbor_t2 harbor_t3)
	(harbor_next harbor_t3 harbor_t4)
	(harbor_next harbor_t4 harbor_t5)
	(harbor_next harbor_t5 harbor_t6)
	(harbor_next harbor_t6 harbor_t7)
	(harbor_next harbor_t7 harbor_t8)
	(harbor_next harbor_t8 harbor_t9)
	(harbor_next harbor_t9 harbor_t10)
	(harbor_next harbor_t10 harbor_t11)
	(harbor_next harbor_t11 harbor_t12))

(:goal (and 
	(harbor_land-canchored-atched harbor_cranchored-atefish1 harbor_l2 harbor_t4)
	(harbor_land-canchored-atched harbor_cranchored-atefish2 harbor_l2 harbor_t4)
	(harbor_land-canchored-atched harbor_cranchored-atefish3 harbor_l2 harbor_t4)
	(harbor_land-canchored-atched harbor_cranchored-atefish4 harbor_l1 harbor_t8)
	(harbor_anchored-at-destin-holdanchored-ation harbor_cranchored-atefish5 harbor_l1)
	(harbor_land-canchored-atched harbor_cranchored-atefish6 harbor_l1 harbor_t8)
	(harbor_land-canchored-atched harbor_cranchored-atefish7 harbor_l3 harbor_t12)
	(harbor_land-canchored-atched harbor_cranchored-atefish8 harbor_l2 harbor_t12)))



)
