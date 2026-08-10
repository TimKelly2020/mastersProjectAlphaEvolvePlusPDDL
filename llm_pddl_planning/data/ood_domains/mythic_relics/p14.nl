You are managing a logistics operation that involves transporting packages to specific locations using trucks and airplanes.

Initially:
- There are 9 packages (obj11 to obj33).
- There are 3 trucks (tru1 to tru3).
- There are 3 cities (cit1 to cit3), each with a position (pos1 to pos3) and an airport (apt1 to apt3).
- There is 1 airplane (apn1).
- Airplane apn1 is at airport apt3.
- Each truck is at a corresponding position (tru1 at pos1, tru2 at pos2, tru3 at pos3).
- Each package is at a corresponding position (obj11, obj12, obj13 at pos1; obj21, obj22, obj23 at pos2; obj31, obj32, obj33 at pos3).
- Each position and airport is in the corresponding city (pos1 and apt1 in cit1; pos2 and apt2 in cit2; pos3 and apt3 in cit3).

Your goal is to achieve the following package distribution:
- Package obj22 at position pos3.
- Package obj13 at position pos2.
- Package obj32 at airport apt2.
- Package obj33 at airport apt3.
- Package obj23 at airport apt2.
- Package obj31 at airport apt1.
- Package obj21 at position pos3.
- Package obj12 at position pos3.

To reach these goals, you can use the actions to load and unload packages onto trucks and airplanes, and move these vehicles within the same city or between airports.