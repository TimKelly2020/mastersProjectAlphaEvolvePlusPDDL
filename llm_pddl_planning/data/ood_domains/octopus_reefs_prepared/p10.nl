You are managing a scenario where octopuses interact with objects and the environment within a reef.

The environment consists of two parts of the reef, reef_reef1 and reef_reef2, and there are three octopuses, each with a right and left tentacle. The octopuses can swim between oxygenated parts of the reef, snatch objects with their tentacles, release them, and aerate parts of the reef to make them oxygenated.

Initially:
- Octopus reef_octopus1 is at reef_reef1, with both tentacles (reef_rtentacle1 and reef_ltentacle1) idle.
- Octopus reef_octopus2 is also at reef_reef1, with both tentacles (reef_rtentacle2 and reef_ltentacle2) idle.
- Octopus reef_octopus3 is at reef_reef2, with both tentacles (reef_rtentacle3 and reef_ltentacle3) idle.
- Four pearls (reef_pearl1, reef_pearl2, reef_pearl3, and reef_pearl4) are all at reef_reef2.

Your goal is to achieve the following configuration:
- Pearl reef_pearl1 must remain at reef_reef2.
- Pearl reef_pearl2 must be moved to reef_reef1.
- Pearl reef_pearl3 must be moved to reef_reef1.
- Pearl reef_pearl4 must be moved to reef_reef1.