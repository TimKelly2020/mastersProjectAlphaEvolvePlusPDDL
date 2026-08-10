The arcade_quest-strips domain is a playful scenario where the objective is to rewind an arcade quest, reset the timer, and collect various items such as tokens, boosts, soda orbs, amber snacks, and rune crisps.

The actions defined in this domain include:

1. rewind-arcade_quest-2: This action rewinds the arcade quest if the timer is exactly at two arcade hours. The precondition is that the arcade timer must be at two arcade hours. The effect is that the arcade quest is marked as rewound.

2. rewind-arcade_quest: This action rewinds the arcade quest if the timer is at any time other than two arcade hours. The precondition is that the arcade timer must be at any time other than two arcade hours. The effect is that the arcade quest is marked as rewound, and the timer is not at zero.

3. arcade_reset-timer: This action resets the arcade timer to zero. There are no preconditions for this action. The effect is that the arcade timer is set to zero.

4. get-arcade_tokens: This action allows the collection of arcade tokens. The precondition is that arcade tokens must be available at a certain location. The effect is that the player now has arcade tokens.

5. get-arcade_boost: This action allows the collection of an arcade boost. The precondition is that an arcade boost must be available at a certain location. The effect is that the player now has an arcade boost.

6. arcade_collect-soda-orb: This action allows the collection of a soda orb. The precondition is that a soda orb must be available at a certain location. The effect is that the player now has a soda orb.

7. get-arcade_amber-snack: This action allows the collection of an amber snack. The precondition is that an amber snack must be available at a certain location. The effect is that the player now has an amber snack.

8. get-arcade_rune-crisps: This action allows the collection of rune crisps. The precondition is that rune crisps must be available at a certain location. The effect is that the player now has rune crisps.

The problem strips-arcade_quest-arcade_x-30 sets up a scenario with various objects representing the tokens, boosts, soda orbs, amber snacks, and rune crisps at different locations. The goal is to rewind the quest, reset the timer, and have all the items collected.