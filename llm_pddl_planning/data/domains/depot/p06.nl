You are managing logistics operations within a depot, which involves coordinating trucks, hoists, and crates.

The depot environment includes the following objects:
- Three places: depot0, distributor0, and distributor1.
- Two trucks: truck0 and truck1.
- Three pallets: pallet0, pallet1, and pallet2, which are surfaces that can hold crates.
- Fifteen crates: crate0 through crate14.
- Three hoists: hoist0, hoist1, and hoist2.

Initially:
- Pallets pallet0, pallet1, and pallet2 are at depot0, distributor0, and distributor1, respectively.
- Crates crate11, crate14, and crate10 are clear and on pallet0, pallet1, and pallet2, respectively.
- Trucks truck0 and truck1 are at distributor1 and depot0, respectively.
- Hoists hoist0, hoist1, and hoist2 are at depot0, distributor0, and distributor1, respectively, and all are available.
- Crates crate0 through crate14 are distributed across the depot and distributors, with specific stacking arrangements:
  - Crate0 is on pallet2 at distributor1.
  - Crate1 is on pallet0 at depot0.
  - Crate2 is on crate0 at distributor1.
  - Crate3 is on pallet1 at distributor0.
  - Crate4 is on crate3 at distributor0.
  - Crate5 is on crate2 at distributor1.
  - Crate6 is on crate1 at depot0.
  - Crate7 is on crate4 at distributor0.
  - Crate8 is on crate7 at distributor0.
  - Crate9 is on crate8 at distributor0.
  - Crate10 is on crate5 at distributor1.
  - Crate11 is on crate6 at depot0.
  - Crate12 is on crate9 at distributor0.
  - Crate13 is on crate12 at distributor0.
  - Crate14 is on crate13 at distributor0.
- All crates are considered surfaces, and all places (depot0, distributor0, and distributor1) are defined.

Your goal is to rearrange the crates to achieve the following configuration:
- Crate0 is on crate8.
- Crate1 is on crate9.
- Crate2 is on crate1.
- Crate3 is on crate12.
- Crate4 is on crate11.
- Crate5 is on crate0.
- Crate8 is on pallet0.
- Crate9 is on pallet1.
- Crate10 is on crate4.
- Crate11 is on crate5.
- Crate12 is on pallet2.

All other conditions from the initial state that are not explicitly mentioned in the goal remain unchanged.