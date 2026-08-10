You are coordinating the evacuation of paired evacuees using shuttles and shelters across various checkpoints.

There are four pairs of evacuees, each consisting of a guy and a girl, four shelters, five shuttles, and four checkpoints. Each pair of evacuees is designated by a convoy_pair object, and each evacuee is represented by a convoy_evacuee object. Shelters can be in an up or down state and are represented by convoy_shelter objects. Shuttles are represented by convoy_shuttle objects and are used to transport evacuees and shelters between checkpoints. Checkpoints are represented by convoy_checkpoint objects.

Initially:
- Convoy_pair0 consists of convoy_guy0 and convoy_girl0, and they are at convoy_checkpoint0. They have already marched to convoy_checkpoint0.
- Convoy_shelter0 is at convoy_checkpoint0 and is down.
- Convoy_pair1 consists of convoy_guy1 and convoy_girl1, and they are at convoy_checkpoint0. They have already marched to convoy_checkpoint0.
- Convoy_shelter1 is at convoy_checkpoint0 and is up.
- Convoy_pair2 consists of convoy_guy2 and convoy_girl2, and they are at convoy_checkpoint0. They have already marched to convoy_checkpoint0.
- Convoy_shelter2 is at convoy_checkpoint0 and is down.
- Convoy_pair3 consists of convoy_guy3 and convoy_girl3, and they are at convoy_checkpoint0. They have already marched to convoy_checkpoint0.
- Convoy_shelter3 is at convoy_checkpoint0 and is down.
- All five shuttles (convoy_shuttle0 to convoy_shuttle4) are at convoy_checkpoint0.
- The checkpoints are adjacent in the following order: convoy_checkpoint0 is adjacent to convoy_checkpoint1, which is adjacent to convoy_checkpoint2, which is adjacent to convoy_checkpoint3.

Your goal is to ensure that:
- Convoy_pair0 has marched to convoy_checkpoint3.
- Convoy_pair1 has marched to convoy_checkpoint3.
- Convoy_pair2 has marched to convoy_checkpoint3.
- Convoy_pair3 has marched to convoy_checkpoint3.

This means that all pairs of evacuees must be escorted to the final checkpoint, convoy_checkpoint3, using the available shuttles and shelters.