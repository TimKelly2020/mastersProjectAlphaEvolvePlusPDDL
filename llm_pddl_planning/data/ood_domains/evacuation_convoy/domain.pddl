;  (convoy_c) 2001 convoy_Copyright (convoy_c) convoy_University convoy_of convoy_Huddersfield
;  convoy_Automatically convoy_produced convoy_from convoy_GIPO convoy_from convoy_the domain convoy_evacuation
;  All convoy_rights convoy_reserved. convoy_Use convoy_of convoy_this convoy_software convoy_is convoy_permitted convoy_for convoy_non-commercial
;  convoy_research convoy_purposes, and convoy_it convoy_may convoy_be convoy_copied convoy_only convoy_for convoy_that convoy_use.  All convoy_copies convoy_must
;  convoy_include convoy_this convoy_copyright convoy_message.  convoy_This convoy_software convoy_is convoy_made convoy_available convoy_AS convoy_IS, and
;  convoy_neither convoy_the convoy_GIPO convoy_team convoy_nor convoy_the convoy_University convoy_of convoy_Huddersfield convoy_make convoy_any convoy_warranty convoy_about
;  convoy_the convoy_software or convoy_its convoy_performance.

(define (domain evacuation_convoy)
  (:requirements :strips :equality :typing)
  (:types convoy_shuttle convoy_shelter convoy_evacuee convoy_pair convoy_checkpoint )
  (:predicates 
              (convoy_at_shelter ?convoy_x1 - convoy_shelter ?convoy_x2 - convoy_checkpoint)
              (convoy_at_evacuee ?convoy_x1 - convoy_evacuee ?convoy_x2 - convoy_checkpoint)
              (convoy_at_shuttle ?convoy_x1 - convoy_shuttle ?convoy_x2 - convoy_checkpoint)
              (convoy_partners ?convoy_x1 - convoy_pair ?convoy_x2 - convoy_evacuee ?convoy_x3 - convoy_evacuee)
              (convoy_up ?convoy_x1 - convoy_shelter)
              (convoy_down ?convoy_x1 - convoy_shelter)
              (convoy_marched ?convoy_x1 - convoy_pair ?convoy_x2 - convoy_checkpoint)
              (convoy_adjacent ?convoy_x1 - convoy_checkpoint ?convoy_x2 - convoy_checkpoint)
)

  (:action convoy_pack
         :parameters ( ?convoy_x1 - convoy_evacuee ?convoy_x2 - convoy_checkpoint ?convoy_x3 - convoy_shelter)
         :precondition (and 
(convoy_at_evacuee ?convoy_x1 ?convoy_x2)(convoy_at_shelter ?convoy_x3 ?convoy_x2)(convoy_up ?convoy_x3))
         :effect (and (convoy_down ?convoy_x3)(not (convoy_up ?convoy_x3))
)
)
  (:action convoy_put_up
         :parameters ( ?convoy_x1 - convoy_evacuee ?convoy_x2 - convoy_checkpoint ?convoy_x3 - convoy_shelter)
         :precondition (and 
(convoy_at_evacuee ?convoy_x1 ?convoy_x2)(convoy_at_shelter ?convoy_x3 ?convoy_x2)(convoy_down ?convoy_x3))
         :effect (and (convoy_up ?convoy_x3)(not (convoy_down ?convoy_x3))
)
)
  (:action convoy_escort_passenger
         :parameters ( ?convoy_x1 - convoy_evacuee ?convoy_x2 - convoy_checkpoint ?convoy_x3 - convoy_checkpoint ?convoy_x4 - convoy_shuttle ?convoy_x5 - convoy_evacuee)
         :precondition (and 
(convoy_at_evacuee ?convoy_x1 ?convoy_x2)(convoy_at_shuttle ?convoy_x4 ?convoy_x2)(convoy_at_evacuee ?convoy_x5 ?convoy_x2)(not (= ?convoy_x1 ?convoy_x5)))
         :effect (and (convoy_at_evacuee ?convoy_x1 ?convoy_x3)(not (convoy_at_evacuee ?convoy_x1 ?convoy_x2))
(convoy_at_shuttle ?convoy_x4 ?convoy_x3)(not (convoy_at_shuttle ?convoy_x4 ?convoy_x2))
(convoy_at_evacuee ?convoy_x5 ?convoy_x3)(not (convoy_at_evacuee ?convoy_x5 ?convoy_x2))
)
)
  (:action convoy_escort
         :parameters ( ?convoy_x1 - convoy_evacuee ?convoy_x2 - convoy_checkpoint ?convoy_x3 - convoy_checkpoint ?convoy_x4 - convoy_shuttle)
         :precondition (and 
(convoy_at_evacuee ?convoy_x1 ?convoy_x2)(convoy_at_shuttle ?convoy_x4 ?convoy_x2))
         :effect (and (convoy_at_evacuee ?convoy_x1 ?convoy_x3)(not (convoy_at_evacuee ?convoy_x1 ?convoy_x2))
(convoy_at_shuttle ?convoy_x4 ?convoy_x3)(not (convoy_at_shuttle ?convoy_x4 ?convoy_x2))
)
)
  (:action convoy_escort_shelter
         :parameters ( ?convoy_x1 - convoy_evacuee ?convoy_x2 - convoy_checkpoint ?convoy_x3 - convoy_checkpoint ?convoy_x4 - convoy_shuttle ?convoy_x5 - convoy_shelter)
         :precondition (and 
(convoy_at_evacuee ?convoy_x1 ?convoy_x2)(convoy_at_shuttle ?convoy_x4 ?convoy_x2)(convoy_at_shelter ?convoy_x5 ?convoy_x2)(convoy_down ?convoy_x5))
         :effect (and (convoy_at_evacuee ?convoy_x1 ?convoy_x3)(not (convoy_at_evacuee ?convoy_x1 ?convoy_x2))
(convoy_at_shuttle ?convoy_x4 ?convoy_x3)(not (convoy_at_shuttle ?convoy_x4 ?convoy_x2))
(convoy_at_shelter ?convoy_x5 ?convoy_x3)(not (convoy_at_shelter ?convoy_x5 ?convoy_x2))
)
)
  (:action convoy_escort_shelter_passenger
         :parameters ( ?convoy_x1 - convoy_evacuee ?convoy_x2 - convoy_checkpoint ?convoy_x3 - convoy_checkpoint ?convoy_x4 - convoy_shuttle ?convoy_x5 - convoy_shelter ?convoy_x6 - convoy_evacuee)
         :precondition (and 
(convoy_at_evacuee ?convoy_x1 ?convoy_x2)(convoy_at_shuttle ?convoy_x4 ?convoy_x2)(convoy_at_shelter ?convoy_x5 ?convoy_x2)(convoy_down ?convoy_x5)(convoy_at_evacuee ?convoy_x6 ?convoy_x2)(not (= ?convoy_x1 ?convoy_x6)))
         :effect (and (convoy_at_evacuee ?convoy_x1 ?convoy_x3)(not (convoy_at_evacuee ?convoy_x1 ?convoy_x2))
(convoy_at_shuttle ?convoy_x4 ?convoy_x3)(not (convoy_at_shuttle ?convoy_x4 ?convoy_x2))
(convoy_at_shelter ?convoy_x5 ?convoy_x3)(not (convoy_at_shelter ?convoy_x5 ?convoy_x2))
(convoy_at_evacuee ?convoy_x6 ?convoy_x3)(not (convoy_at_evacuee ?convoy_x6 ?convoy_x2))
)
)
  (:action convoy_march_together
         :parameters ( ?convoy_x1 - convoy_shelter ?convoy_x2 - convoy_checkpoint ?convoy_x3 - convoy_evacuee ?convoy_x4 - convoy_checkpoint ?convoy_x5 - convoy_evacuee ?convoy_x6 - convoy_pair)
         :precondition (and 
(convoy_at_shelter ?convoy_x1 ?convoy_x2)(convoy_up ?convoy_x1)(convoy_at_evacuee ?convoy_x3 ?convoy_x4)(convoy_adjacent ?convoy_x4 ?convoy_x2)(convoy_at_evacuee ?convoy_x5 ?convoy_x4)(not (= ?convoy_x3 ?convoy_x5))(convoy_marched ?convoy_x6 ?convoy_x4)(convoy_partners ?convoy_x6 ?convoy_x3 ?convoy_x5))
         :effect (and (convoy_at_evacuee ?convoy_x3 ?convoy_x2)(not (convoy_at_evacuee ?convoy_x3 ?convoy_x4))
(convoy_at_evacuee ?convoy_x5 ?convoy_x2)(not (convoy_at_evacuee ?convoy_x5 ?convoy_x4))
(convoy_marched ?convoy_x6 ?convoy_x2)(not (convoy_marched ?convoy_x6 ?convoy_x4))
)
)

)

