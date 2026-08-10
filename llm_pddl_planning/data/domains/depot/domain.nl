The depot domain is a planning domain that simulates the logistics operations within a depot, including the movement of trucks, the lifting and dropping of crates by hoists, and the loading and unloading of crates onto trucks.

The actions defined in this domain include:

1. drive: This action allows a truck to move from one place to another. The preconditions are that the truck is at the starting place, and both the starting and destination places are defined as places. The effect is that the truck is no longer at the starting place and is now at the destination place.

2. lift: This action allows a hoist to lift a crate from a surface at a place. The preconditions are that the hoist is at the place, the crate is on the surface and at the same place, the surface is clear, and the hoist is available. The effect is that the hoist is now lifting the crate, the surface is clear, the crate is no longer at the place, the crate is no longer clear, and the hoist is no longer available.

3. drop: This action allows a hoist to drop a crate onto a surface at a place. The preconditions are that the hoist is at the place, the surface is at the place and clear, and the hoist is lifting the crate. The effect is that the hoist is available, the crate is at the place, the crate is clear, the crate is on the surface, the hoist is no longer lifting the crate, and the surface is no longer clear.

4. load: This action allows a hoist to load a crate onto a truck at a place. The preconditions are that the hoist is at the place, the truck is at the place, and the hoist is lifting the crate. The effect is that the crate is in the truck, and the hoist is available.

5. unload: This action allows a hoist to unload a crate from a truck at a place. The preconditions are that the hoist is at the place, the truck is at the place, the hoist is available, and the crate is in the truck. The effect is that the hoist is lifting the crate, and the crate is no longer in the truck.

These actions allow for the modeling of complex logistics tasks involving the movement and storage of crates in a depot environment.