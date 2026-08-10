You are an alchemist tasked with creating various potions using glyphs, containers, reagents, fountains, and a cauldron.

Initially:
- There is one cauldron (alc_cauldron1) and fifteen vials (alc_vial1 to alc_vial15) all placed on the altar.
- There are four fountains (alc_fountain1 to alc_fountain4), each dispensing a unique reagent (alc_reagent1 to alc_reagent4).
- The cauldron and all vials are pure and empty.
- There are two glyphs (alc_left and alc_right) that are able to drain.
- The cauldron is at level 0 (alc_l0), and there are two more levels (alc_l1 and alc_l2) with alc_l0 being the predecessor of alc_l1 and alc_l1 being the predecessor of alc_l2.
- There are eleven potions (alc_potion1 to alc_potion11) with specific reagent combinations required for their creation:
  - alc_potion1 requires alc_reagent3 and alc_reagent4.
  - alc_potion2 requires alc_reagent3 and alc_reagent2.
  - alc_potion3 requires alc_reagent2 and alc_reagent4.
  - alc_potion4 requires alc_reagent4 and alc_reagent3.
  - alc_potion5 requires alc_reagent4 and alc_reagent2.
  - alc_potion6 requires alc_reagent3 and alc_reagent1.
  - alc_potion7 requires alc_reagent4 and alc_reagent2.
  - alc_potion8 requires alc_reagent2 and alc_reagent4.
  - alc_potion9 requires alc_reagent1 and alc_reagent4.
  - alc_potion10 requires alc_reagent2 and alc_reagent3.
  - alc_potion11 requires alc_reagent2 and alc_reagent4.

Your goal is to achieve the following configuration:
- Vial alc_vial1 should be imbued with alc_potion9.
- Vial alc_vial2 should be imbued with alc_potion7.
- Vial alc_vial3 should be imbued with alc_potion3.
- Vial alc_vial4 should be imbued with alc_potion8.
- Vial alc_vial5 should be imbued with alc_potion2.
- Vial alc_vial6 should be imbued with alc_potion4.
- Vial alc_vial7 should be imbued with alc_potion10.
- Vial alc_vial8 should be imbued with alc_potion1.
- Vial alc_vial9 should be imbued with alc_potion5.
- Vial alc_vial10 should be imbued with alc_potion6.
- Vial alc_vial11 should be imbued with alc_potion11.
- Vial alc_vial12 should be imbued with alc_potion9.
- Vial alc_vial13 should be imbued with alc_reagent1.
- Vial alc_vial14 should be imbued with alc_potion11.