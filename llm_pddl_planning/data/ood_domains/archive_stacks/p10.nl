You are managing a library system with a library arm and a collection of books that can be checked out, returned, reshelved, and unshelved.

Initially:
- The library arm is empty.
- Book lib_b1 is resting on the shelf.
- Book lib_b2 is resting on book lib_b5 and is uncovered.
- Book lib_b3 is resting on the shelf.
- Book lib_b4 is resting on book lib_b7 and is uncovered.
- Book lib_b5 is resting on the shelf.
- Book lib_b6 is resting on book lib_b3 and is uncovered.
- Book lib_b7 is resting on book lib_b1.
- Books lib_b2, lib_b4, and lib_b6 are uncovered.

Your goal is to rearrange the books to achieve the following configuration:
- Book lib_b1 is resting on book lib_b7.
- Book lib_b2 is resting on book lib_b5.
- Book lib_b3 is resting on book lib_b2.
- Book lib_b4 is resting on book lib_b1.
- Book lib_b5 is resting on book lib_b6.
- Book lib_b7 is resting on book lib_b3.

Note that the goal does not specify the state of the library arm or whether the books are covered or uncovered, so these conditions can be in any state as long as the resting relationships between the books are as described.