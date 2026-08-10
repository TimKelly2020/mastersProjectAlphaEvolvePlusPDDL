You are managing a museum storage system with a curator responsible for the movement and placement of relics within the museum.

The museum consists of galleries, vault halls, and a corridor hall. The curator can raise relics from vault halls to halls, lower them back, escort them between vault halls, and move between vault halls and the corridor hall.

Initially:
- There are connections between various vault halls within gallery0, and between the vault halls and the loadhall (corridor hall).
- The vault halls museum_gallery0-1-1 to museum_gallery0-2-4 are all within museum_gallery0.
- Relics museum_relic0 to museum_relic3 are on vault halls museum_container-0-0 to museum_container-0-3, respectively.
- All relics are within museum_container0.
- The vault halls museum_container-0-0 to museum_container-0-3 are within museum_container0.
- The loadhall is connected to each of the vault halls museum_container-0-0 to museum_container-0-3.
- The loadhall is also connected to museum_gallery0-2-3.
- The vault halls museum_gallery0-2-4, museum_gallery0-1-2, museum_gallery0-1-3, museum_gallery0-1-4, museum_gallery0-2-1, museum_gallery0-2-2, and museum_gallery0-2-3 are vacant.
- The curator museum_curator-raise0 is at museum_gallery0-1-1 and is available.

Your goal is to ensure that:
- All relics museum_relic0 to museum_relic3 are within museum_gallery0.