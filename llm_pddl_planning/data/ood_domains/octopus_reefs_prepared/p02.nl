You are managing two octopuses in a reef environment with the ability to swim, snatch objects, release them, and aerate parts of the reef.

The environment consists of three parts of the reef and four objects, referred to as pearls. The octopuses can swim between oxygenated parts of the reef, snatch objects with their tentacles, release objects, and aerate non-oxygenated parts of the reef.

Initially:
- Octopus1 is at reef_reef2, with both its right tentacle (reef_rtentacle1) and left tentacle (reef_ltentacle1) idle.
- Octopus2 is at reef_reef3, with both its right tentacle (reef_rtentacle2) and left tentacle (reef_ltentacle2) idle.
- Pearl1 (reef_pearl1) and Pearl4 (reef_pearl4) are at reef_reef3.
- Pearl2 (reef_pearl2) and Pearl3 (reef_pearl3) are at reef_reef1.

Your goal is to achieve the following configuration:
- Pearl1 (reef_pearl1) and Pearl2 (reef_pearl2) must be at reef_reef2.
- Pearl3 (reef_pearl3) and Pearl4 (reef_pearl4) must be at reef_reef3.

Note that the initial state does not specify which parts of the reef are oxygenated, which is a precondition for the octopuses to swim. Therefore, it is assumed that the necessary parts of the reef are oxygenated to allow for swimming, or that the octopuses will aerate them as needed to achieve the goal state.