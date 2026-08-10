You are coordinating an evacuation effort involving shuttles, shelters, and evacuees who need to be escorted from checkpoints to a final destination. Some evacuees are paired and must march together, and shelters can be packed up or put up at checkpoints.

Initially:
- There are three pairs of evacuees, each consisting of a guy and a girl:
  - Pair 0: convoy_guy0 and convoy_girl0 are at convoy_checkpoint0 and have already marched to convoy_checkpoint0.
  - Pair 1: convoy_guy1 and convoy_girl1 are at convoy_checkpoint0 and have already marched to convoy_checkpoint0.
  - Pair 2: convoy_guy2 and convoy_girl2 are at convoy_checkpoint0 and have already marched to convoy_checkpoint0.
- There are three shelters:
  - convoy_shelter0 is at convoy_checkpoint0 and is down.
  - convoy_shelter1 is at convoy_checkpoint0 and is up.
  - convoy_shelter2 is at convoy_checkpoint0 and is down.
- There are four shuttles, all at convoy_checkpoint0:
  - convoy_shuttle0
  - convoy_shuttle1
  - convoy_shuttle2
  - convoy_shuttle3
- The checkpoints are connected as follows:
  - convoy_checkpoint0 is adjacent to convoy_checkpoint1.
  - convoy_checkpoint1 is adjacent to convoy_checkpoint2.
  - convoy_checkpoint2 is adjacent to convoy_checkpoint3.
  - convoy_checkpoint3 is adjacent to convoy_checkpoint4.

Your goal is to ensure that all pairs of evacuees have marched to convoy_checkpoint4:
- Pair 0: convoy_guy0 and convoy_girl0 must have marched to convoy_checkpoint4.
- Pair 1: convoy_guy1 and convoy_girl1 must have marched to convoy_checkpoint4.
- Pair 2: convoy_guy2 and convoy_girl2 must have marched to convoy_checkpoint4.