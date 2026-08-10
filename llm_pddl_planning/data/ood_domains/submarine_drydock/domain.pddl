(define (domain submarine_drydock)
(:predicates
	 (at ?dock_x ?dock_y) (dock_on ?dock_x ?dock_y) (dock_in ?dock_x ?dock_y) (dock_hoist-uping ?dock_x ?dock_y) (dock_available ?dock_x) (dock_vacant ?dock_x)(dock_berth ?dock_x) (dock_locatable ?dock_x) (dock_drydock ?dock_x) (dock_pier ?dock_x) (dock_submarine ?dock_x) (dock_winch ?dock_x) (dock_platform ?dock_x) (dock_rack ?dock_x) (dock_artifact ?dock_x) )
(:action dock_sail
 :parameters ( ?dock_x ?dock_y ?dock_z)
 :precondition
	(and (dock_submarine ?dock_x) (dock_berth ?dock_y) (dock_berth ?dock_z)  (at ?dock_x ?dock_y))
 :effect
	(and (at ?dock_x ?dock_z) (not (at ?dock_x ?dock_y))))

(:action dock_hoist-up
 :parameters ( ?dock_x ?dock_y ?dock_z ?dock_p)
 :precondition
	(and (dock_winch ?dock_x) (dock_artifact ?dock_y) (dock_platform ?dock_z) (dock_berth ?dock_p)  (at ?dock_x ?dock_p) (dock_available ?dock_x) (at ?dock_y ?dock_p) (dock_on ?dock_y ?dock_z) (dock_vacant ?dock_y))
 :effect
	(and (dock_hoist-uping ?dock_x ?dock_y) (dock_vacant ?dock_z) (not (at ?dock_y ?dock_p)) (not (dock_vacant ?dock_y)) (not (dock_available ?dock_x)) (not (dock_on ?dock_y ?dock_z))))

(:action dock_lower
 :parameters ( ?dock_x ?dock_y ?dock_z ?dock_p)
 :precondition
	(and (dock_winch ?dock_x) (dock_artifact ?dock_y) (dock_platform ?dock_z) (dock_berth ?dock_p)  (at ?dock_x ?dock_p) (at ?dock_z ?dock_p) (dock_vacant ?dock_z) (dock_hoist-uping ?dock_x ?dock_y))
 :effect
	(and (dock_available ?dock_x) (at ?dock_y ?dock_p) (dock_vacant ?dock_y) (dock_on ?dock_y ?dock_z) (not (dock_hoist-uping ?dock_x ?dock_y)) (not (dock_vacant ?dock_z))))

(:action dock_stow
 :parameters ( ?dock_x ?dock_y ?dock_z ?dock_p)
 :precondition
	(and (dock_winch ?dock_x) (dock_artifact ?dock_y) (dock_submarine ?dock_z) (dock_berth ?dock_p)  (at ?dock_x ?dock_p) (at ?dock_z ?dock_p) (dock_hoist-uping ?dock_x ?dock_y))
 :effect
	(and (dock_in ?dock_y ?dock_z) (dock_available ?dock_x) (not (dock_hoist-uping ?dock_x ?dock_y))))

(:action dock_unstow
 :parameters ( ?dock_x ?dock_y ?dock_z ?dock_p)
 :precondition
	(and (dock_winch ?dock_x) (dock_artifact ?dock_y) (dock_submarine ?dock_z) (dock_berth ?dock_p)  (at ?dock_x ?dock_p) (at ?dock_z ?dock_p) (dock_available ?dock_x) (dock_in ?dock_y ?dock_z))
 :effect
	(and (dock_hoist-uping ?dock_x ?dock_y) (not (dock_in ?dock_y ?dock_z)) (not (dock_available ?dock_x))))

)
