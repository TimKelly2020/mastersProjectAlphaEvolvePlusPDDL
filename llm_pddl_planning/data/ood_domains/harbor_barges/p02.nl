You are managing a harbor where barges transport crates of fish between different isles.

The harbor consists of barges, crates of fish, isles, times, and barge areas. The barges can net crates onto them, off-net them at isles, move between isles, and land crates at their destination within a certain time frame.

Initially:
- Barge harbor_barge1 is at isle harbor_l2.
- Barge areas harbor_a1 and harbor_a2 on harbor_barge1 are free.
- Barge area harbor_a1 is nearer to the channel than harbor_a2.
- Crates harbor_cranchored-atefish1, harbor_cranchored-atefish2, harbor_cranchored-atefish3, and harbor_cranchored-atefish4 are all at isle harbor_l1.
- Isles harbor_l1, harbor_l2, and harbor_l3 are interconnected as follows:
  - harbor_l1 is connected to harbor_l2 and harbor_l3.
  - harbor_l2 is connected to harbor_l1 and harbor_l3.
  - harbor_l3 is connected to harbor_l1 and harbor_l2.
- The current time is harbor_t0.
- The time ordering is as follows:
  - harbor_t0 is before harbor_t1.
  - harbor_t1 is before harbor_t2, and is less than or equal to harbor_t1, harbor_t2, harbor_t3, harbor_t4, harbor_t5, and harbor_t6.
  - harbor_t2 is before harbor_t3, and is less than or equal to harbor_t2, harbor_t3, harbor_t4, harbor_t5, and harbor_t6.
  - harbor_t3 is before harbor_t4, and is less than or equal to harbor_t3, harbor_t4, harbor_t5, and harbor_t6.
  - harbor_t4 is before harbor_t5, and is less than or equal to harbor_t4, harbor_t5, and harbor_t6.
  - harbor_t5 is before harbor_t6, and is less than or equal to harbor_t5 and harbor_t6.
  - harbor_t6 is less than or equal to itself.

Your goal is to achieve the following:
- Crate harbor_cranchored-atefish1 must be landed and matched at isle harbor_l2 by time harbor_t3.
- Crate harbor_cranchored-atefish2 must be landed and matched at isle harbor_l2 by time harbor_t3.
- Crate harbor_cranchored-atefish3 must be anchored at its destination isle harbor_l2.
- Crate harbor_cranchored-atefish4 must be landed and matched at isle harbor_l3 by time harbor_t6.