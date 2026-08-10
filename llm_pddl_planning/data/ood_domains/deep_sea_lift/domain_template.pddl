(define (domain deep_sea_lift)
  (:requirements :strips)
  (:predicates)

  (:action sub_dock-in
    :parameters (?sub_f ?sub_p)
    :precondition ()
    :effect ()
  )

  (:action sub_dock-out
    :parameters (?sub_f ?sub_p)
    :precondition ()
    :effect ()
  )

  (:action sub_ascend
    :parameters (?sub_f1 ?sub_f2)
    :precondition ()
    :effect ()
  )

  (:action sub_descend
    :parameters (?sub_f1 ?sub_f2)
    :precondition ()
    :effect ()
  )
)