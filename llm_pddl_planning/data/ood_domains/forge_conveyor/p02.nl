You are tasked with managing a forging process involving heat-treating ingots on an anvil lane.

The environment consists of ingots and anvil lanes. You can heat-treat ingots in pairs or groups of four, and move ingots between positions on the anvil lanes. The forging process incurs a total cost that you aim to minimize.

Initially:
- The total cost of actions performed is 0.
- There are cycles between anvil lanes that allow for the movement and heat-treating of ingots:
  - Cycles of 2 exist between all combinations of forge_seg-in-1, forge_seg-in-2, forge_seg-in-3, forge_seg-out-1, forge_seg-out-2, and forge_seg-out-3.
  - Cycles of 2 with analysis exist between forge_seg-in-1, forge_seg-in-2, forge_seg-in-3, and forge_seg-out-1.
- The ingots are positioned as follows:
  - forge_ingot-in-1 is on forge_seg-in-1
  - forge_ingot-in-2 is on forge_seg-in-2
  - forge_ingot-in-3 is on forge_seg-in-3
  - forge_ingot-out-1 is on forge_seg-out-1
  - forge_ingot-out-2 is on forge_seg-out-2
  - forge_ingot-out-3 is on forge_seg-out-3

Your goal is to achieve the following:
- All ingots must be heat-treated:
  - forge_ingot-in-1
  - forge_ingot-in-2
  - forge_ingot-in-3
  - forge_ingot-out-1
  - forge_ingot-out-2
  - forge_ingot-out-3
- The ingots must be positioned on the same anvil lanes they started on:
  - forge_ingot-in-1 on forge_seg-in-1
  - forge_ingot-in-2 on forge_seg-in-2
  - forge_ingot-in-3 on forge_seg-in-3
  - forge_ingot-out-1 on forge_seg-out-1
  - forge_ingot-out-2 on forge_seg-out-2
  - forge_ingot-out-3 on forge_seg-out-3

The objective is to minimize the total cost of the forging process.