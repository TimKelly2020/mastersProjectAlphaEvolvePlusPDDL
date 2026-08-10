You are an alchemist tasked with creating potions using a variety of glyphs, containers, reagents, and fountains. Your actions include invoking glyphs to pick up containers, stowing containers, infusing and reinfusing vials with reagents, draining and purifying vials and cauldrons, brewing potions, and decanting potions into vials or cauldrons.

Initially:
- There is one cauldron (alc_cauldron1) and seventeen vials (alc_vial1 through alc_vial17), all of which are on the altar.
- There are five fountains (alc_fountain1 through alc_fountain5), each dispensing a unique reagent (alc_reagent1 through alc_reagent5).
- The cauldron and all vials are pure, drained, and at level 0 (alc_l0).
- There are two glyphs (alc_left and alc_right), both capable of draining.
- There are three levels (alc_l0, alc_l1, alc_l2) with alc_l0 being the lowest and alc_l2 the highest, and a successor relationship between each level (alc_l0 to alc_l1, alc_l1 to alc_l2).
- There are eleven potions (alc_potion1 through alc_potion11), each made from two specific reagents. For example, alc_potion1 is made from alc_reagent4 and alc_reagent2, alc_potion2 from alc_reagent3 and alc_reagent5, and so on.

Your goal is to achieve the following:
- Vials alc_vial1 through alc_vial11 must be imbued with specific potions: alc_vial1 with alc_potion9, alc_vial2 with alc_potion7, alc_vial3 with alc_potion11, alc_vial4 with alc_potion8, alc_vial5 with alc_potion2, alc_vial6 with alc_potion1, alc_vial7 with alc_potion5, alc_vial8 with alc_potion3, alc_vial9 with alc_potion10, alc_vial10 with alc_potion4, and alc_vial11 with alc_potion6.
- Vial alc_vial12 must be imbued with alc_potion10.
- Vials alc_vial13, alc_vial14, and alc_vial15 must be imbued with alc_reagent1.
- Vial alc_vial16 must be imbued with alc_potion3.