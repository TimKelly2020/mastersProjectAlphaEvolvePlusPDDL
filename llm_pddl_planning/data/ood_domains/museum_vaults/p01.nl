You are managing a museum curator responsible for the movement and placement of relics within a museum.

The museum consists of various halls, galleries, and vaults. The curator can raise relics from vault halls to halls, lower relics into vault halls from halls, escort relics between vault halls, and move between vault halls and corridor halls.

Initially:
- Vault hall museum_gallery0-1-1 is within gallery museum_gallery0.
- Relic museum_relic0 is on vault hall museum_container-0-0.
- Relic museum_relic0 is within container museum_container0.
- Vault hall museum_container-0-0 is within container museum_container0.
- Vault hall museum_container-0-0 is connected to corridor hall museum_loadhall.
- Corridor hall museum_loadhall is connected to vault hall museum_container-0-0.
- Vault hall museum_gallery0-1-1 is connected to corridor hall museum_loadhall.
- Corridor hall museum_loadhall is connected to vault hall museum_gallery0-1-1.
- Curator museum_curator-raise0 is at vault hall museum_gallery0-1-1.
- Curator museum_curator-raise0 is available.

Your goal is to ensure that:
- Relic museum_relic0 is within gallery museum_gallery0.