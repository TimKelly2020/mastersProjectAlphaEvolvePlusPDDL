You are managing a storage facility with hoists that move crates between store areas, depots, and transit areas.

The facility includes:
- A depot named depot0, which has two store areas: depot0-1-1 and depot0-1-2.
- A transit area named loadarea that serves as an access point to the depot.
- A container named container0, which has a store area named container-0-0.
- Two hoists named hoist0 and hoist1.
- A crate named crate0.

The store areas, transit areas, and depots are connected as follows:
- Store areas depot0-1-1 and depot0-1-2 are connected to each other.
- Store area container-0-0 is connected to the transit area loadarea.
- Store area depot0-1-1 is connected to the transit area loadarea.

Initially:
- Crate0 is on store area container-0-0 and is considered to be in container0.
- Store area container-0-0 is within container0.
- Store areas depot0-1-1 and depot0-1-2 are within depot0.
- Hoist0 is at store area depot0-1-1 and is available.
- Hoist1 is at store area depot0-1-2 and is available.

Your goal is to ensure that:
- Crate0 is in depot0.