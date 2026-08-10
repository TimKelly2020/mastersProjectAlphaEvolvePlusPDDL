You are tasked with rearranging birds on perches in an aviary to match a specified configuration, aiming to minimize the total cost of moves.

Initially:
- The total cost of moves is 0.
- Birds are positioned on perches and behind other birds as follows:
  - aviary_bird_07 is on aviary_perch_00, with aviary_bird_16 behind it.
  - aviary_bird_12 is on aviary_perch_01, with aviary_bird_19 behind it.
  - aviary_bird_09 is on aviary_perch_02, with aviary_bird_18 behind it.
  - aviary_bird_14 is on aviary_perch_03, with aviary_bird_01 behind it.
  - aviary_bird_05 is on aviary_perch_04, with aviary_bird_11 behind it.
  - aviary_bird_00 is on aviary_perch_05, with aviary_bird_03 behind it.
  - aviary_bird_17 is on aviary_perch_06, with aviary_bird_04 behind it.
  - aviary_bird_15 is on aviary_perch_07, with aviary_bird_10 behind it.
  - aviary_bird_06 is on aviary_perch_08, with aviary_bird_20 behind it.
  - aviary_bird_21 is on aviary_perch_09, with aviary_bird_02 behind it.
  - aviary_bird_08 is on aviary_perch_10 and is clear.
  - aviary_bird_13 is on aviary_perch_11 and is clear.
- The following birds are clear and can be moved: aviary_bird_16, aviary_bird_19, aviary_bird_18, aviary_bird_01, aviary_bird_11, aviary_bird_03, aviary_bird_04, aviary_bird_10, aviary_bird_20, and aviary_bird_02.

Your goal is to rearrange the birds so that:
- aviary_bird_00 is on aviary_perch_00 with aviary_bird_12 behind it.
- aviary_bird_01 is on aviary_perch_01 with aviary_bird_13 behind it.
- aviary_bird_02 is on aviary_perch_02 with aviary_bird_14 behind it.
- aviary_bird_03 is on aviary_perch_03 with aviary_bird_15 behind it.
- aviary_bird_04 is on aviary_perch_04 with aviary_bird_16 behind it.
- aviary_bird_05 is on aviary_perch_05 with aviary_bird_17 behind it.
- aviary_bird_06 is on aviary_perch_06 with aviary_bird_18 behind it.
- aviary_bird_07 is on aviary_perch_07 with aviary_bird_19 behind it.
- aviary_bird_08 is on aviary_perch_08 with aviary_bird_20 behind it.
- aviary_bird_09 is on aviary_perch_09 with aviary_bird_21 behind it.
- aviary_bird_10 is on aviary_perch_10 and is clear.
- aviary_bird_11 is on aviary_perch_11 and is clear.

The objective is to achieve this goal configuration with the minimum possible cost, as indicated by the `aviary_total-cost` function.