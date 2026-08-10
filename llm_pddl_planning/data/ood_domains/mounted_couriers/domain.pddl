(define (domain mounted_couriers)
  (:requirements :strips) 
  (:predicates 	(cour_OBJ ?cour_obj)
	       	(cour_TRUCK ?cour_beast)
               	(cour_LOCATION ?cour_loc)
		(cour_rider ?cour_d)
		(at ?cour_obj ?cour_loc)
		(cour_in ?cour_obj1 ?cour_obj)
		(cour_driving ?cour_d ?cour_v)
		(cour_road ?cour_x ?cour_y) (cour_trail ?cour_x ?cour_y)
		(cour_empty ?cour_v)
    (cour_DRIVER ?cour_x )
)


(:action cour_LOAD-cour_TRUCK
  :parameters
   (?cour_obj
    ?cour_beast
    ?cour_loc)
  :precondition
   (and (cour_OBJ ?cour_obj) (cour_TRUCK ?cour_beast) (cour_LOCATION ?cour_loc)
   (at ?cour_beast ?cour_loc) (at ?cour_obj ?cour_loc))
  :effect
   (and (not (at ?cour_obj ?cour_loc)) (cour_in ?cour_obj ?cour_beast)))

(:action UNLOAD-cour_TRUCK
  :parameters
   (?cour_obj
    ?cour_beast
    ?cour_loc)
  :precondition
   (and (cour_OBJ ?cour_obj) (cour_TRUCK ?cour_beast) (cour_LOCATION ?cour_loc)
        (at ?cour_beast ?cour_loc) (cour_in ?cour_obj ?cour_beast))
  :effect
   (and (not (cour_in ?cour_obj ?cour_beast)) (at ?cour_obj ?cour_loc)))

(:action cour_BOARD-cour_TRUCK
  :parameters
   (?cour_rider
    ?cour_beast
    ?cour_loc)
  :precondition
   (and (cour_DRIVER ?cour_rider) (cour_TRUCK ?cour_beast) (cour_LOCATION ?cour_loc)
   (at ?cour_beast ?cour_loc) (at ?cour_rider ?cour_loc) (cour_empty ?cour_beast))
  :effect
   (and (not (at ?cour_rider ?cour_loc)) (cour_driving ?cour_rider ?cour_beast) (not (cour_empty ?cour_beast))))

(:action cour_DISEMBARK-cour_TRUCK
  :parameters
   (?cour_rider
    ?cour_beast
    ?cour_loc)
  :precondition
   (and (cour_DRIVER ?cour_rider) (cour_TRUCK ?cour_beast) (cour_LOCATION ?cour_loc)
        (at ?cour_beast ?cour_loc) (cour_driving ?cour_rider ?cour_beast))
  :effect
   (and (not (cour_driving ?cour_rider ?cour_beast)) (at ?cour_rider ?cour_loc) (cour_empty ?cour_beast)))

(:action cour_DRIVE-cour_TRUCK
  :parameters
   (?cour_beast
    ?cour_loc-from
    ?cour_loc-to
    ?cour_rider)
  :precondition
   (and (cour_TRUCK ?cour_beast) (cour_LOCATION ?cour_loc-from) (cour_LOCATION ?cour_loc-to) (cour_DRIVER ?cour_rider) 
   (at ?cour_beast ?cour_loc-from)
   (cour_driving ?cour_rider ?cour_beast) (cour_road ?cour_loc-from ?cour_loc-to))
  :effect
   (and (not (at ?cour_beast ?cour_loc-from)) (at ?cour_beast ?cour_loc-to)))

(:action cour_WALK
  :parameters
   (?cour_rider
    ?cour_loc-from
    ?cour_loc-to)
  :precondition
   (and (cour_DRIVER ?cour_rider) (cour_LOCATION ?cour_loc-from) (cour_LOCATION ?cour_loc-to)
	(at ?cour_rider ?cour_loc-from) (cour_trail ?cour_loc-from ?cour_loc-to))
  :effect
   (and (not (at ?cour_rider ?cour_loc-from)) (at ?cour_rider ?cour_loc-to)))

 
)
