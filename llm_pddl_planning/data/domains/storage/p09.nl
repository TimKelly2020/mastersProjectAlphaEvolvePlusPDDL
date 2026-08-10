You are managing a storage facility with hoists that move crates between store areas, depots, and transit areas.

The facility is structured as follows:
- There are two rows of store areas in depot0, with three store areas in each row (depot0-1-1 to depot0-1-3 and depot0-2-1 to depot0-2-3).
- There is a transit area named loadarea that serves as an access point to the depot.
- The store areas are connected to each other and to the transit area in a specific pattern.
- There are three hoists (hoist0, hoist1, hoist2) and three crates (crate0, crate1, crate2).
- There is an additional container area (container0) with three store areas (container-0-0 to container-0-2) where the crates are initially located.

Initially:
- The store areas within depot0 are connected as follows:
  - depot0-1-1 is connected to depot0-2-1 and depot0-1-2.
  - depot0-1-2 is connected to depot0-2-2, depot0-1-3, and depot0-1-1.
  - depot0-1-3 is connected to depot0-2-3 and depot0-1-2.
  - depot0-2-1 is connected to depot0-1-1 and depot0-2-2.
  - depot0-2-2 is connected to depot0-1-2, depot0-2-3, and depot0-2-1.
  - depot0-2-3 is connected to depot0-1-3 and depot0-2-2.
- The store areas in container0 are connected to the transit area loadarea.
- The transit area loadarea is also connected to depot0-2-2.
- Each store area in depot0 is marked as being within depot0.
- Each store area in container0 is marked as being within container0.
- Crates crate0, crate1, and crate2 are initially on store areas container-0-0, container-0-1, and container-0-2, respectively.
- All crates are considered to be in container0.
- Store areas depot0-2-1, depot0-1-2, and depot0-1-3 are clear.
- Hoist0 is at depot0-2-2 and available.
- Hoist1 is at depot0-1-1 and available.
- Hoist2 is at depot0-2-3 and available.

Your goal is to ensure that:
- Crate0 is in depot0.
- Crate1 is in depot0.
- Crate2 is in depot0.

This means that all crates must be moved from their initial locations in container0 to any of the store areas within depot0.