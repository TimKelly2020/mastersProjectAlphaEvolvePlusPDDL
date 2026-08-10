You are managing a library system with a library arm and a collection of books that can be checked out, returned, reshelved, and unshelved.

Initially:
- The library arm is empty.
- The books are stacked in the following order:
  - Book lib_b1 is resting on book lib_b2.
  - Book lib_b2 is resting on book lib_b3.
  - Book lib_b3 is resting on book lib_b5.
  - Book lib_b4 is resting on book lib_b1.
  - Book lib_b5 is resting on the shelf.
- Only book lib_b4 is uncovered.

Your goal is to rearrange the books to achieve the following configuration:
- Book lib_b1 must be resting on book lib_b3.
- Book lib_b3 must be resting on book lib_b5.
- The conditions for other books are not specified in the goal, so they can be in any state that does not conflict with achieving the specified goal.