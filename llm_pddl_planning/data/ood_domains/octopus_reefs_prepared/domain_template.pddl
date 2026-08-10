(define (domain octopus_reefs_prepared)
  (:requirements :strips :typing) 
  (:types reef_reef reef_obj reef_octopus reef_tentacle)
  (:predicates)

  (:action reef_swim
    :parameters  (?reef_r - reef_octopus ?reef_from ?reef_to - reef_reef)
    :precondition ()
    :effect ()
  )

  (:action reef_snatch
    :parameters (?reef_r - reef_octopus ?reef_obj - reef_obj ?reef_reef - reef_reef ?reef_g - reef_tentacle)
    :precondition ()
    :effect ()
  )

  (:action reef_release
    :parameters (?reef_r - reef_octopus ?reef_obj - reef_obj ?reef_reef - reef_reef ?reef_g - reef_tentacle)
    :precondition ()
    :effect ()
  )

  (:action reef_aerate-reef
    :parameters (?reef_reef - reef_reef)
    :precondition ()
    :effect ()
  )
)