You are tasked with rearranging birds on perches in an aviary to match a specified configuration, aiming to minimize the total cost of moves.

Initially:
- The total cost of moves is 0.
- Birds are positioned as follows:
  - Perch 0 has bird 13 at the front and bird 7 behind it. Bird 7 is clear.
  - Perch 1 has bird 4 at the front and bird 8 behind it. Bird 8 is clear.
  - Perch 2 has bird 12 at the front and bird 6 behind it. Bird 6 is clear.
  - Perch 3 has bird 10 at the front and bird 5 behind it. Bird 5 is clear.
  - Perch 4 has bird 14 at the front and bird 1 behind it. Bird 1 is clear.
  - Perch 5 has bird 15 at the front and bird 11 behind it. Bird 11 is clear.
  - Perch 6 has bird 3 at the front and bird 9 behind it. Bird 9 is clear.
  - Perch 7 has bird 0 at the front and is clear.
  - Perch 8 has bird 2 at the front and is clear.

Your goal is to achieve the following configuration with the minimum possible cost:
- Perch 0 should have bird 0 at the front and bird 9 behind it.
- Perch 1 should have bird 1 at the front and bird 10 behind it.
- Perch 2 should have bird 2 at the front and bird 11 behind it.
- Perch 3 should have bird 3 at the front and bird 12 behind it.
- Perch 4 should have bird 4 at the front and bird 13 behind it.
- Perch 5 should have bird 5 at the front and bird 14 behind it.
- Perch 6 should have bird 6 at the front and bird 15 behind it.
- Perch 7 should have only bird 7 at the front.
- Perch 8 should have only bird 8 at the front.

The total cost of moves should be minimized as indicated by the `aviary_total-cost` function.