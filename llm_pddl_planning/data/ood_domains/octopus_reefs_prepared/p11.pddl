(define (problem reef_tentacle-1-2-3)
(:domain octopus_reefs_prepared)
(:objects reef_octopus1 - reef_octopus
reef_rtentacle1 reef_ltentacle1 - reef_tentacle
reef_reef1 reef_reef2 - reef_reef
reef_pearl1 reef_pearl2 reef_pearl3 - reef_obj)
(:init
(reef_at-octopus reef_octopus1 reef_reef1)
(reef_idle reef_octopus1 reef_rtentacle1)
(reef_idle reef_octopus1 reef_ltentacle1)
(at reef_pearl1 reef_reef1)
(at reef_pearl2 reef_reef1)
(at reef_pearl3 reef_reef1)
)
(:goal
(and
(at reef_pearl1 reef_reef1)
(at reef_pearl2 reef_reef1)
(at reef_pearl3 reef_reef2)
)
)
)
