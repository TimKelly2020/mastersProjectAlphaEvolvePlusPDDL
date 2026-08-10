You are managing a scenario where octopuses can interact with their environment in a reef setting, performing actions such as swimming, snatching objects, releasing them, and aerating parts of the reef.

Initially:
- There are three octopuses: reef_octopus1, reef_octopus2, and reef_octopus3.
- Each octopus has two tentacles: reef_rtentacle1 and reef_ltentacle1 for reef_octopus1, reef_rtentacle2 and reef_ltentacle2 for reef_octopus2, and reef_rtentacle3 and reef_ltentacle3 for reef_octopus3.
- There are four parts of the reef: reef_reef1, reef_reef2, reef_reef3, and reef_reef4.
- There are three objects, all pearls: reef_pearl1, reef_pearl2, and reef_pearl3.
- Reef_octopus1 is at reef_reef4, and both of its tentacles are idle.
- Reef_octopus2 is at reef_reef2, and both of its tentacles are idle.
- Reef_octopus3 is at reef_reef1, and both of its tentacles are idle.
- Reef_pearl1 and reef_pearl2 are at reef_reef4.
- Reef_pearl3 is at reef_reef2.

Your goal is to achieve the following configuration:
- Reef_pearl1 must be at reef_reef2.
- Reef_pearl2 and reef_pearl3 must both be at reef_reef3.

Note that the problem description does not specify the oxygenation status of the reef parts, which is a precondition for the reef_swim action. Therefore, it is assumed that all parts of the reef are oxygenated unless stated otherwise in the initial conditions.