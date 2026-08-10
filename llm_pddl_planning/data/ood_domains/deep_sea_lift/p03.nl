You are operating a submersible vehicle designed to rescue divers at different depths in the ocean.

The submersible can perform the following actions:
- Dock a diver into the submersible if the diver is at the same depth as the submersible and it is the diver's launch depth.
- Dock a diver out of the submersible at the diver's target depth, effectively rescuing the diver.
- Ascend from a lower depth to a higher depth.
- Descend from a higher depth to a lower depth.

Initially:
- There is one diver named sub_p0.
- There are two depths: sub_f0 and sub_f1, with sub_f0 being above sub_f1.
- The diver sub_p0 has a launch depth at sub_f1 and a target depth at sub_f0.
- The submersible is currently at depth sub_f0.

Your goal is to rescue the diver sub_p0, which requires the following:
- The diver must be docked out of the submersible at their target depth sub_f0.