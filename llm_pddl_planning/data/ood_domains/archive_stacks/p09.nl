You are managing a library system with a library arm and a collection of books that can be checked out, returned, reshelved, and unshelved.

Initially:
- The library arm is empty.
- Books lib_b1, lib_b2, lib_b5, and lib_b6 are resting on the shelf.
- Book lib_b3 is resting on book lib_b6.
- Book lib_b4 is resting on book lib_b7.
- Book lib_b7 is resting on book lib_b3.
- Books lib_b1, lib_b2, lib_b4, and lib_b5 are uncovered.

Your goal is to rearrange the books to achieve the following configuration:
- Book lib_b1 is resting on book lib_b2.
- Book lib_b2 is resting on book lib_b6.
- Book lib_b3 is resting on book lib_b7.
- Book lib_b5 is resting on book lib_b3.
- Book lib_b6 is resting on book lib_b5.
- Book lib_b7 is resting on book lib_b4.

During this process, you must use the library arm to manipulate the books according to the actions defined in the domain, ensuring that books are properly checked out, returned, reshelved, and unshelved as needed to achieve the goal state.