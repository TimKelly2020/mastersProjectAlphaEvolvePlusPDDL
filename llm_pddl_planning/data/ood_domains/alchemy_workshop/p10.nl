You are an alchemist tasked with creating various potions using glyphs, containers, reagents, and fountains. You can invoke glyphs to pick up containers, stow containers back on the altar, infuse vials with reagents, purify containers, brew potions, decant potions into vials, and perform other alchemical actions.

Initially:
- There is one cauldron (alc_cauldron1) and fifteen vials (alc_vial1 through alc_vial15) all placed on the altar.
- There are four fountains (alc_fountain1 through alc_fountain4), each dispensing a unique reagent (alc_reagent1 through alc_reagent4).
- The cauldron and all vials are pure and empty.
- There are two glyphs (alc_left and alc_right) that are able to drain.
- The cauldron is at level alc_l0, and there is a sequence of levels from alc_l0 to alc_l1 and then to alc_l2.
- There are eleven potions (alc_potion1 through alc_potion11), each composed of two parts from the available reagents:
  - alc_potion1 is made of alc_reagent3 and alc_reagent1.
  - alc_potion2 is made of alc_reagent4 and alc_reagent1.
  - alc_potion3 is made of alc_reagent1 and alc_reagent3.
  - alc_potion4 is made of alc_reagent1 and alc_reagent4.
  - alc_potion5 is made of alc_reagent4 and alc_reagent3.
  - alc_potion6 is made of alc_reagent2 and alc_reagent3.
  - alc_potion7 is made of alc_reagent2 and alc_reagent3.
  - alc_potion8 is made of alc_reagent3 and alc_reagent2.
  - alc_potion9 is made of alc_reagent4 and alc_reagent2.
  - alc_potion10 is made of alc_reagent1 and alc_reagent3.
  - alc_potion11 is made of alc_reagent4 and alc_reagent2.

Your goal is to achieve the following:
- Vial alc_vial1 should be imbued with alc_potion5.
- Vial alc_vial2 should be imbued with alc_potion10.
- Vial alc_vial3 should be imbued with alc_potion9.
- Vial alc_vial4 should be imbued with alc_potion1.
- Vial alc_vial5 should be imbued with alc_potion3.
- Vial alc_vial6 should be imbued with alc_potion6.
- Vial alc_vial7 should be imbued with alc_potion8.
- Vial alc_vial8 should be imbued with alc_potion2.
- Vial alc_vial9 should be imbued with alc_potion11.
- Vial alc_vial10 should be imbued with alc_potion7.
- Vial alc_vial11 should be imbued with alc_potion4.
- Vial alc_vial12 should be imbued with alc_potion11.
- Vial alc_vial13 should be imbued with alc_reagent4.
- Vial alc_vial14 should be imbued with alc_potion5.