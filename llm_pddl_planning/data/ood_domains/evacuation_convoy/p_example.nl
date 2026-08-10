You are coordinating the evacuation of paired evacuees using shuttles and shelters across a series of checkpoints.

Initially:
- There are six shuttles (convoy_shuttle0 to convoy_shuttle5) and five shelters (convoy_shelter0 to convoy_shelter4).
- There are five pairs of evacuees (convoy_pair0 to convoy_pair4), each consisting of a guy and a girl (convoy_guy0 to convoy_guy4 and convoy_girl0 to convoy_girl4).
- All evacuees, shelters, and shuttles are at convoy_checkpoint0.
- All shelters are down, except for convoy_shelter4, which is up.
- The pairs of evacuees have already marched to convoy_checkpoint0.
- The checkpoints (convoy_checkpoint0 to convoy_checkpoint7) are connected in a linear sequence, with each checkpoint being adjacent to the next in the series.

Your goal is to ensure that:
- All pairs of evacuees (convoy_pair0 to convoy_pair4) have marched to convoy_checkpoint7.

To achieve this goal, you can use the actions defined in the domain to pack up or put up shelters, escort evacuees and passengers with or without shelters, and allow pairs of evacuees to march together to adjacent shelters that are up.