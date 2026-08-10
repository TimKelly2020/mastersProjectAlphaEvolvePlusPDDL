You are managing a museum storage system with curators responsible for moving relics between vault halls, galleries, and corridors.

The museum consists of a gallery named museum_gallery0, a container named museum_container0, and a corridor hall named museum_loadhall. There are also individual vault halls within the gallery and container.

Initially:
- The vault halls museum_gallery0-1-1, museum_gallery0-1-2, museum_gallery0-1-3, museum_gallery0-2-1, museum_gallery0-2-2, and museum_gallery0-2-3 are all connected to each other in a grid pattern.
- The vault halls museum_container-0-0, museum_container-0-1, and museum_container-0-2 are connected to the corridor hall museum_loadhall.
- The corridor hall museum_loadhall is connected to the vault hall museum_gallery0-2-1.
- The vault halls museum_gallery0-1-1, museum_gallery0-1-2, museum_gallery0-1-3, museum_gallery0-2-1, museum_gallery0-2-2, and museum_gallery0-2-3 are all within the gallery museum_gallery0.
- The vault halls museum_container-0-0, museum_container-0-1, and museum_container-0-2 are all within the container museum_container0.
- The relics museum_relic0, museum_relic1, and museum_relic2 are on the vault halls museum_container-0-0, museum_container-0-1, and museum_container-0-2, respectively, and are within the container museum_container0.
- The vault halls museum_gallery0-1-1, museum_gallery0-1-2, museum_gallery0-2-3, museum_gallery0-2-1, and museum_gallery0-2-2 are vacant.
- The curator museum_curator-raise0 is at the vault hall museum_gallery0-1-3 and is available.

Your goal is to ensure that:
- The relic museum_relic0 is within the gallery museum_gallery0.
- The relic museum_relic1 is within the gallery museum_gallery0.
- The relic museum_relic2 is within the gallery museum_gallery0.

This means that all three relics must be moved from their initial positions within the container museum_container0 to any position within the gallery museum_gallery0.