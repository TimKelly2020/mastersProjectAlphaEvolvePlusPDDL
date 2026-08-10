You are an alchemist tasked with creating various potions using glyphs, containers, reagents, fountains, and a cauldron.

Initially:
- There is one cauldron (alc_cauldron1) and sixteen vials (alc_vial1 to alc_vial16), all of which are on the altar, pure, and empty.
- There are five fountains (alc_fountain1 to alc_fountain5), each dispensing a unique reagent (alc_reagent1 to alc_reagent5).
- There are two glyphs (alc_left and alc_right), both capable of draining.
- The cauldron is at level 0 (alc_l0) and can be increased to levels 1 (alc_l1) and 2 (alc_l2) through a defined sequence.
- Eleven potions (alc_potion1 to alc_potion11) can be created, each requiring a combination of two specific reagents.
- The cauldron is empty, pure, and at level 0.

Your goal is to achieve the following:
- Vial alc_vial1 must be imbued with potion alc_potion11.
- Vial alc_vial2 must be imbued with potion alc_potion6.
- Vial alc_vial3 must be imbued with potion alc_potion7.
- Vial alc_vial4 must be imbued with potion alc_potion8.
- Vial alc_vial5 must be imbued with potion alc_potion10.
- Vial alc_vial6 must be imbued with potion alc_potion9.
- Vial alc_vial7 must be imbued with potion alc_potion1.
- Vial alc_vial8 must be imbued with potion alc_potion3.
- Vial alc_vial9 must be imbued with potion alc_potion2.
- Vial alc_vial10 must be imbued with potion alc_potion5.
- Vial alc_vial11 must be imbued with potion alc_potion4.
- Vial alc_vial12 must be imbued with potion alc_potion3.
- Vial alc_vial13 must be imbued with potion alc_potion5.
- Vial alc_vial14 must be imbued with reagent alc_reagent5.
- Vial alc_vial15 must be imbued with potion alc_potion10.

To achieve these goals, you will need to perform a series of actions such as invoking glyphs to pick up containers, stowing containers back on the altar, infusing and reinfusing vials with reagents, draining and purifying vials and the cauldron, pouring vial contents into the cauldron, brewing potions, and decanting potions from the cauldron into vials.