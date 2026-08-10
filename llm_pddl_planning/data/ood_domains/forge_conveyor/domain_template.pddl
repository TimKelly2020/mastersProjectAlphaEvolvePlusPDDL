(define (domain forge_conveyor)
  (:requirements :typing :action-costs :numeric-fluents)
  (:types forge_anvil-lane forge_ingot - forge_object)
  (:predicates)

  (:functions (forge_total-cost) - number)

  (:action forge_heat-treat-2
   :parameters (?forge_s1 ?forge_s2 - forge_anvil-lane ?forge_c1 ?forge_c2 - forge_ingot)
   :precondition ()
   :effect ()
  )

  (:action forge_heat-treat-4
   :parameters (?forge_s1 ?forge_s2 ?forge_s3 ?forge_s4 - forge_anvil-lane ?forge_c1 ?forge_c2 ?forge_c3 ?forge_c4 - forge_ingot)
   :precondition ()
   :effect ()
  )

  (:action forge_cpositioned-onvey-2
   :parameters (?forge_s1 ?forge_s2 - forge_anvil-lane ?forge_c1 ?forge_c2 - forge_ingot)
   :precondition ()
   :effect ()
  )

  (:action forge_cpositioned-onvey-4
   :parameters (?forge_s1 ?forge_s2 ?forge_s3 ?forge_s4 - forge_anvil-lane ?forge_c1 ?forge_c2 ?forge_c3 ?forge_c4 - forge_ingot)
   :precondition ()
   :effect ()
  )
)