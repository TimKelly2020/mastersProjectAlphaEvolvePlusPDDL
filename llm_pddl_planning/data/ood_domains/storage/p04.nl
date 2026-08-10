You control a hoist in a storage facility tasked with moving crates to their designated depots.

The facility is divided into store areas, transit areas, and depots. Crates are stored on surfaces within these areas, and hoists are used to lift and move the crates between different locations.

Initially:
- There are two depots named depot0-1-1, depot0-1-2, depot0-2-1, and depot0-2-2, all of which are within depot0.
- There are two containers named container-0-0 and container-0-1, both within container0.
- There are two crates named crate0 and crate1, where crate0 is on container-0-0 and crate1 is on container-0-1. Both crates are considered to be in container0.
- The hoist named hoist0 is at store area depot0-1-1 and is available.
- The store areas depot0-2-2, depot0-1-2, and depot0-2-1 are clear.
- The transit area is named loadarea.
- The following connections exist between areas:
  - depot0-1-1 is connected to depot0-2-1 and depot0-1-2.
  - depot0-1-2 is connected to depot0-2-2 and depot0-1-1.
  - depot0-2-1 is connected to depot0-1-1, depot0-2-2, and loadarea.
  - depot0-2-2 is connected to depot0-1-2 and depot0-2-1.
  - container-0-0 is connected to loadarea.
  - container-0-1 is connected to loadarea.
  - loadarea is connected to container-0-0, container-0-1, and depot0-2-1.

Your goal is to achieve the following:
- Crate0 must be in depot0.
- Crate1 must be in depot0.

To accomplish this, you can use the hoist to lift and drop crates, move between store areas within the same depot, and go in and out between store areas and the transit area.