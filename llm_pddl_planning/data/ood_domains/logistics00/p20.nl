You are tasked with managing a logistics system involving the transportation of packages between various locations using trucks and airplanes.

The environment consists of four cities, each with a position and an airport. There is one airplane and four trucks available for transporting packages. Each city has its own unique locations and airport, and trucks can only move within the same city.

Initially:
- There are twelve packages, obj11 through obj43, distributed across the four positions, pos1 through pos4.
- There is one airplane, apn1, located at airport apt3.
- There are four trucks, tru1 through tru4, each located at positions pos1 through pos4 respectively.
- Each position and airport is associated with a city:
  - pos1 and apt1 are in city cit1.
  - pos2 and apt2 are in city cit2.
  - pos3 and apt3 are in city cit3.
  - pos4 and apt4 are in city cit4.
- The packages are at the following locations:
  - obj11, obj12, and obj13 are at pos1.
  - obj21, obj22, and obj23 are at pos2.
  - obj31, obj32, and obj33 are at pos3.
  - obj41, obj42, and obj43 are at pos4.

Your goal is to achieve the following configuration:
- Package obj13 should be at pos2.
- Package obj21 should be at airport apt3.
- Package obj42 should be at pos4.
- Package obj41 should be at pos2.
- Package obj11 should be at airport apt2.
- Package obj22 should be at pos4.
- Package obj23 should be at airport apt4.
- Package obj32 should be at airport apt3.
- Package obj12 should be at airport apt3.
- Package obj33 should be at pos2.
- Package obj43 should be at pos1.

To accomplish these goals, you can load packages onto trucks and airplanes, unload them, drive trucks within the same city, and fly the airplane between airports.