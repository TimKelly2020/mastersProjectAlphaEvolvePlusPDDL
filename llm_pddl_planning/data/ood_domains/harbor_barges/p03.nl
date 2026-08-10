You are managing a harbor where barges transport crates of fish between different isles.

The harbor consists of three isles (harbor_l1, harbor_l2, harbor_l3), one barge (harbor_barge1), and five crates of fish (harbor_cranchored-atefish1 to harbor_cranchored-atefish5). Time is represented by ten discrete moments (harbor_t0 to harbor_t9), and there are two barge areas (harbor_a1 and harbor_a2) where crates can be netted onto the barge.

Initially:
- The barge is at isle harbor_l2.
- Both barge areas (harbor_a1 and harbor_a2) on the barge are free.
- Barge area harbor_a1 is nearer to the channel than harbor_a2.
- Crates harbor_cranchored-atefish1, harbor_cranchored-atefish2, harbor_cranchored-atefish3, and harbor_cranchored-atefish4 are at isle harbor_l1.
- Crate harbor_cranchored-atefish5 is at isle harbor_l2.
- Isles harbor_l1, harbor_l2, and harbor_l3 are all interconnected.
- The current time is harbor_t0.
- There is a less than or equal to relationship between all times, indicating the progression of time from harbor_t0 to harbor_t9.
- There is a next time relationship indicating the immediate successor of each time from harbor_t0 to harbor_t8.

Your goal is to:
- Have crate harbor_cranchored-atefish1 anchored at destination isle harbor_l2.
- Have crate harbor_cranchored-atefish2 landed and matched at isle harbor_l2 by time harbor_t3.
- Have crate harbor_cranchored-atefish3 anchored at destination isle harbor_l3.
- Have crate harbor_cranchored-atefish4 anchored at destination isle harbor_l3.
- Have crate harbor_cranchored-atefish5 anchored at destination isle harbor_l3.