(define (problem reef_tentacle-1-4-5)
(:domain octopus_reefs_prepared)
(:objects reef_octopus1 - reef_octopus
reef_rtentacle1 reef_ltentacle1 - reef_tentacle
reef_reef1 reef_reef2 reef_reef3 reef_reef4 - reef_reef
reef_pearl1 reef_pearl2 reef_pearl3 reef_pearl4 reef_pearl5 - reef_obj)
(:init
(reef_at-octopus reef_octopus1 reef_reef2)
(reef_idle reef_octopus1 reef_rtentacle1)
(reef_idle reef_octopus1 reef_ltentacle1)
(at reef_pearl1 reef_reef2)
(at reef_pearl2 reef_reef1)
(at reef_pearl3 reef_reef1)
(at reef_pearl4 reef_reef3)
(at reef_pearl5 reef_reef2)
)
(:goal
(and
(at reef_pearl1 reef_reef2)
(at reef_pearl2 reef_reef4)
(at reef_pearl3 reef_reef4)
(at reef_pearl4 reef_reef3)
(at reef_pearl5 reef_reef2)
)
)
)
