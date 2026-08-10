You are tasked with coordinating the evacuation of paired evacuees using shuttles and managing shelters at various checkpoints to ensure all evacuees reach a final destination.

Initially:
- There are three pairs of evacuees, each consisting of a guy and a girl:
  - Pair 0: convoy_guy0 and convoy_girl0
  - Pair 1: convoy_guy1 and convoy_girl1
  - Pair 2: convoy_guy2 and convoy_girl2
- All pairs of evacuees are located at convoy_checkpoint0.
- Pair 0 and Pair 1 have already marched to convoy_checkpoint0.
- There are three shelters:
  - convoy_shelter0 is at convoy_checkpoint0 and is down.
  - convoy_shelter1 is at convoy_checkpoint0 and is up.
  - convoy_shelter2 is at convoy_checkpoint0 and is up.
- There are four shuttles (convoy_shuttle0 to convoy_shuttle3), all located at convoy_checkpoint0.
- The checkpoints are connected as follows:
  - convoy_checkpoint0 is adjacent to convoy_checkpoint1.
  - convoy_checkpoint1 is adjacent to convoy_checkpoint2.
  - convoy_checkpoint2 is adjacent to convoy_checkpoint3.
  - convoy_checkpoint3 is adjacent to convoy_checkpoint4.
  - convoy_checkpoint4 is adjacent to convoy_checkpoint5.
  - convoy_checkpoint5 is adjacent to convoy_checkpoint6.
  - convoy_checkpoint6 is adjacent to convoy_checkpoint7.
  - convoy_checkpoint7 is adjacent to convoy_checkpoint8.

Your goal is to ensure that:
- Pair 0 has marched to convoy_checkpoint8.
- Pair 1 has marched to convoy_checkpoint8.
- Pair 2 has marched to convoy_checkpoint8.