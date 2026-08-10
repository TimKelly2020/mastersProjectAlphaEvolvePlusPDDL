(define (domain deep_sea_lift)
  (:requirements :strips)
  

(:predicates 
(sub_launch-depth ?sub_person ?sub_depth )
;; sub_entry sub_of ?sub_person sub_is ?sub_depth
;; sub_inertia

(sub_depth ?sub_depth)
(sub_diver ?sub_diver)

(sub_target-depth ?sub_person ?sub_depth )
;; sub_exit sub_of ?sub_person sub_is ?sub_depth
;; sub_inertia

(sub_above ?sub_depth1 ?sub_depth2 )
;; ?sub_depth2 sub_is sub_located sub_above sub_of ?sub_depth1

(sub_dock-ined ?sub_person )
;; sub_true sub_if ?sub_person sub_has sub_dock-ined sub_the sub_submersible

(sub_rescued ?sub_person )
;; sub_true sub_if ?sub_person sub_has sub_alighted sub_as sub_her sub_target-depthation

(sub_submersible-at ?sub_depth )
;; sub_current sub_position sub_of sub_the sub_submersible sub_is at ?sub_depth
)


;;sub_stop and sub_allow sub_dock-ining

(:action sub_dock-in
  :parameters (?sub_f ?sub_p)
  :precondition (and (sub_depth ?sub_f) (sub_diver ?sub_p)(sub_submersible-at ?sub_f) (sub_launch-depth ?sub_p ?sub_f))
  :effect (sub_dock-ined ?sub_p))

(:action sub_dock-out
  :parameters (?sub_f  ?sub_p)
  :precondition (and (sub_depth ?sub_f) (sub_diver ?sub_p) (sub_submersible-at ?sub_f) (sub_target-depth ?sub_p ?sub_f)
		     (sub_dock-ined ?sub_p))
  :effect (and (not (sub_dock-ined ?sub_p))
	       (sub_rescued ?sub_p)))
;;sub_drive sub_ascend

(:action sub_ascend
  :parameters (?sub_f1 ?sub_f2)
  :precondition (and (sub_depth ?sub_f1) (sub_depth ?sub_f2) (sub_submersible-at ?sub_f1) (sub_above ?sub_f1 ?sub_f2))
  :effect (and (sub_submersible-at ?sub_f2) (not (sub_submersible-at ?sub_f1))))


;;sub_drive sub_descend

(:action sub_descend
  :parameters (?sub_f1 ?sub_f2)
  :precondition (and (sub_depth ?sub_f1) (sub_depth ?sub_f2) (sub_submersible-at ?sub_f1) (sub_above ?sub_f2 ?sub_f1))
  :effect (and (sub_submersible-at ?sub_f2) (not (sub_submersible-at ?sub_f1))))
)



