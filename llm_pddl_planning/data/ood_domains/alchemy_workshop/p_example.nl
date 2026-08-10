You are an alchemist tasked with creating various potions using glyphs, containers, reagents, fountains, and a cauldron. You can invoke glyphs to pick up containers, stow containers back on the altar, infuse and reinfuse vials with reagents, drain and purify vials and cauldrons, pour vial contents into cauldrons, brew potions in cauldrons, and decant potions from cauldrons into vials.

Initially:
- There is one cauldron (alc_cauldron1) and sixteen vials (alc_vial1 to alc_vial16) all placed on the altar.
- There are five fountains (alc_fountain1 to alc_fountain5), each dispensing a unique reagent (alc_reagent1 to alc_reagent5).
- The cauldron and all vials are pure and empty.
- There are two glyphs (alc_left and alc_right) that are able to drain.
- The cauldron is at level alc_l0, and there is a level sequence from alc_l0 to alc_l1 and then to alc_l2.
- The potions (alc_potion1 to alc_potion11) are made up of different parts of reagents:
  - alc_potion1, alc_potion2, and alc_potion4 to alc_potion11 each require two specific reagents as parts to be brewed.

Your goal is to achieve the following configuration:
- Vials alc_vial1 to alc_vial11 must be imbued with specific potions (alc_potion4, alc_potion3, alc_potion6, alc_potion1, alc_potion8, alc_potion9, alc_potion7, alc_potion11, alc_potion2, alc_potion10, and alc_potion5 respectively).
- Vial alc_vial12 must be imbued with reagent alc_reagent3.
- Vials alc_vial13 and alc_vial14 must be imbued with potion alc_potion8 and alc_potion11 respectively.
- Vials alc_vial15 must be imbued with potion alc_potion1.