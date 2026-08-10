You are operating a submersible vehicle tasked with rescuing divers at various depths in the ocean.

The environment consists of six depths, labeled from sub_f0 to sub_f5, with sub_f0 being the highest and sub_f5 being the lowest. The submersible can ascend and descend between these depths, and divers can dock in and out of the submersible at specific depths.

Initially:
- There are three divers: sub_p0, sub_p1, and sub_p2.
- There are six depths: sub_f0 (highest) to sub_f5 (lowest).
- The depths have the following above relationships:
  - sub_f0 is above sub_f1, sub_f2, sub_f3, sub_f4, and sub_f5.
  - sub_f1 is above sub_f2, sub_f3, sub_f4, and sub_f5.
  - sub_f2 is above sub_f3, sub_f4, and sub_f5.
  - sub_f3 is above sub_f4 and sub_f5.
  - sub_f4 is above sub_f5.
- Diver sub_p0's launch depth is sub_f1 and their target depth is sub_f4.
- Diver sub_p1's launch depth is sub_f3 and their target depth is sub_f1.
- Diver sub_p2's launch depth is sub_f5 and their target depth is sub_f1.
- The submersible is currently at depth sub_f0.

Your goal is to rescue all divers, which means:
- Diver sub_p0 must be docked out at depth sub_f4.
- Diver sub_p1 must be docked out at depth sub_f1.
- Diver sub_p2 must be docked out at depth sub_f1.