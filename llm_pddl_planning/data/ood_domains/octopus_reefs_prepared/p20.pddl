(define (problem reef_tentacle-4-3-2)
(:domain octopus_reefs_prepared)
(:objects reef_octopus1 reef_octopus2 reef_octopus3 reef_octopus4 - reef_octopus
reef_rtentacle1 reef_ltentacle1 reef_rtentacle2 reef_ltentacle2 reef_rtentacle3 reef_ltentacle3 reef_rtentacle4 reef_ltentacle4 - reef_tentacle
reef_reef1 reef_reef2 reef_reef3 - reef_reef
reef_pearl1 reef_pearl2 - reef_obj)
(:init
(reef_at-octopus reef_octopus1 reef_reef1)
(reef_idle reef_octopus1 reef_rtentacle1)
(reef_idle reef_octopus1 reef_ltentacle1)
(reef_at-octopus reef_octopus2 reef_reef1)
(reef_idle reef_octopus2 reef_rtentacle2)
(reef_idle reef_octopus2 reef_ltentacle2)
(reef_at-octopus reef_octopus3 reef_reef1)
(reef_idle reef_octopus3 reef_rtentacle3)
(reef_idle reef_octopus3 reef_ltentacle3)
(reef_at-octopus reef_octopus4 reef_reef1)
(reef_idle reef_octopus4 reef_rtentacle4)
(reef_idle reef_octopus4 reef_ltentacle4)
(at reef_pearl1 reef_reef2)
(at reef_pearl2 reef_reef3)
)
(:goal
(and
(at reef_pearl1 reef_reef2)
(at reef_pearl2 reef_reef3)
)
)
)
