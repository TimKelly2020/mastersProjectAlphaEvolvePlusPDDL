You are tasked with rearranging birds on perches in an aviary to match a specified configuration, aiming to minimize the total cost of moves.

Initially:
- The total cost of moves is 0.
- Birds are positioned on perches as follows:
  - Perch 0 has bird 13 at the front and bird 3 behind it.
  - Perch 1 has bird 4 at the front and bird 15 behind it.
  - Perch 2 has bird 9 at the front and bird 2 behind it.
  - Perch 3 has bird 7 at the front and bird 1 behind it.
  - Perch 4 has bird 10 at the front and bird 11 behind it.
  - Perch 5 has bird 6 at the front and bird 12 behind it.
  - Perch 6 has bird 0 at the front and bird 14 behind it.
  - Perch 7 has bird 8 at the front and bird 5 behind it.
  - Perch 8 is clear with no birds on it.
- The following birds are clear and can be moved: 3, 15, 2, 1, 11, 12, 14, and 5.

Your goal is to rearrange the birds to achieve the following configuration:
- Perch 0 should have bird 0 at the front and bird 9 behind it.
- Perch 1 should have bird 1 at the front and bird 10 behind it.
- Perch 2 should have bird 2 at the front and bird 11 behind it.
- Perch 3 should have bird 3 at the front and bird 12 behind it.
- Perch 4 should have bird 4 at the front and bird 13 behind it.
- Perch 5 should have bird 5 at the front and bird 14 behind it.
- Perch 6 should have bird 6 at the front and bird 15 behind it.
- Perch 7 should have only bird 7 on it.
- Perch 8 should have only bird 8 on it.

The objective is to achieve this goal with the minimum possible cost, as indicated by the `aviary_total-cost` function.