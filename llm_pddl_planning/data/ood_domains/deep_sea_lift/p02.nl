You are operating a submersible vehicle tasked with rescuing a diver at different depths in the ocean.

The submersible can perform the following actions:
- Dock a diver into the submersible if they are at the same depth and it is the diver's launch depth.
- Dock a diver out of the submersible at their target depth, effectively rescuing them.
- Ascend from a lower depth to a higher depth.
- Descend from a higher depth to a lower depth.

Initially:
- There is one diver named sub_p0.
- There are two depths: sub_f0 and sub_f1, with sub_f0 being above sub_f1.
- The diver sub_p0 has a launch depth of sub_f1 and a target depth of sub_f0.
- The submersible is currently at depth sub_f0.

Your goal is to rescue the diver sub_p0, which means:
- The diver must be docked out at their target depth sub_f0.