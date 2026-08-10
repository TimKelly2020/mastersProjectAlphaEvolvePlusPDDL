You are tasked with managing a forging process on an anvil lane where ingots are heat-treated. The process involves moving ingots between positions on the anvil lanes and heat-treating them in pairs or groups of four. The goal is to have all ingots heat-treated and positioned on specific anvil lanes while minimizing the total cost of actions performed during the forging process.

Initially:
- The total cost of actions is 0.
- There are cycles of four anvil lanes established among various segments, allowing for the movement and heat-treatment of ingots in groups of four. These cycles are:
  - Between forge_seg-in-1a, forge_seg-in-1b, forge_seg-out-1a, and forge_seg-out-1b
  - Between forge_seg-in-1a, forge_seg-in-1b, forge_seg-out-2a, and forge_seg-out-2b
  - Between forge_seg-in-1a, forge_seg-in-1b, forge_seg-out-3a, and forge_seg-out-3b
  - Between forge_seg-in-2a, forge_seg-in-2b, forge_seg-out-1a, and forge_seg-out-1b
  - Between forge_seg-in-2a, forge_seg-in-2b, forge_seg-out-2a, and forge_seg-out-2b
  - Between forge_seg-in-2a, forge_seg-in-2b, forge_seg-out-3a, and forge_seg-out-3b
  - Between forge_seg-in-3a, forge_seg-in-3b, forge_seg-out-1a, and forge_seg-out-1b
  - Between forge_seg-in-3a, forge_seg-in-3b, forge_seg-out-2a, and forge_seg-out-2b
  - Between forge_seg-in-3a, forge_seg-in-3b, forge_seg-out-3a, and forge_seg-out-3b
- Additionally, there is a cycle with analysis established between forge_seg-in-1a, forge_seg-in-1b, forge_seg-out-1a, and forge_seg-out-1b.
- Each ingot is positioned on a specific anvil lane as follows:
  - forge_ingot-in-1a on forge_seg-in-1a
  - forge_ingot-in-1b on forge_seg-in-1b
  - forge_ingot-in-2a on forge_seg-in-2a
  - forge_ingot-in-2b on forge_seg-in-2b
  - forge_ingot-in-3a on forge_seg-in-3a
  - forge_ingot-in-3b on forge_seg-in-3b
  - forge_ingot-out-1a on forge_seg-out-1a
  - forge_ingot-out-1b on forge_seg-out-1b
  - forge_ingot-out-2a on forge_seg-out-2a
  - forge_ingot-out-2b on forge_seg-out-2b
  - forge_ingot-out-3a on forge_seg-out-3a
  - forge_ingot-out-3b on forge_seg-out-3b

Your goal is to ensure that:
- All ingots are heat-treated.
- The ingots are repositioned as follows:
  - forge_ingot-in-1a to forge_seg-out-1b
  - forge_ingot-in-1b to forge_seg-in-1a
  - forge_ingot-in-2a to forge_seg-out-3b
  - forge_ingot-in-2b to forge_seg-in-2a
  - forge_ingot-in-3a to forge_seg-out-2b
  - forge_ingot-in-3b to forge_seg-in-3a
  - forge_ingot-out-1a to forge_seg-in-1b
  - forge_ingot-out-1b to forge_seg-out-1a
  - forge_ingot-out-2a to forge_seg-in-3b
  - forge_ingot-out-2b to forge_seg-out-2a
  - forge_ingot-out-3a to forge_seg-in-2b
  - forge_ingot-out-3b to forge_seg-out-3a

The metric for success is to minimize the total cost (forge_total-cost) of the forging process.