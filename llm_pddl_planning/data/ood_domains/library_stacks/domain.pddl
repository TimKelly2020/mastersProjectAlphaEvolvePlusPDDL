;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; 4 lib_Op-books lib_world
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(define (domain library_stacks)
  (:requirements :strips)
  (:predicates (lib_rests-on ?lib_x ?lib_y)
	       (lib_rests-onshelf ?lib_x)
	       (lib_uncovered ?lib_x)
	       (lib_librarian-free)
	       (lib_checkedout ?lib_x)
	       )

  (:action lib_pick-up
	     :parameters (?lib_x)
	     :precondition (and (lib_uncovered ?lib_x) (lib_rests-onshelf ?lib_x) (lib_librarian-free))
	     :effect
	     (and (not (lib_rests-onshelf ?lib_x))
		   (not (lib_uncovered ?lib_x))
		   (not (lib_librarian-free))
		   (lib_checkedout ?lib_x)))

  (:action lib_put-down
	     :parameters (?lib_x)
	     :precondition (lib_checkedout ?lib_x)
	     :effect
	     (and (not (lib_checkedout ?lib_x))
		   (lib_uncovered ?lib_x)
		   (lib_librarian-free)
		   (lib_rests-onshelf ?lib_x)))
  (:action lib_reshelve
	     :parameters (?lib_x ?lib_y)
	     :precondition (and (lib_checkedout ?lib_x) (lib_uncovered ?lib_y))
	     :effect
	     (and (not (lib_checkedout ?lib_x))
		   (not (lib_uncovered ?lib_y))
		   (lib_uncovered ?lib_x)
		   (lib_librarian-free)
		   (lib_rests-on ?lib_x ?lib_y)))
  (:action lib_unshelve
	     :parameters (?lib_x ?lib_y)
	     :precondition (and (lib_rests-on ?lib_x ?lib_y) (lib_uncovered ?lib_x) (lib_librarian-free))
	     :effect
	     (and (lib_checkedout ?lib_x)
		   (lib_uncovered ?lib_y)
		   (not (lib_uncovered ?lib_x))
		   (not (lib_librarian-free))
		   (not (lib_rests-on ?lib_x ?lib_y)))))
