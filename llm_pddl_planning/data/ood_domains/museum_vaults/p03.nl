You are managing a museum with curators responsible for moving relics between various halls, galleries, and vaults.

Initially:
- There are three vault halls named museum_gallery0-1-1, museum_gallery0-1-2, and museum_gallery0-1-3, and one container named museum_container-0-0.
- There are three curators named museum_curator-raise0, museum_curator-raise1, and museum_curator-raise2.
- There is one relic named museum_relic0 and one container named museum_container0.
- There is one gallery named museum_gallery0 and one corridor hall named museum_loadhall.
- The vault halls museum_gallery0-1-1, museum_gallery0-1-2, and museum_gallery0-1-3 are connected in a sequence.
- The vault hall museum_gallery0-1-1 is inside museum_gallery0.
- The vault hall museum_gallery0-1-2 is inside museum_gallery0 and connected to museum_loadhall.
- The vault hall museum_gallery0-1-3 is inside museum_gallery0.
- The relic museum_relic0 is on museum_container-0-0 and inside museum_container0.
- The container museum_container-0-0 is inside museum_container0 and connected to museum_loadhall.
- The corridor hall museum_loadhall is connected to museum_container-0-0 and museum_gallery0-1-2.
- Curator museum_curator-raise0 is at museum_gallery0-1-2 and is available.
- Curator museum_curator-raise1 is at museum_gallery0-1-3 and is available.
- Curator museum_curator-raise2 is at museum_gallery0-1-1 and is available.

Your goal is to ensure that:
- The relic museum_relic0 is inside museum_gallery0.