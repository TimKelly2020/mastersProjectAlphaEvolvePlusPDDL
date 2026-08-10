The alc_alchemist domain is a planning domain that simulates the process of an alchemist creating potions using various glyphs, containers, reagents, and fountains. The alchemist can perform actions such as invoking glyphs, stowing containers, infusing vials with reagents, purifying containers, brewing potions, and decanting potions into vials.

The actions defined in this domain include:

1. alc_invoke: This action allows the alchemist to invoke a glyph to pick up a container from the altar. The preconditions are that the container must be on the altar and the glyph must be able to drain. The effect is that the container is no longer on the altar, the glyph is no longer able to drain, and the glyph is now holding the container.

2. alc_stow: This action allows the alchemist to stow a container back on the altar. The preconditions are that the glyph must be holding the container. The effect is that the glyph is no longer holding the container, the glyph can drain again, and the container is back on the altar.

3. alc_infuse-vial: This action allows the alchemist to infuse a vial with a reagent from a fountain. The preconditions are that the glyph must be holding the vial, another glyph must be able to drain, the fountain must dispense the reagent, the vial must be empty and pure. The effect is that the vial is no longer empty, it is imbued with the reagent, it is no longer pure, and it becomes tainted with the reagent.

4. alc_reinfuse-vial: This action allows the alchemist to reinfuse a vial with the same reagent it is already tainted with. The preconditions are that the glyph must be holding the vial, another glyph must be able to drain, the fountain must dispense the reagent, and the vial must be empty. The effect is that the vial is no longer empty and is imbued with the reagent.

5. alc_drain-alc_vial: This action allows the alchemist to drain a vial of its contents. The preconditions are that the glyph must be holding the vial and the vial must be imbued with an elixir. The effect is that the vial is no longer imbued with the elixir and becomes empty.

6. alc_purify-alc_vial: This action allows the alchemist to purify a tainted vial. The preconditions are that the glyph must be holding the vial, another glyph must be able to drain, the vial must be empty, and the vial must be tainted with an elixir. The effect is that the vial is no longer tainted with the elixir and becomes pure.

7. pour-alc_vial-to-alc_purify-alc_cauldron: This action allows the alchemist to pour the contents of a vial into a cauldron to purify it. The preconditions are that the glyph must be holding the vial, the vial must be imbued with a reagent, the cauldron must be empty and pure, and the cauldron must be at a certain level. The effect is that the vial becomes empty, the cauldron is imbued with the reagent, the cauldron is no longer pure, and the cauldron's level is increased.

8. alc_decant-vial-to-tainted-cauldron: This action allows the alchemist to decant the contents of a vial into an unbrewed cauldron. The preconditions are that the glyph must be holding the vial, the vial must be imbued with a reagent, and the cauldron must be at a certain level. The effect is that the vial becomes empty, the cauldron is imbued with the reagent, and the cauldron's level is increased.

9. alc_drain-alc_cauldron: This action allows the alchemist to drain a cauldron of its contents. The preconditions are that the glyph must be holding the cauldron, the cauldron must be imbued with a potion, the cauldron must be brewed, and the cauldron must be at a certain level. The effect is that the cauldron is no longer brewed, the cauldron's level is decreased, the cauldron is no longer imbued with the potion, and the cauldron becomes empty.

10. alc_purify-alc_cauldron: This action allows the alchemist to purify a cauldron. The preconditions are that the glyph must be holding the cauldron, another glyph must be able to drain, and the cauldron must be empty. The effect is that the cauldron becomes pure.

11. alc_brew: This action allows the alchemist to brew a potion in a cauldron. The preconditions are that the glyph must be holding the cauldron, another glyph must be able to drain, the cauldron must be imbued with two reagents that are parts of the potion, and the cauldron must be unbrewed. The effect is that the cauldron is no longer unbrewed, the cauldron is no longer imbued with the reagents, the cauldron becomes brewed, and the cauldron is imbued with the potion.

12. alc_decant-cauldron-to-vial: This action allows the alchemist to decant the contents of a cauldron into a vial. The preconditions are that the glyph must be holding the cauldron, the cauldron must be brewed, the vial must be empty and pure, the cauldron must be imbued with an elixir, and the cauldron must be at a certain level. The effect is that the vial is no longer pure, the vial is no longer empty, the vial is imbued with the elixir, and the cauldron's level is decreased.