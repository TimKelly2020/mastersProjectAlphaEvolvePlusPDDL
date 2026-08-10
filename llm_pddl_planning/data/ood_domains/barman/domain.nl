The barman domain is designed to simulate the actions of a bartender preparing and serving drinks, including cocktails that may require mixing multiple ingredients. The domain includes actions for grasping containers, filling and emptying shots, cleaning containers, pouring ingredients, shaking mixtures, and serving beverages.

The actions defined in this domain include:

1. grasp: This action allows a hand to grasp a container that is on the table, provided the hand is empty. The effect is that the container is no longer on the table, the hand is no longer empty, and the hand is now holding the container.

2. leave: This action allows a hand to leave a container on the table. The precondition is that the hand is holding the container. The effect is that the container is now on the table, the hand is empty, and the hand is no longer holding the container.

3. fill-shot: This action fills a clean and empty shot with an ingredient from a dispenser. The preconditions are that one hand is holding the shot, the other hand is empty, the shot is clean and empty, and the dispenser dispenses the required ingredient. The effect is that the shot is no longer empty, contains the ingredient, is no longer clean, and is marked as used with that ingredient.

4. refill-shot: This action refills a shot with an ingredient from a dispenser. The preconditions are similar to fill-shot, but the shot has been used before with the same ingredient. The effect is that the shot is no longer empty and contains the ingredient.

5. empty-shot: This action empties a shot that contains a beverage. The precondition is that a hand is holding the shot containing the beverage. The effect is that the shot no longer contains the beverage and is empty.

6. clean-shot: This action cleans a shot that has been used. The preconditions are that a hand is holding the shot, the other hand is empty, the shot is empty, and the shot has been used with a beverage. The effect is that the shot is no longer marked as used with that beverage and is clean.

7. pour-shot-to-clean-shaker: This action pours an ingredient from a shot into a clean shaker, increasing the shaker's level. The preconditions are that a hand is holding the shot containing the ingredient, the shaker is clean and empty, and the next level is available. The effect is that the shot is empty, the shaker contains the ingredient, is no longer clean, is unshaked, and its level is increased.

8. pour-shot-to-used-shaker: This action pours an ingredient from a shot into a used shaker that has not been shaked yet, increasing the shaker's level. The preconditions are that a hand is holding the shot containing the ingredient, the shaker is unshaked, and the next level is available. The effect is that the shot is empty, the shaker contains the ingredient, and its level is increased.

9. empty-shaker: This action empties a shaker that contains a shaked cocktail, decreasing the shaker's level. The preconditions are that a hand is holding the shaker containing the cocktail, the shaker is shaked, and the empty level is available. The effect is that the shaker is no longer shaked, its level is decreased, it no longer contains the cocktail, and it is empty.

10. clean-shaker: This action cleans a shaker. The preconditions are that a hand is holding the shaker, the other hand is empty, and the shaker is empty. The effect is that the shaker is clean.

11. shake: This action shakes a shaker containing two ingredients to make a cocktail. The preconditions are that a hand is holding the shaker, the other hand is empty, the shaker contains both ingredients required for the cocktail, and the shaker is unshaked. The effect is that the shaker is shaked, it no longer contains the individual ingredients, and it now contains the cocktail.

12. pour-shaker-to-shot: This action pours a beverage from a shaker into a clean and empty shot, decreasing the shaker's level. The preconditions are that a hand is holding the shaker, the shaker is shaked, the shot is clean and empty, the shaker contains the beverage, and the next lower level is available. The effect is that the shot is no longer clean or empty, it contains the beverage, and the shaker's level is decreased.

These actions allow the bartender to prepare and serve a variety of beverages, including complex cocktails that require mixing ingredients in a shaker.