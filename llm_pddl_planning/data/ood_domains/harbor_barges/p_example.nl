You are managing a harbor where barges transport crates of fish between different isles. The barges can net crates onto them, off-net them at destinations, move between isles, and land crates within specified times.

Initially:
- Barge harbor_barge1 is at isle harbor_l7.
- All areas on harbor_barge1 (harbor_a1 to harbor_a6) are free.
- The areas on the barge have a specific order in relation to the channel, with harbor_a1 being the closest and harbor_a6 being the farthest.
- Crates harbor_cranchored-atefish1 to harbor_cranchored-atefish12 are at isle harbor_l2.
- Crates harbor_cranchored-atefish13 to harbor_cranchored-atefish18 are at isle harbor_l6.
- Crates harbor_cranchored-atefish19 and harbor_cranchored-atefish20 are at isle harbor_l5.
- All isles (harbor_l1 to harbor_l7) are connected to each other.
- The current time is harbor_t0.
- There is a total order of times from harbor_t0 to harbor_t28, with each time having a specified next time.
- The "less than or equal to" relationship between times is fully defined, allowing for the comparison of any two times.

Your goal is to achieve the following by the end of the task:
- Crate harbor_cranchored-atefish1 must be landed and matched at isle harbor_l6 by time harbor_t7.
- Crate harbor_cranchored-atefish2 must be landed and matched at isle harbor_l3 by time harbor_t7.
- Crate harbor_cranchored-atefish3 must be landed and matched at isle harbor_l6 by time harbor_t7.
- Crate harbor_cranchored-atefish4 must be landed and matched at isle harbor_l4 by time harbor_t7.
- Crate harbor_cranchored-atefish5 must be landed and matched at isle harbor_l7 by time harbor_t7.
- Crate harbor_cranchored-atefish6 must be landed and matched at isle harbor_l1 by time harbor_t7.
- Crate harbor_cranchored-atefish7 must be landed and matched at isle harbor_l5 by time harbor_t14.
- Crate harbor_cranchored-atefish8 must be landed and matched at isle harbor_l6 by time harbor_t14.
- Crate harbor_cranchored-atefish9 must be landed and matched at isle harbor_l3 by time harbor_t14.
- Crate harbor_cranchored-atefish10 must be landed and matched at isle harbor_l5 by time harbor_t14.
- Crate harbor_cranchored-atefish11 must be landed and matched at isle harbor_l3 by time harbor_t14.
- Crate harbor_cranchored-atefish12 must be landed and matched at isle harbor_l1 by time harbor_t14.
- Crate harbor_cranchored-atefish13 must be landed and matched at isle harbor_l4 by time harbor_t21.
- Crate harbor_cranchored-atefish14 must be landed and matched at isle harbor_l5 by time harbor_t21.
- Crate harbor_cranchored-atefish15 must be anchored at its destination isle harbor_l4.
- Crate harbor_cranchored-atefish16 must be landed and matched at isle harbor_l3 by time harbor_t21.
- Crate harbor_cranchored-atefish17 must be landed and matched at isle harbor_l4 by time harbor_t21.
- Crate harbor_cranchored-atefish18 must be landed and matched at isle harbor_l4 by time harbor_t21.
- Crate harbor_cranchored-atefish19 must be landed and matched at isle harbor_l7 by time harbor_t28.
- Crate harbor_cranchored-atefish20 must be landed and matched at isle harbor_l4 by time harbor_t28.