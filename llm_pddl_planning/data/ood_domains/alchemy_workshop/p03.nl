You are an alchemist tasked with creating various potions using glyphs, containers, reagents, fountains, and a cauldron.

Initially:
- There is one cauldron (alc_cauldron1) and sixteen vials (alc_vial1 through alc_vial16) on the altar.
- There are five fountains (alc_fountain1 through alc_fountain5), each dispensing a unique reagent (alc_reagent1 through alc_reagent5).
- The cauldron and all vials are pure and empty.
- There are two glyphs (alc_left and alc_right), both capable of draining.
- The cauldron is at level 0 (alc_l0), and there are two more levels defined (alc_l1 and alc_l2) with a next-level relationship between them.
- Eleven potions (alc_potion1 through alc_potion11) are defined, each requiring two specific reagents as parts to be brewed.

Your goal is to achieve the following configuration:
- Vial alc_vial1 must be imbued with potion alc_potion7.
- Vial alc_vial2 must be imbued with potion alc_potion5.
- Vial alc_vial3 must be imbued with potion alc_potion8.
- Vial alc_vial4 must be imbued with potion alc_potion1.
- Vial alc_vial5 must be imbued with potion alc_potion9.
- Vial alc_vial6 must be imbued with potion alc_potion3.
- Vial alc_vial7 must be imbued with potion alc_potion11.
- Vial alc_vial8 must be imbued with potion alc_potion10.
- Vial alc_vial9 must be imbued with potion alc_potion4.
- Vial alc_vial10 must be imbued with potion alc_potion6.
- Vial alc_vial11 must be imbued with potion alc_potion2.
- Vial alc_vial12 must be imbued with potion alc_potion6.
- Vial alc_vial13 must be imbued with potion alc_potion4.
- Vial alc_vial14 must be imbued with potion alc_potion7.
- Vial alc_vial15 must be imbued with potion alc_potion1.

To achieve these goals, you will need to perform a series of actions such as invoking glyphs to pick up containers, stowing containers back on the altar, infusing and reinfusing vials with reagents, draining and purifying vials and the cauldron, pouring vial contents into the cauldron, decanting vials into the cauldron and vice versa, and brewing potions in the cauldron.