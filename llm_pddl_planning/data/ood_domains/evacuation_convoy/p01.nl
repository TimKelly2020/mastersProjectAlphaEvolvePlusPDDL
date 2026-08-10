You are coordinating an evacuation effort involving shuttles, shelters, and evacuees who are paired and must march together.

Initially:
- There are three pairs of evacuees, each consisting of a guy and a girl:
  - Pair 0: convoy_guy0 and convoy_girl0
  - Pair 1: convoy_guy1 and convoy_girl1
  - Pair 2: convoy_guy2 and convoy_girl2
- All evacuees from the three pairs are at convoy_checkpoint0.
- Each pair has already marched to convoy_checkpoint0.
- There are three shelters:
  - convoy_shelter0 is at convoy_checkpoint0 and is up.
  - convoy_shelter1 is at convoy_checkpoint0 and is down.
  - convoy_shelter2 is at convoy_checkpoint0 and is down.
- There are four shuttles, all at convoy_checkpoint0:
  - convoy_shuttle0
  - convoy_shuttle1
  - convoy_shuttle2
  - convoy_shuttle3
- The checkpoints have the following adjacency:
  - convoy_checkpoint0 is adjacent to convoy_checkpoint1.
  - convoy_checkpoint1 is adjacent to convoy_checkpoint2.

Your goal is to ensure that:
- All three pairs of evacuees have marched to convoy_checkpoint2.