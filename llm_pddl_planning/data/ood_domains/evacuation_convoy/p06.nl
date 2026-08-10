You are tasked with coordinating the evacuation of paired evacuees using shuttles and shelters across various checkpoints to reach a final destination.

Initially:
- There are three pairs of evacuees, each consisting of a guy and a girl:
  - Pair 0: convoy_guy0 and convoy_girl0
  - Pair 1: convoy_guy1 and convoy_girl1
  - Pair 2: convoy_guy2 and convoy_girl2
- All pairs of evacuees are located at convoy_checkpoint0 and have already marched to this checkpoint.
- There are three shelters:
  - convoy_shelter0 is at convoy_checkpoint0 and is up.
  - convoy_shelter1 is at convoy_checkpoint0 and is down.
  - convoy_shelter2 is at convoy_checkpoint0 and is down.
- There are four shuttles, all located at convoy_checkpoint0.
- The checkpoints are connected in a linear fashion from convoy_checkpoint0 to convoy_checkpoint7, with each checkpoint being adjacent to the next in the sequence.

Your goal is to ensure that:
- Pair 0 has marched to convoy_checkpoint7.
- Pair 1 has marched to convoy_checkpoint7.
- Pair 2 has marched to convoy_checkpoint7.

To achieve this goal, you can use the actions defined in the domain to pack up shelters, put up shelters, escort evacuees and passengers with or without shelters, and allow pairs of evacuees to march together to adjacent shelters that are up.