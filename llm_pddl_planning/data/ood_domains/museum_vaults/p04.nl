You are managing the movement and placement of relics within a museum, ensuring that they are stored and displayed correctly.

The museum consists of galleries, vault halls, and a corridor hall. Curators can raise relics from vault halls to halls, lower them back into vault halls, escort relics between vault halls, and move between vault halls and the corridor hall.

Initially:
- Vault halls museum_gallery0-1-1, museum_gallery0-1-2, museum_gallery0-2-1, and museum_gallery0-2-2 are connected to each other in a grid pattern.
- Vault halls museum_gallery0-1-1, museum_gallery0-1-2, museum_gallery0-2-1, and museum_gallery0-2-2 are all within museum_gallery0.
- Relic museum_relic0 is on museum_container-0-0, and relic museum_relic1 is on museum_container-0-1.
- Both relics museum_relic0 and museum_relic1 are within museum_container0.
- Vault halls museum_container-0-0 and museum_container-0-1 are within museum_container0.
- The corridor hall museum_loadhall is connected to vault halls museum_container-0-0 and museum_container-0-1.
- Vault hall museum_gallery0-2-1 is connected to the corridor hall museum_loadhall.
- Vault halls museum_gallery0-2-2, museum_gallery0-1-2, and museum_gallery0-2-1 are vacant.
- Curator museum_curator-raise0 is at vault hall museum_gallery0-1-1 and is available.

Your goal is to ensure that:
- Relic museum_relic0 is within museum_gallery0.
- Relic museum_relic1 is within museum_gallery0.