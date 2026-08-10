You are managing a museum storage system with curators responsible for moving relics between various halls, galleries, and vaults.

Initially:
- There are two relics, museum_relic0 and museum_relic1, which are on vault halls museum_container-0-0 and museum_container-0-1, respectively.
- Both relics are within a container called museum_container0.
- There are two curators, museum_curator-raise0 and museum_curator-raise1, located at museum_gallery0-1-1 and museum_gallery0-1-2, respectively, and both are available.
- The museum consists of a gallery called museum_gallery0, which includes four vault halls: museum_gallery0-1-1, museum_gallery0-1-2, museum_gallery0-2-1, and museum_gallery0-2-2.
- The vault halls museum_gallery0-2-2 and museum_gallery0-2-1 are vacant.
- There is a corridor hall called museum_loadhall connected to the museum.
- The following connections exist between the vault halls and other areas:
  - museum_gallery0-1-1 is connected to museum_gallery0-2-1 and museum_gallery0-1-2.
  - museum_gallery0-1-2 is connected to museum_gallery0-2-2 and museum_gallery0-1-1.
  - museum_gallery0-2-1 is connected to museum_gallery0-1-1, museum_gallery0-2-2, and museum_loadhall.
  - museum_gallery0-2-2 is connected to museum_gallery0-1-2 and museum_gallery0-2-1.
  - museum_loadhall is connected to museum_container-0-0, museum_container-0-1, and museum_gallery0-2-1.
  - museum_container-0-0 and museum_container-0-1 are connected to museum_loadhall and are within museum_container0.

Your goal is to ensure that both relics, museum_relic0 and museum_relic1, are within the museum_gallery0.