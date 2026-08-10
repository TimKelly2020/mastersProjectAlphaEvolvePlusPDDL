You are tasked with coordinating the evacuation of paired evacuees from checkpoints to shelters and eventually to a final destination using shuttles and shelters.

There are four pairs of evacuees, four shelters, and five shuttles. Each pair of evacuees consists of a guy and a girl who must march together. The checkpoints are numbered from 0 to 4, and they are connected adjacently from convoy_checkpoint0 to convoy_checkpoint4.

Initially:
- Convoy_pair0 consists of convoy_guy0 and convoy_girl0, and they are at convoy_checkpoint0. They have already marched to convoy_checkpoint0.
- Convoy_shelter0 is at convoy_checkpoint0 and is down.
- Convoy_pair1 consists of convoy_guy1 and convoy_girl1, and they are at convoy_checkpoint0. They have already marched to convoy_checkpoint0.
- Convoy_shelter1 is at convoy_checkpoint0 and is down.
- Convoy_pair2 consists of convoy_guy2 and convoy_girl2, and they are at convoy_checkpoint0. They have already marched to convoy_checkpoint0.
- Convoy_shelter2 is at convoy_checkpoint0 and is down.
- Convoy_pair3 consists of convoy_guy3 and convoy_girl3, and they are at convoy_checkpoint0. They have already marched to convoy_checkpoint0.
- Convoy_shelter3 is at convoy_checkpoint0 and is up.
- All five shuttles (convoy_shuttle0 to convoy_shuttle4) are at convoy_checkpoint0.
- The checkpoints are connected as follows:
  - convoy_checkpoint0 is adjacent to convoy_checkpoint1
  - convoy_checkpoint1 is adjacent to convoy_checkpoint2
  - convoy_checkpoint2 is adjacent to convoy_checkpoint3
  - convoy_checkpoint3 is adjacent to convoy_checkpoint4

Your goal is to ensure that:
- Convoy_pair0 has marched to convoy_checkpoint4.
- Convoy_pair1 has marched to convoy_checkpoint4.
- Convoy_pair2 has marched to convoy_checkpoint4.
- Convoy_pair3 has marched to convoy_checkpoint4.