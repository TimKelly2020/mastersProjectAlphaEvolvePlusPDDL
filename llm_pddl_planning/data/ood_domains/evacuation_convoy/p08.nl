You are tasked with coordinating the evacuation of paired evacuees from checkpoints to shelters and eventually to a final destination using shuttles. Shelters can be packed up or put up at checkpoints to provide safety for evacuees.

Initially:
- There are four pairs of evacuees, each consisting of a guy and a girl: convoy_pair0 (convoy_guy0 and convoy_girl0), convoy_pair1 (convoy_guy1 and convoy_girl1), convoy_pair2 (convoy_guy2 and convoy_girl2), and convoy_pair3 (convoy_guy3 and convoy_girl3).
- All evacuees from convoy_pair0 to convoy_pair3 are at convoy_checkpoint0.
- All pairs of evacuees have already marched to convoy_checkpoint0.
- There are four shelters: convoy_shelter0 and convoy_shelter3 are down at convoy_checkpoint0, while convoy_shelter1 and convoy_shelter2 are up at convoy_checkpoint0.
- There are five shuttles (convoy_shuttle0 to convoy_shuttle4), all located at convoy_checkpoint0.
- convoy_checkpoint0 is adjacent to convoy_checkpoint1, and convoy_checkpoint1 is adjacent to convoy_checkpoint2.

Your goal is to ensure that all pairs of evacuees (convoy_pair0 to convoy_pair3) have marched to convoy_checkpoint2. This implies that they need to be safely escorted from their current location to the final destination, convoy_checkpoint2, using the available shuttles and shelters.