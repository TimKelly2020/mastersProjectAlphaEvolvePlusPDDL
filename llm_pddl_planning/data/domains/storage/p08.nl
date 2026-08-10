You are managing a storage facility with hoists that move crates between store areas, depots, and transit areas.

The facility includes:
- A single depot named depot0.
- A transit area named loadarea.
- Store areas within depot0: depot0-1-1, depot0-1-2, depot0-1-3, depot0-2-1, depot0-2-2, and depot0-2-3.
- Additional store areas named container-0-0, container-0-1, and container-0-2, which are part of a container named container0.
- Two hoists named hoist0 and hoist1.
- Three crates named crate0, crate1, and crate2.

Initially:
- The store areas are connected as follows:
  - depot0-1-1 is connected to depot0-2-1 and depot0-1-2.
  - depot0-1-2 is connected to depot0-2-2, depot0-1-3, and depot0-1-1.
  - depot0-1-3 is connected to depot0-2-3 and depot0-1-2.
  - depot0-2-1 is connected to depot0-1-1 and depot0-2-2.
  - depot0-2-2 is connected to depot0-1-2, depot0-2-3, and depot0-2-1.
  - depot0-2-3 is connected to depot0-1-3, depot0-2-2, and loadarea.
  - container-0-0, container-0-1, and container-0-2 are each connected to loadarea and vice versa.
- The store areas depot0-1-1, depot0-1-2, depot0-2-3, and depot0-2-1 are clear.
- Crates are on the following store areas:
  - crate0 is on container-0-0.
  - crate1 is on container-0-1.
  - crate2 is on container-0-2.
- Crates crate0, crate1, and crate2 are all considered to be in container0.
- Store areas container-0-0, container-0-1, and container-0-2 are in container0.
- Store areas depot0-1-1, depot0-1-2, depot0-1-3, depot0-2-1, depot0-2-2, and depot0-2-3 are in depot0.
- Hoist0 is at depot0-2-2 and is available.
- Hoist1 is at depot0-1-3 and is available.

Your goal is to ensure that:
- Crate0 is in depot0.
- Crate1 is in depot0.
- Crate2 is in depot0.