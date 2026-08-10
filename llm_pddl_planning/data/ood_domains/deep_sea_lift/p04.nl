You are operating a submersible vehicle in a rescue mission to save divers at different depths.

The environment consists of two depths, with `sub_f0` being above `sub_f1`. There is one diver named `sub_p0`. The diver's launch depth is `sub_f1`, and their target depth is `sub_f0`. The submersible can ascend and descend between these depths and allows divers to dock in and out.

Initially:
- There is one diver, `sub_p0`.
- There are two depths, `sub_f0` and `sub_f1`, with `sub_f0` being above `sub_f1`.
- The diver `sub_p0` has a launch depth of `sub_f1` and a target depth of `sub_f0`.
- The submersible is at depth `sub_f0`.

Your goal is to rescue the diver `sub_p0`, which means:
- The diver must be docked out at their target depth `sub_f0`.