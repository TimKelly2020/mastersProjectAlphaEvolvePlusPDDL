You are managing a storage facility with hoists that move crates between store areas, depots, and transit areas.

Initially:
- There are two hoists, hoist0 and hoist1.
- There are two crates, crate0 and crate1.
- There are six store areas: depot0-1-1, depot0-1-2, depot0-2-1, depot0-2-2, container-0-0, and container-0-1.
- There is one depot, depot0, and one transit area, loadarea.
- The store areas depot0-1-1 and depot0-1-2 are within depot0.
- The store areas depot0-2-1 and depot0-2-2 are within depot0.
- The store areas container-0-0 and container-0-1 are within container0.
- Crate0 is on store area container-0-0 and is considered to be in container0.
- Crate1 is on store area container-0-1 and is considered to be in container0.
- The store areas depot0-2-2 and depot0-2-1 are clear.
- Hoist0 is at store area depot0-1-1 and is available.
- Hoist1 is at store area depot0-1-2 and is available.
- The following connections exist between areas:
  - depot0-1-1 is connected to depot0-2-1 and depot0-1-2.
  - depot0-1-2 is connected to depot0-2-2 and depot0-1-1.
  - depot0-2-1 is connected to depot0-1-1, depot0-2-2, and loadarea.
  - depot0-2-2 is connected to depot0-1-2 and depot0-2-1.
  - container-0-0 is connected to loadarea.
  - container-0-1 is connected to loadarea.
  - loadarea is connected to depot0-2-1, container-0-0, and container-0-1.

Your goal is to ensure that:
- Crate0 is in depot0.
- Crate1 is in depot0.