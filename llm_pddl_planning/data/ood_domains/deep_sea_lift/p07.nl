You are operating a submersible vehicle tasked with rescuing divers at various depths in the ocean.

The environment consists of four depths, labeled sub_f0 through sub_f3, with sub_f0 being the shallowest and sub_f3 being the deepest. The submersible can ascend and descend between these depths, and divers can dock in and out of the submersible at specific depths.

Initially:
- There are two divers: sub_p0 and sub_p1.
- There are four depths: sub_f0 (shallowest), sub_f1, sub_f2, and sub_f3 (deepest).
- The depth sub_f0 is above sub_f1, sub_f2, and sub_f3.
- The depth sub_f1 is above sub_f2 and sub_f3.
- The depth sub_f2 is above sub_f3.
- Diver sub_p0's launch depth is sub_f3, and their target depth is sub_f0.
- Diver sub_p1's launch depth is sub_f0, and their target depth is sub_f2.
- The submersible is currently at depth sub_f0.

Your goal is to rescue both divers, which means:
- Diver sub_p0 must be docked out at their target depth sub_f0.
- Diver sub_p1 must be docked out at their target depth sub_f2.