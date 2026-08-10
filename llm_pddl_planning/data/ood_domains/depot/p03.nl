You are managing logistics operations within a smaller depot environment, involving the movement of trucks, the lifting and dropping of crates by hoists, and the loading and unloading of crates onto trucks.

Initially:
- There are 3 pallets (pallet0 to pallet2) and 6 crates (crate0 to crate5), each pallet and crate is at a specific depot or distributor.
- Pallet0 is at depot0 with crate1 on it, which is clear.
- Pallet1 is at distributor0 with crate4 on it, which is clear.
- Pallet2 is at distributor1 with crate5 on it, which is clear.
- Crate0 is on pallet1 at distributor0.
- Crate3 is on top of crate0 at distributor0.
- Crate4 is on top of crate3 at distributor0.
- Crate2 is on pallet2 at distributor1.
- Crate5 is on top of crate2 at distributor1.
- There are 2 trucks (truck0 and truck1) at depot0 and distributor0 respectively.
- There are 3 hoists (hoist0 to hoist2) available at depot0, distributor0, and distributor1.
- There are 3 places defined as depot0, distributor0, and distributor1.

Your goal is to rearrange the crates such that:
- Crate0 is on top of crate1.
- Crate1 is on pallet2.
- Crate2 is on pallet0.
- Crate3 is on top of crate2.
- Crate4 is on pallet1.
- Crate5 is on top of crate0.

To achieve these goals, you can use the actions to drive trucks between places, lift crates from surfaces, drop crates onto surfaces, load crates onto trucks, and unload crates from trucks.