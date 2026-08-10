You are managing a museum storage system with curators responsible for moving relics between vault halls, galleries, and corridors.

The museum consists of a gallery named museum_gallery0, a container named museum_container0, and a corridor hall named museum_loadhall. There are also individual vault halls within the container and gallery.

Initially:
- Vault halls museum_gallery0-1-1, museum_gallery0-1-2, museum_gallery0-1-3, museum_gallery0-2-1, museum_gallery0-2-2, and museum_gallery0-2-3 are connected in a grid pattern, allowing movement between adjacent vault halls.
- The vault halls are all within museum_gallery0.
- Relics museum_relic0, museum_relic1, and museum_relic2 are on vault halls museum_container-0-0, museum_container-0-1, and museum_container-0-2 respectively, and these vault halls are within museum_container0.
- The corridor hall museum_loadhall is connected to vault halls museum_container-0-0, museum_container-0-1, and museum_container-0-2, as well as to museum_gallery0-2-2.
- Vault halls museum_gallery0-2-1, museum_gallery0-1-2, and museum_gallery0-1-3 are vacant.
- Curators museum_curator-raise0, museum_curator-raise1, and museum_curator-raise2 are at vault halls museum_gallery0-2-2, museum_gallery0-1-1, and museum_gallery0-2-3 respectively, and they are all available.

Your goal is to ensure that:
- Relic museum_relic0 is within museum_gallery0.
- Relic museum_relic1 is within museum_gallery0.
- Relic museum_relic2 is within museum_gallery0.

This means that all relics must be moved from their initial vault halls within museum_container0 to any vault hall within museum_gallery0.