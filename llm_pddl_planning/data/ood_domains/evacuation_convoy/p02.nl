You are tasked with coordinating the evacuation of paired evacuees using shuttles and managing shelters at various checkpoints to ensure all evacuees reach a final destination.

Initially:
- There are four shuttles (convoy_shuttle0, convoy_shuttle1, convoy_shuttle2, convoy_shuttle3) and three shelters (convoy_shelter0, convoy_shelter1, convoy_shelter2) available.
- There are three pairs of evacuees:
  - Pair 0 consists of convoy_guy0 and convoy_girl0, located at convoy_checkpoint0.
  - Pair 1 consists of convoy_guy1 and convoy_girl1, located at convoy_checkpoint0.
  - Pair 2 consists of convoy_guy2 and convoy_girl2, located at convoy_checkpoint0.
- All pairs have already marched to convoy_checkpoint0.
- Shelters convoy_shelter0 and convoy_shelter1 are at convoy_checkpoint0 and are down.
- Shelter convoy_shelter2 is at convoy_checkpoint0 and is up.
- All shuttles are at convoy_checkpoint0.
- The checkpoints have the following adjacency relationships:
  - convoy_checkpoint0 is adjacent to convoy_checkpoint1.
  - convoy_checkpoint1 is adjacent to convoy_checkpoint2.
  - convoy_checkpoint2 is adjacent to convoy_checkpoint3.

Your goal is to ensure that:
- Pair 0 (convoy_guy0 and convoy_girl0) has marched to convoy_checkpoint3.
- Pair 1 (convoy_guy1 and convoy_girl1) has marched to convoy_checkpoint3.
- Pair 2 (convoy_guy2 and convoy_girl2) has marched to convoy_checkpoint3.