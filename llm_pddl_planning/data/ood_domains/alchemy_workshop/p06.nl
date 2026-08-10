You are an alchemist tasked with creating various potions using glyphs, containers, reagents, fountains, and a cauldron.

The environment includes two glyphs (alc_left and alc_right), a cauldron (alc_cauldron1), fifteen vials (alc_vial1 through alc_vial15), five reagents (alc_reagent1 through alc_reagent5), eleven potions (alc_potion1 through alc_potion11), five fountains (alc_fountain1 through alc_fountain5), and three levels (alc_l0, alc_l1, alc_l2).

Initially:
- The cauldron and all vials are on the altar.
- Both fountains and glyphs are able to dispense and drain, respectively.
- The fountains dispense specific reagents: alc_fountain1 dispenses alc_reagent1, alc_fountain2 dispenses alc_reagent2, and so on up to alc_fountain5 dispensing alc_reagent5.
- The cauldron and all vials are pure and empty.
- The cauldron is at level alc_l0, and there is a next level relationship from alc_l0 to alc_l1 and from alc_l1 to alc_l2.
- The potions are made up of two parts, with specific reagents required for each part:
  - alc_potion1 requires alc_reagent3 and alc_reagent5.
  - alc_potion2 requires alc_reagent4 and alc_reagent3.
  - alc_potion3 requires alc_reagent5 and alc_reagent4.
  - alc_potion4 requires alc_reagent4 and alc_reagent1.
  - alc_potion5 requires alc_reagent5 and alc_reagent1.
  - alc_potion6 requires alc_reagent4 and alc_reagent1.
  - alc_potion7 requires alc_reagent1 and alc_reagent2.
  - alc_potion8 requires alc_reagent3 and alc_reagent2.
  - alc_potion9 requires alc_reagent5 and alc_reagent2.
  - alc_potion10 requires alc_reagent1 and alc_reagent4.
  - alc_potion11 requires alc_reagent2 and alc_reagent3.

Your goal is to achieve the following configuration:
- Vial alc_vial1 is imbued with alc_potion3.
- Vial alc_vial2 is imbued with alc_potion10.
- Vial alc_vial3 is imbued with alc_potion11.
- Vial alc_vial4 is imbued with alc_potion7.
- Vial alc_vial5 is imbued with alc_potion9.
- Vial alc_vial6 is imbued with alc_potion5.
- Vial alc_vial7 is imbued with alc_potion4.
- Vial alc_vial8 is imbued with alc_potion2.
- Vial alc_vial9 is imbued with alc_potion1.
- Vial alc_vial10 is imbued with alc_potion8.
- Vial alc_vial11 is imbued with alc_potion6.
- Vial alc_vial12 is imbued with alc_potion8.
- Vial alc_vial13 is imbued with alc_potion1.
- Vial alc_vial14 is imbued with alc_potion10.