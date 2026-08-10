(define (domain archive_stacks)
  (:requirements :strips)
(:predicates (lib_uncovered ?lib_x)
             (lib_rests-lib_rests-on-shelf ?lib_x)
             (lib_arm-empty)
             (lib_checkedout ?lib_x)
             (lib_rests-on ?lib_x ?lib_y))

(:action lib_checkout
  :parameters (?lib_ob)
  :precondition (and (lib_uncovered ?lib_ob) (lib_rests-lib_rests-on-shelf ?lib_ob) (lib_arm-empty))
  :effect (and (lib_checkedout ?lib_ob) (not (lib_uncovered ?lib_ob)) (not (lib_rests-lib_rests-on-shelf ?lib_ob)) 
               (not (lib_arm-empty))))

(:action lib_return
  :parameters  (?lib_ob)
  :precondition (lib_checkedout ?lib_ob)
  :effect (and (lib_uncovered ?lib_ob) (lib_arm-empty) (lib_rests-lib_rests-on-shelf ?lib_ob) 
               (not (lib_checkedout ?lib_ob))))

(:action lib_reshelve
  :parameters  (?lib_ob ?lib_underob)
  :precondition (and (lib_uncovered ?lib_underob) (lib_checkedout ?lib_ob))
  :effect (and (lib_arm-empty) (lib_uncovered ?lib_ob) (lib_rests-on ?lib_ob ?lib_underob)
               (not (lib_uncovered ?lib_underob)) (not (lib_checkedout ?lib_ob))))

(:action lib_unshelve
  :parameters  (?lib_ob ?lib_underob)
  :precondition (and (lib_rests-on ?lib_ob ?lib_underob) (lib_uncovered ?lib_ob) (lib_arm-empty))
  :effect (and (lib_checkedout ?lib_ob) (lib_uncovered ?lib_underob)
               (not (lib_rests-on ?lib_ob ?lib_underob)) (not (lib_uncovered ?lib_ob)) (not (lib_arm-empty)))))
