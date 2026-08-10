You are managing a library system with a library arm and a collection of books. The library arm can hold, check out, return, and reshelve books.

Initially:
- The library arm is empty.
- Book lib_b1 is resting on the shelf.
- Book lib_b2 is resting on book lib_b1.
- Book lib_b3 is resting on book lib_b4.
- Book lib_b4 is resting on book lib_b2.
- Book lib_b5 is resting on book lib_b3 and is the only book that is uncovered.

Your goal is to achieve the following configuration:
- Book lib_b1 must be resting on book lib_b2.
- Book lib_b3 must be resting on book lib_b5.
- Book lib_b4 must be resting on book lib_b1.
- The library arm should be empty (implied by the domain's constraints and the lack of any condition about the arm in the goal state).