You are tasked with coordinating the evacuation of paired evacuees from checkpoints to shelters and eventually to a final destination using shuttles and shelters.

Initially:
- There are three pairs of evacuees, each consisting of a guy and a girl:
  - Pair 0: convoy_guy0 and convoy_girl0
  - Pair 1: convoy_guy1 and convoy_girl1
  - Pair 2: convoy_guy2 and convoy_girl2
- All pairs of evacuees are located at convoy_checkpoint0 and have already marched to this checkpoint.
- There are three shelters:
  - convoy_shelter0 is at convoy_checkpoint0 and is up.
  - convoy_shelter1 is at convoy_checkpoint0 and is down.
  - convoy_shelter2 is at convoy_checkpoint0 and is up.
- There are four shuttles, all located at convoy_checkpoint0:
  - convoy_shuttle0
  - convoy_shuttle1
  - convoy_shuttle2
  - convoy_shuttle3
- The checkpoints are connected as follows:
  - convoy_checkpoint0 is adjacent to convoy_checkpoint1
  - convoy_checkpoint1 is adjacent to convoy_checkpoint2
  - convoy_checkpoint2 is adjacent to convoy_checkpoint3
  - convoy_checkpoint3 is adjacent to convoy_checkpoint4
  - convoy_checkpoint4 is adjacent to convoy_checkpoint5

Your goal is to ensure that all pairs of evacuees have marched to convoy_checkpoint5, which is the final destination.