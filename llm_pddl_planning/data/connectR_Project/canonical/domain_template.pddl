(define (domain agent_canonical)
  (:requirements :typing :equality :disjunctive-preconditions)
  (:types coord - object angle - object countable - object agent - object)
  (:constants ang0 ang90 ang450 outA - angle 
 c0 outC - coord)
  (:predicates)
  (:action insert
    :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?p1 ?p2 ?p3 ?end_pos1 - coord)
    :precondition  ()
    :effect  ()
  )
  (:action traverse_supported_plusX
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?un_z1 - coord)
	  :precondition  ()
	 :effect  ()
  )
  (:action traverse_supported_minusX
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?un_z1 - coord)
	  :precondition  ()
	 :effect  ()
  )
  
	(:action traverse_supported_plusY
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?un_z1 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action traverse_supported_plusZ
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?un_z1 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action traverse_supported_minusZ
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?un_z1 - coord)
	  :precondition  ()
	 :effect  ()
)



	(:action traverse_supported_minusY
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?un_z1 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action traverse_hanging_plusX
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?un_z1 - coord)
	  :precondition  ()
	 :effect  ()
)
	(:action traverse_hanging_minusX
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?un_z1 - coord)
	  :precondition  ()
	 :effect  ()
)
	(:action traverse_hanging_plusY
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?un_z1 - coord)
	  :precondition  ()
	 :effect  ()
)
	(:action traverse_hanging_minusY
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?un_z1 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action traverse_hanging_plusZ
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?un_z1 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action traverse_hanging_minusZ
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?un_z1 - coord)
	  :precondition  ()
	 :effect  ()
)


	(:action place_line_plusX
	  :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action place_line_minusX
	  :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action place_line_plusY
	  :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action place_line_minusY
	  :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action place_line_plusZ
	  :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action place_line_minusZ
	  :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action place_right_angle_from_plusX_to_plusY
	  :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?off_coord - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action place_right_angle_from_plusX_to_minusY
	  :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?off_coord - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action place_right_angle_from_minusX_to_plusY
	  :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?off_coord - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action place_right_angle_from_minusX_to_minusY
	  :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?off_coord - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action place_right_angle_from_plusY_to_plusX
	  :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?off_coord - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action place_right_angle_from_plusY_to_minusX
	  :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?off_coord - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action place_right_angle_from_minusY_to_plusX
	  :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?off_coord - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action place_right_angle_from_minusY_to_minusX
	  :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?off_coord - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action traverse_right_angle_from_plusX_to_plusY
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?un_z2 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action traverse_right_angle_from_plusX_to_minusY
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?un_z2 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action traverse_right_angle_from_plusY_to_plusX
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?un_z2 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action traverse_right_angle_from_plusY_to_minusX
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?un_z2 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action traverse_vertical_from_plusX
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?end_pos1 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action traverse_vertical_from_plusY
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?end_pos1 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action traverse_horizontal_to_plusX
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?end_pos1 ?un_z1 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action traverse_horizontal_to_minusX
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?end_pos1 ?un_z1 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action traverse_horizontal_to_plusY
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?end_pos1 ?un_z1 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action traverse_horizontal_to_minusY
	  :parameters (?a - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?end_pos1 ?un_z1 - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action place_ceiling_to_plusX
	  :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?sup - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action place_ceiling_to_minusX
	  :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?sup - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action place_ceiling_to_plusY
	  :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?sup - coord)
	  :precondition  ()
	 :effect  ()
)

	(:action place_ceiling_to_minusY
	  :parameters (?a ?a_sup - agent ?x1 ?y1 ?z1 ?x2 ?y2 ?z2 ?p1 ?p2 ?p3 ?p4 ?p5 ?p6 ?sup - coord)
	  :precondition  ()
	 :effect  ()
  )
)
