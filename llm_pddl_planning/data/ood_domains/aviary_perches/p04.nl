You are tasked with rearranging birds on perches in an aviary to match a specified configuration, while minimizing the total cost of moves.

Initially:
- The total cost of moves is 0.
- The birds are positioned as follows:
  - aviary_perch_0 has aviary_bird_06 in front and aviary_bird_04 behind it.
  - aviary_perch_1 has aviary_bird_02 in front and aviary_bird_08 behind it.
  - aviary_perch_2 has aviary_bird_07 in front and aviary_bird_10 behind it.
  - aviary_perch_3 has aviary_bird_11 in front and aviary_bird_03 behind it.
  - aviary_perch_4 has aviary_bird_01 in front and aviary_bird_09 behind it.
  - aviary_perch_5 has aviary_bird_12 in front and aviary_bird_13 behind it.
  - aviary_perch_6 has aviary_bird_05 in front and aviary_bird_00 behind it.
  - aviary_perch_7 is clear with no birds on it.
- The following birds are clear and can be moved: aviary_bird_04, aviary_bird_08, aviary_bird_10, aviary_bird_03, aviary_bird_09, aviary_bird_13, and aviary_bird_00.

Your goal is to achieve the following configuration with the minimum possible cost:
- aviary_perch_0 should have aviary_bird_00 in front and aviary_bird_08 behind it.
- aviary_perch_1 should have aviary_bird_01 in front and aviary_bird_09 behind it.
- aviary_perch_2 should have aviary_bird_02 in front and aviary_bird_10 behind it.
- aviary_perch_3 should have aviary_bird_03 in front and aviary_bird_11 behind it.
- aviary_perch_4 should have aviary_bird_04 in front and aviary_bird_12 behind it.
- aviary_perch_5 should have aviary_bird_05 in front and aviary_bird_13 behind it.
- aviary_perch_6 should have only aviary_bird_06 on it.
- aviary_perch_7 should have only aviary_bird_07 on it.

The total cost of moves should be minimized, as indicated by the `aviary_total-cost` function.