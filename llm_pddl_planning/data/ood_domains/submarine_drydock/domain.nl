The dock_drydock domain simulates operations in a dockyard where submarines, artifacts, and other equipment are moved, hoisted, and stowed using winches and platforms. The domain includes actions for sailing (moving) submarines between berths, hoisting up and lowering artifacts using winches, and stowing or unstowing artifacts in submarines.

The actions defined in this domain include:

1. dock_sail: This action allows a submarine to move from one berth to another. The preconditions are that the submarine is at the starting berth, and both the starting and destination berths are defined as such. The effect is that the submarine is now at the destination berth and no longer at the starting berth.

2. dock_hoist-up: This action is used to hoist up an artifact from a berth using a winch. The preconditions are that the winch and artifact are at the same berth, the winch is available, the artifact is on a platform, and the platform is vacant. The effect is that the artifact is now being hoisted up by the winch, the platform becomes vacant, the artifact is no longer at the berth, and the winch is no longer available.

3. dock_lower: This action lowers an artifact that has been hoisted up back onto a platform at a berth. The preconditions are that the winch is at the berth, the platform is at the berth and vacant, and the artifact is being hoisted up by the winch. The effect is that the winch becomes available, the artifact is now at the berth and on the platform, the platform is no longer vacant, and the artifact is no longer being hoisted up.

4. dock_stow: This action stows an artifact inside a submarine. The preconditions are that the winch is at the berth with the submarine, the artifact is being hoisted up by the winch, and the winch is available. The effect is that the artifact is now inside the submarine, and the winch becomes available again.

5. dock_unstow: This action unstows an artifact from inside a submarine. The preconditions are that the winch is at the berth with the submarine, the artifact is inside the submarine, and the winch is available. The effect is that the artifact is now being hoisted up by the winch, and it is no longer inside the submarine.

These actions allow for the manipulation of artifacts and submarines within the dockyard to achieve various configurations as specified by the problem's goals.