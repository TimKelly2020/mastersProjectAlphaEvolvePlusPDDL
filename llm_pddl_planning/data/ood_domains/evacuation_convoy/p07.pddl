(define (problem convoy_Hiking-3-4)
(:domain evacuation_convoy)
(:objects 
 convoy_shuttle0 convoy_shuttle1 convoy_shuttle2 convoy_shuttle3 - convoy_shuttle
 convoy_shelter0 convoy_shelter1 convoy_shelter2 - convoy_shelter
 convoy_pair0 convoy_pair1 convoy_pair2 - convoy_pair
 convoy_checkpoint0 convoy_checkpoint1 convoy_checkpoint2 convoy_checkpoint3 convoy_checkpoint4 convoy_checkpoint5 convoy_checkpoint6 convoy_checkpoint7 convoy_checkpoint8 - convoy_checkpoint
 convoy_guy0 convoy_girl0 convoy_guy1 convoy_girl1 convoy_guy2 convoy_girl2 - convoy_evacuee
)
(:init
(convoy_partners convoy_pair0 convoy_guy0 convoy_girl0)
(convoy_at_evacuee convoy_guy0 convoy_checkpoint0)
(convoy_at_evacuee convoy_girl0 convoy_checkpoint0)
(convoy_marched convoy_pair0 convoy_checkpoint0)
(convoy_at_shelter convoy_shelter0 convoy_checkpoint0)
(convoy_down convoy_shelter0)
(convoy_partners convoy_pair1 convoy_guy1 convoy_girl1)
(convoy_at_evacuee convoy_guy1 convoy_checkpoint0)
(convoy_at_evacuee convoy_girl1 convoy_checkpoint0)
(convoy_marched convoy_pair1 convoy_checkpoint0)
(convoy_at_shelter convoy_shelter1 convoy_checkpoint0)
(convoy_up convoy_shelter1)
(convoy_partners convoy_pair2 convoy_guy2 convoy_girl2)
(convoy_at_evacuee convoy_guy2 convoy_checkpoint0)
(convoy_at_evacuee convoy_girl2 convoy_checkpoint0)
(convoy_marched convoy_pair2 convoy_checkpoint0)
(convoy_at_shelter convoy_shelter2 convoy_checkpoint0)
(convoy_up convoy_shelter2)
(convoy_at_shuttle convoy_shuttle0 convoy_checkpoint0)
(convoy_at_shuttle convoy_shuttle1 convoy_checkpoint0)
(convoy_at_shuttle convoy_shuttle2 convoy_checkpoint0)
(convoy_at_shuttle convoy_shuttle3 convoy_checkpoint0)
(convoy_adjacent convoy_checkpoint0 convoy_checkpoint1)
(convoy_adjacent convoy_checkpoint1 convoy_checkpoint2)
(convoy_adjacent convoy_checkpoint2 convoy_checkpoint3)
(convoy_adjacent convoy_checkpoint3 convoy_checkpoint4)
(convoy_adjacent convoy_checkpoint4 convoy_checkpoint5)
(convoy_adjacent convoy_checkpoint5 convoy_checkpoint6)
(convoy_adjacent convoy_checkpoint6 convoy_checkpoint7)
(convoy_adjacent convoy_checkpoint7 convoy_checkpoint8)
)
(:goal
(and
(convoy_marched convoy_pair0 convoy_checkpoint8)
(convoy_marched convoy_pair1 convoy_checkpoint8)
(convoy_marched convoy_pair2 convoy_checkpoint8)
)
)
)
