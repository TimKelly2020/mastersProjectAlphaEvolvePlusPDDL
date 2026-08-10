You are tasked with rearranging birds on perches in an aviary to match a specified configuration, aiming to minimize the total cost of moves.

Initially:
- The total cost of moves is 0.
- The birds are positioned as follows:
  - aviary_perch_0 has aviary_bird_12 at the front and aviary_bird_01 behind it. aviary_bird_01 is clear.
  - aviary_perch_1 has aviary_bird_00 at the front and aviary_bird_03 behind it. aviary_bird_03 is clear.
  - aviary_perch_2 has aviary_bird_08 at the front and aviary_bird_13 behind it. aviary_bird_13 is clear.
  - aviary_perch_3 has aviary_bird_04 at the front and aviary_bird_09 behind it. aviary_bird_09 is clear.
  - aviary_perch_4 has aviary_bird_06 at the front and aviary_bird_02 behind it. aviary_bird_02 is clear.
  - aviary_perch_5 has aviary_bird_05 at the front and aviary_bird_11 behind it. aviary_bird_11 is clear.
  - aviary_perch_6 has aviary_bird_10 at the front and aviary_bird_07 behind it. aviary_bird_07 is clear.
  - aviary_perch_7 is clear.

Your goal is to achieve the following configuration:
- aviary_perch_0 should have aviary_bird_00 at the front and aviary_bird_08 behind it.
- aviary_perch_1 should have aviary_bird_01 at the front and aviary_bird_09 behind it.
- aviary_perch_2 should have aviary_bird_02 at the front and aviary_bird_10 behind it.
- aviary_perch_3 should have aviary_bird_03 at the front and aviary_bird_11 behind it.
- aviary_perch_4 should have aviary_bird_04 at the front and aviary_bird_12 behind it.
- aviary_perch_5 should have aviary_bird_05 at the front and aviary_bird_13 behind it.
- aviary_perch_6 should have only aviary_bird_06.
- aviary_perch_7 should have only aviary_bird_07.

The objective is to minimize the total cost of the moves, as indicated by the `aviary_total-cost` function.