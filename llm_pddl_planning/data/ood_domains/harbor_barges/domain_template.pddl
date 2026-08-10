(define (domain harbor_barges) 
  (:requirements :typing :adl)  

  (:types harbor_bargearea harbor_time harbor_isle harbor_locanchored-atable - harbor_object
          harbor_barge harbor_cranchored-atefish - harbor_locanchored-atable) 

  (:predicates)

  (:action harbor_net
    :parameters (?harbor_p - harbor_cranchored-atefish ?harbor_t - harbor_barge ?harbor_a1 - harbor_bargearea ?harbor_l - harbor_isle)
    :precondition ()
    :effect ()
  )

  (:action harbor_offnet
    :parameters (?harbor_p - harbor_cranchored-atefish ?harbor_t - harbor_barge ?harbor_a1 - harbor_bargearea ?harbor_l - harbor_isle)
    :precondition ()
    :effect ()
  )

  (:action harbor_row
    :parameters (?harbor_t - harbor_barge ?harbor_from ?harbor_to - harbor_isle ?harbor_t1 ?harbor_t2 - harbor_time)
    :precondition ()
    :effect ()
  )

  (:action harbor_land-canchored-atch
    :parameters (?harbor_p - harbor_cranchored-atefish ?harbor_l - harbor_isle ?harbor_t1 ?harbor_t2 - harbor_time)
    :precondition ()
    :effect ()
  )
)