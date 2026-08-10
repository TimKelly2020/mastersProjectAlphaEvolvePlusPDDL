You are managing a library system with a library arm and a collection of books. The system allows for books to be checked out, returned, reshelved, and unshelved.

Initially:
- The library arm is empty.
- Book lib_b1 is resting on the shelf.
- Book lib_b2 is resting on book lib_b3.
- Book lib_b3 is resting on book lib_b1.
- Book lib_b4 is resting on the shelf and is uncovered.
- Book lib_b5 is resting on book lib_b2 and is uncovered.
- Book lib_b6 is resting on the shelf and is uncovered.

Your goal is to achieve the following configuration:
- Book lib_b3 must be resting on book lib_b5.
- Book lib_b4 must be resting on book lib_b3.