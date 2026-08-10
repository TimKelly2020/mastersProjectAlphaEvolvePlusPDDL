You are managing curators in a museum responsible for the movement and placement of relics within various halls, galleries, and vaults.

Initially:
- There are two relics, museum_relic0 and museum_relic1, which are on vault halls museum_container-0-0 and museum_container-0-1, respectively.
- Both relics are within a container called museum_container0.
- There are four vault halls within museum_gallery0: museum_gallery0-1-1, museum_gallery0-1-2, museum_gallery0-2-1, and museum_gallery0-2-2.
- The vault halls are connected as follows:
  - museum_gallery0-1-1 is connected to museum_gallery0-2-1 and museum_gallery0-1-2.
  - museum_gallery0-1-2 is connected to museum_gallery0-1-1 and museum_gallery0-2-2.
  - museum_gallery0-2-1 is connected to museum_gallery0-1-1, museum_gallery0-2-2, and museum_loadhall.
  - museum_gallery0-2-2 is connected to museum_gallery0-1-2 and museum_gallery0-2-1.
- The corridor hall museum_loadhall is connected to both museum_container-0-0 and museum_container-0-1, as well as to museum_gallery0-2-1.
- Vault hall museum_gallery0-2-1 is vacant.
- There are three curators: museum_curator-raise0, museum_curator-raise1, and museum_curator-raise2.
- Curator museum_curator-raise0 is at museum_gallery0-1-1 and is available.
- Curator museum_curator-raise1 is at museum_gallery0-1-2 and is available.
- Curator museum_curator-raise2 is at museum_gallery0-2-2 and is available.

Your goal is to ensure that:
- Relic museum_relic0 is within museum_gallery0.
- Relic museum_relic1 is within museum_gallery0.