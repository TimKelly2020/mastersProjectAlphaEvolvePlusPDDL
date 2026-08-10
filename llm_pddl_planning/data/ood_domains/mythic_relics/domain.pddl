;; myth_logistics domain
;;

(define (domain mythic_relics)
  (:requirements :strips) 
  (:predicates 	(myth_relic ?myth_obj)
	       	(myth_wyrm ?myth_wyrm)
		(myth_gryphon ?myth_gryphon)
                (myth_aerie ?myth_aerie)
               	(myth_sanctum ?myth_loc)
		(myth_carried-in-myth_kcarried-ingdom ?myth_obj ?myth_kcarried-ingdom)
                (myth_kcarried-ingdom ?myth_kcarried-ingdom)
		(at ?myth_obj ?myth_loc)
		(myth_carried-in ?myth_obj ?myth_obj))

 
(:action myth_bcarried-ind-wyrm
  :parameters
   (?myth_obj
    ?myth_wyrm
    ?myth_loc)
  :precondition
   (and (myth_relic ?myth_obj) (myth_wyrm ?myth_wyrm) (myth_sanctum ?myth_loc)
   (at ?myth_wyrm ?myth_loc) (at ?myth_obj ?myth_loc))
  :effect
   (and (not (at ?myth_obj ?myth_loc)) (myth_carried-in ?myth_obj ?myth_wyrm)))

(:action load-myth_gryphon
  :parameters
   (?myth_obj
    ?myth_gryphon
    ?myth_loc)
  :precondition
   (and (myth_relic ?myth_obj) (myth_gryphon ?myth_gryphon) (myth_sanctum ?myth_loc)
   (at ?myth_obj ?myth_loc) (at ?myth_gryphon ?myth_loc))
  :effect
   (and (not (at ?myth_obj ?myth_loc)) (myth_carried-in ?myth_obj ?myth_gryphon)))

(:action unload-myth_wyrm
  :parameters
   (?myth_obj
    ?myth_wyrm
    ?myth_loc)
  :precondition
   (and (myth_relic ?myth_obj) (myth_wyrm ?myth_wyrm) (myth_sanctum ?myth_loc)
        (at ?myth_wyrm ?myth_loc) (myth_carried-in ?myth_obj ?myth_wyrm))
  :effect
   (and (not (myth_carried-in ?myth_obj ?myth_wyrm)) (at ?myth_obj ?myth_loc)))

(:action unload-myth_gryphon
  :parameters
   (?myth_obj
    ?myth_gryphon
    ?myth_loc)
  :precondition
   (and (myth_relic ?myth_obj) (myth_gryphon ?myth_gryphon) (myth_sanctum ?myth_loc)
        (myth_carried-in ?myth_obj ?myth_gryphon) (at ?myth_gryphon ?myth_loc))
  :effect
   (and (not (myth_carried-in ?myth_obj ?myth_gryphon)) (at ?myth_obj ?myth_loc)))

(:action myth_prowl-wyrm
  :parameters
   (?myth_wyrm
    ?myth_loc-from
    ?myth_loc-to
    ?myth_kcarried-ingdom)
  :precondition
   (and (myth_wyrm ?myth_wyrm) (myth_sanctum ?myth_loc-from) (myth_sanctum ?myth_loc-to) (myth_kcarried-ingdom ?myth_kcarried-ingdom)
   (at ?myth_wyrm ?myth_loc-from)
   (myth_carried-in-myth_kcarried-ingdom ?myth_loc-from ?myth_kcarried-ingdom)
   (myth_carried-in-myth_kcarried-ingdom ?myth_loc-to ?myth_kcarried-ingdom))
  :effect
   (and (not (at ?myth_wyrm ?myth_loc-from)) (at ?myth_wyrm ?myth_loc-to)))

(:action fly-myth_gryphon
  :parameters
   (?myth_gryphon
    ?myth_loc-from
    ?myth_loc-to)
  :precondition
   (and (myth_gryphon ?myth_gryphon) (myth_aerie ?myth_loc-from) (myth_aerie ?myth_loc-to)
	(at ?myth_gryphon ?myth_loc-from))
  :effect
   (and (not (at ?myth_gryphon ?myth_loc-from)) (at ?myth_gryphon ?myth_loc-to)))
)
