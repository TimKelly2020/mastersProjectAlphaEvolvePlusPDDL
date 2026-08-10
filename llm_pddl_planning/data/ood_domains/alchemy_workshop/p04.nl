You are an alchemist tasked with creating various potions using glyphs, containers, reagents, and fountains. Your actions include invoking glyphs to pick up containers, stowing containers, infusing and reinfusing vials with reagents, draining and purifying vials and cauldrons, pouring vial contents into cauldrons, decanting potions into vials, and brewing potions in cauldrons.

Initially:
- There is one cauldron (alc_cauldron1) and thirteen vials (alc_vial1 to alc_vial13) on the altar.
- There are four fountains (alc_fountain1 to alc_fountain4), each dispensing a unique reagent (alc_reagent1 to alc_reagent4).
- The cauldron and all vials are pure and empty.
- There are two glyphs (alc_left and alc_right), both able to drain.
- The cauldron is at level alc_l0, and there is a level sequence from alc_l0 to alc_l1 and then to alc_l2.
- There are ten potions (alc_potion1 to alc_potion10), each made from two specific reagents:
  - alc_potion1 from alc_reagent3 and alc_reagent1
  - alc_potion2 from alc_reagent4 and alc_reagent3
  - alc_potion3 from alc_reagent1 and alc_reagent3
  - alc_potion4 from alc_reagent3 and alc_reagent2
  - alc_potion5 from alc_reagent1 and alc_reagent2
  - alc_potion6 from alc_reagent4 and alc_reagent1
  - alc_potion7 from alc_reagent1 and alc_reagent4
  - alc_potion8 from alc_reagent3 and alc_reagent1
  - alc_potion9 from alc_reagent2 and alc_reagent1
  - alc_potion10 from alc_reagent1 and alc_reagent4

Your goal is to achieve the following:
- Vial alc_vial1 should be imbued with alc_potion4.
- Vial alc_vial2 should be imbued with alc_potion5.
- Vial alc_vial3 should be imbued with alc_potion10.
- Vial alc_vial4 should be imbued with alc_potion8.
- Vial alc_vial5 should be imbued with alc_potion9.
- Vial alc_vial6 should be imbued with alc_potion6.
- Vial alc_vial7 should be imbued with alc_potion3.
- Vial alc_vial8 should be imbued with alc_potion1.
- Vial alc_vial9 should be imbued with alc_potion7.
- Vial alc_vial10 should be imbued with alc_potion2.
- Vial alc_vial11 should be imbued with alc_potion10.
- Vial alc_vial12 should be imbued with alc_reagent3.