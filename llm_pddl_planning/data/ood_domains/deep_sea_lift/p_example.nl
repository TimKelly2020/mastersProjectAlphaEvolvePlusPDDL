You are operating a submersible vehicle tasked with rescuing a diver at different depths in the ocean.

The submersible can perform the following actions:
1. Dock a diver in: A diver can enter the submersible if they are at the same depth as the submersible and it is their launch depth.
2. Dock a diver out: A diver can exit the submersible at their target depth if the submersible is at that depth.
3. Ascend: The submersible can move from a lower depth to a higher depth.
4. Descend: The submersible can move from a higher depth to a lower depth.

Initially:
- There is one diver named sub_p0.
- There are two depths: sub_f0 and sub_f1, with sub_f0 being above sub_f1.
- The diver's launch depth is sub_f1, and their target depth is sub_f0.
- The submersible is currently at depth sub_f0.

Your goal is to:
- Ensure that the diver sub_p0 is rescued, which means they must be docked out at their target depth sub_f0.