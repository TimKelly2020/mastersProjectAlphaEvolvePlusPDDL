You are managing a harbor operation involving a barge named harbor_barge1, which is used to transport crates of fish between different isles within the harbor. There are three crates of fish, named harbor_cranchored-atefish1, harbor_cranchored-atefish2, and harbor_cranchored-atefish3, and three isles, named harbor_l1, harbor_l2, and harbor_l3. The time is tracked from harbor_t0 to harbor_t6, and there are two barge areas on the barge, named harbor_a1 and harbor_a2.

Initially:
- The barge harbor_barge1 is at isle harbor_l3.
- Both barge areas harbor_a1 and harbor_a2 on harbor_barge1 are free.
- Barge area harbor_a1 is nearer to the channel than harbor_a2.
- All three crates of fish are at isle harbor_l2.
- Isles harbor_l1, harbor_l2, and harbor_l3 are connected to each other in a circular manner.
- The current time is harbor_t0.
- There is a time ordering where harbor_t0 is before harbor_t1, which is before harbor_t2, and so on, up to harbor_t6.
- There is a direct succession of time from harbor_t0 to harbor_t1, from harbor_t1 to harbor_t2, and so on, up to harbor_t5 to harbor_t6.

Your goal is to:
- Land crate harbor_cranchored-atefish1 at isle harbor_l3 by time harbor_t3.
- Ensure crate harbor_cranchored-atefish2 is anchored at its destination isle harbor_l1.
- Land crate harbor_cranchored-atefish3 at isle harbor_l1 by time harbor_t6.