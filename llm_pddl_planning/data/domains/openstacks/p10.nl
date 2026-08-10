You are managing a production environment where you need to fulfill orders for various products by setting up machines, making products, starting and shipping orders, and managing stacks.

Initially:
- There is one machine available for configuration.
- There are 21 counts, ranging from n0 to n20, representing the number of stacks available.
- Each count has a successor, with n0 being the initial count of stacks available and n20 being the last.
- There are 20 orders, o1 through o20, all waiting to be started.
- Each order includes various products, p1 through p20.
- The products included in each order are as follows:
  - o1 includes p2, p15, p18
  - o2 includes p3, p16, p19
  - o3 includes p7, p12, p14
  - o4 includes p1, p11, p20
  - o5 includes p6, p14, p20
  - o6 includes p13, p15, p19
  - o7 includes p5, p13, p16
  - o8 includes p7, p10, p17
  - o9 includes p3, p7, p8
  - o10 includes p4, p13, p20
  - o11 includes p9, p11, p17
  - o12 includes p8, p12, p18
  - o13 includes p1, p10, p18
  - o14 includes p15, p16, p17
  - o15 includes p2, p4, p14
  - o16 includes p5, p6, p9
  - o17 includes p2, p3, p6
  - o18 includes p8, p12, p19
  - o19 includes p1, p4, p10
  - o20 includes p5, p9, p11

Your goal is to ship all 20 orders, o1 through o20.