
(define (problem stage_os-sequencedstrips-small-6)
        (:domain concert_production)
        (:objects stage_n0 stage_n1 stage_n2 stage_n3 stage_n4 stage_n5 - stage_count stage_o1 stage_o2 stage_o3 stage_o4 stage_o5 - stage_setlist stage_p1 stage_p2 stage_p3 stage_p4
         stage_p5 - stage_act)
        (:init (stage_stage-rig-available) (next-stage_count stage_n0 stage_n1) (next-stage_count stage_n1 stage_n2)
         (next-stage_count stage_n2 stage_n3) (next-stage_count stage_n3 stage_n4) (next-stage_count stage_n4 stage_n5)
         (stacks-stage_avail stage_n0) (stage_backlog stage_o1) (stage_includes stage_o1 stage_p1) (stage_includes stage_o1 stage_p2)
         (stage_backlog stage_o2) (stage_includes stage_o2 stage_p3) (stage_includes stage_o2 stage_p4) (stage_backlog stage_o3)
         (stage_includes stage_o3 stage_p3) (stage_includes stage_o3 stage_p5) (stage_backlog stage_o4) (stage_includes stage_o4 stage_p1)
         (stage_includes stage_o4 stage_p4) (stage_backlog stage_o5) (stage_includes stage_o5 stage_p2) (stage_includes stage_o5 stage_p5))
        (:goal
         (and (stage_premiered stage_o1)
              (stage_premiered stage_o2)
              (stage_premiered stage_o3)
              (stage_premiered stage_o4)
              (stage_premiered stage_o5))))
