You are tasked with managing a forging process involving heat-treating ingots on an anvil lane. The process includes actions for heat-treating ingots in pairs or groups of four and moving ingots between positions on the anvil lanes. The goal is to have all ingots heat-treated and positioned on specific anvil lanes while minimizing the total cost of actions.

Initially:
- The total cost of actions is 0.
- There are cycles between anvil lanes that allow for the movement and heat-treatment of ingots. These cycles exist between all combinations of `forge_seg-in-*` and `forge_seg-out-*` lanes, both with and without analysis.
- There are eight ingots (`forge_ingot-in-1` to `forge_ingot-in-4` and `forge_ingot-out-1` to `forge_ingot-out-4`) positioned on corresponding anvil lanes (`forge_seg-in-1` to `forge_seg-in-4` and `forge_seg-out-1` to `forge_seg-out-4`).

Your goal is to ensure that:
- All ingots (`forge_ingot-in-1` to `forge_ingot-in-4` and `forge_ingot-out-1` to `forge_ingot-out-4`) are heat-treated.
- Each ingot remains on its corresponding anvil lane after the heat-treatment process (e.g., `forge_ingot-in-1` on `forge_seg-in-1`, `forge_ingot-out-1` on `forge_seg-out-1`, and so on for all ingots).

The objective is to achieve this goal with the minimum possible total cost.