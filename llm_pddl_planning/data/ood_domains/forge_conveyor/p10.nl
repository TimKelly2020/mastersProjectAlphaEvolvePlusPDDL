You are overseeing a forging process involving heat-treating ingots on anvil lanes.

The environment consists of ingots and anvil lanes, with actions available for heat-treating ingots in pairs or groups of four, and for moving ingots between positions on the anvil lanes. The forging process also tracks the total cost of actions performed.

Initially:
- The total cost of actions is 0.
- There are cycles between anvil lanes that allow for the movement and heat-treatment of ingots. Each anvil lane in the cycle has a corresponding cycle with analysis.
- The cycles with analysis exist between all combinations of `forge_seg-in-*` and `forge_seg-out-*` lanes, where `*` ranges from 1 to 6.
- Similarly, the cycles without analysis exist between all combinations of `forge_seg-in-*` and `forge_seg-out-*` lanes.
- Each ingot `forge_ingot-in-*` is positioned on its corresponding anvil lane `forge_seg-in-*`, and each ingot `forge_ingot-out-*` is positioned on its corresponding anvil lane `forge_seg-out-*`, where `*` ranges from 1 to 6.

Your goal is to:
- Heat-treat all ingots, both `forge_ingot-in-*` and `forge_ingot-out-*`.
- Ensure that each ingot `forge_ingot-in-*` is positioned on its corresponding anvil lane `forge_seg-in-*`, and each ingot `forge_ingot-out-*` is positioned on its corresponding anvil lane `forge_seg-out-*`, where `*` ranges from 1 to 6.
- Minimize the total cost of the forging process.