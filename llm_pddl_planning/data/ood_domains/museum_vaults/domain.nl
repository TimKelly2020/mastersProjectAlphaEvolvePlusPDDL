The museum storage domain is designed to manage the movement and placement of relics within a museum by curators. The museum consists of various halls, galleries, and vaults, and the curators are responsible for raising and lowering relics, escorting them between locations, and ensuring that relics are placed in compatible locations.

The actions defined in this domain include:

1. museum_raise: This action allows a curator to raise a relic from a vault hall to a hall. The preconditions are that the vault hall and hall are connected, the curator is at the hall, the curator is available, the relic is on the vault hall, and the vault hall is within a certain place. The effect is that the relic is no longer on the vault hall, the vault hall becomes vacant, the curator is no longer available and is now raising the relic, and the relic is no longer in the place.

2. museum_lower: This action allows a curator to lower a relic into a vault hall from a hall. The preconditions are that the vault hall and hall are connected, the curator is at the hall, the curator is raising the relic, the vault hall is vacant, and the vault hall is within a certain place. The effect is that the curator is no longer raising the relic, the curator becomes available, the vault hall is no longer vacant, the relic is now on the vault hall, and the relic is in the place.

3. museum_escort: This action allows a curator to escort a relic from one vault hall to another. The preconditions are that the curator is at the starting vault hall, the destination vault hall is vacant, and the two vault halls are connected. The effect is that the curator is no longer at the starting vault hall but is now at the destination vault hall, the destination vault hall is no longer vacant, and the starting vault hall becomes vacant.

4. museum_exit-vault: This action allows a curator to exit a vault hall to a corridor hall. The preconditions are that the curator is at the vault hall and the vault hall is connected to the corridor hall. The effect is that the curator is no longer at the vault hall but is now at the corridor hall, and the vault hall becomes vacant.

5. museum_enter-vault: This action allows a curator to enter a vault hall from a corridor hall. The preconditions are that the curator is at the corridor hall, the corridor hall is connected to the vault hall, and the vault hall is vacant. The effect is that the curator is no longer at the corridor hall but is now at the vault hall, and the vault hall is no longer vacant.

These actions are used to manage the storage and display of relics within the museum, ensuring that they are placed in the correct galleries and vaults as per the requirements of the museum's layout and the relics' compatibility.