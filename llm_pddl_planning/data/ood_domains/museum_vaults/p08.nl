You are managing a museum storage system with curators responsible for moving relics between vault halls, galleries, and corridors.

The museum consists of a gallery named museum_gallery0, a corridor hall named museum_loadhall, and a container area named museum_container0. There are also individual vault halls within the container area, namely museum_container-0-0, museum_container-0-1, and museum_container-0-2. Two curators, museum_curator-raise0 and museum_curator-raise1, are available to perform tasks such as raising, lowering, and escorting relics.

Initially:
- The vault halls are connected in the following manner:
  - museum_gallery0-1-1 is connected to museum_gallery0-2-1 and museum_gallery0-1-2.
  - museum_gallery0-1-2 is connected to museum_gallery0-2-2, museum_gallery0-1-3, and museum_gallery0-1-1.
  - museum_gallery0-1-3 is connected to museum_gallery0-2-3 and museum_gallery0-1-2.
  - museum_gallery0-2-1 is connected to museum_gallery0-1-1 and museum_gallery0-2-2.
  - museum_gallery0-2-2 is connected to museum_gallery0-1-2, museum_gallery0-2-3, and museum_gallery0-2-1.
  - museum_gallery0-2-3 is connected to museum_gallery0-1-3, museum_gallery0-2-2, and museum_loadhall.
  - museum_loadhall is connected to museum_container-0-0, museum_container-0-1, museum_container-0-2, and museum_gallery0-2-3.
- The vault halls museum_gallery0-1-1, museum_gallery0-1-2, museum_gallery0-2-3, and museum_gallery0-2-1 are vacant.
- Relics museum_relic0, museum_relic1, and museum_relic2 are on vault halls museum_container-0-0, museum_container-0-1, and museum_container-0-2, respectively.
- All relics and their respective vault halls are within the museum_container0.
- Curator museum_curator-raise0 is available and at museum_gallery0-2-2.
- Curator museum_curator-raise1 is available and at museum_gallery0-1-3.

Your goal is to ensure that:
- Relic museum_relic0 is within museum_gallery0.
- Relic museum_relic1 is within museum_gallery0.
- Relic museum_relic2 is within museum_gallery0.

This means that all relics must be moved from their initial vault halls to the gallery museum_gallery0.