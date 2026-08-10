You are tasked with rearranging birds on perches in an aviary to achieve a specified configuration. Each perch can have a bird at the front and possibly a sequence of birds behind it. Birds can be moved from one perch to another or behind another bird, with the goal of minimizing the total cost of these moves.

Initially:
- The total cost of moves is 0.
- There are 9 perches (aviary_perch_0 to aviary_perch_8) and 16 birds (aviary_bird_00 to aviary_bird_15).
- The birds are arranged as follows:
  - aviary_perch_0 has aviary_bird_00 at the front and aviary_bird_12 behind it.
  - aviary_perch_1 has aviary_bird_10 at the front and aviary_bird_08 behind it.
  - aviary_perch_2 has aviary_bird_02 at the front and aviary_bird_13 behind it.
  - aviary_perch_3 has aviary_bird_15 at the front and aviary_bird_05 behind it.
  - aviary_perch_4 has aviary_bird_09 at the front and aviary_bird_03 behind it.
  - aviary_perch_5 has aviary_bird_14 at the front and aviary_bird_06 behind it.
  - aviary_perch_6 has aviary_bird_07 at the front and aviary_bird_11 behind it.
  - aviary_perch_7 has aviary_bird_04 at the front and aviary_bird_01 behind it.
  - aviary_perch_8 is clear (no birds).
- The birds aviary_bird_12, aviary_bird_08, aviary_bird_13, aviary_bird_05, aviary_bird_03, aviary_bird_06, aviary_bird_11, and aviary_bird_01 are clear, meaning there are no birds behind them.

Your goal is to rearrange the birds to the following configuration:
- aviary_perch_0 has aviary_bird_00 at the front and aviary_bird_09 behind it.
- aviary_perch_1 has aviary_bird_01 at the front and aviary_bird_10 behind it.
- aviary_perch_2 has aviary_bird_02 at the front and aviary_bird_11 behind it.
- aviary_perch_3 has aviary_bird_03 at the front and aviary_bird_12 behind it.
- aviary_perch_4 has aviary_bird_04 at the front and aviary_bird_13 behind it.
- aviary_perch_5 has aviary_bird_05 at the front and aviary_bird_14 behind it.
- aviary_perch_6 has aviary_bird_06 at the front and aviary_bird_15 behind it.
- aviary_perch_7 has aviary_bird_07 at the front.
- aviary_perch_8 has aviary_bird_08 at the front.

The objective is to achieve this goal configuration with the minimum possible cost, as indicated by the `aviary_total-cost` function.