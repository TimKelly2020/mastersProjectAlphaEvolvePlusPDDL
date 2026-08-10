You are managing a library system with a library arm and a collection of books. The system allows for checking out books, returning them, reshelving them on top of other books, and unshelving them from the stack.

Initially:
- The library arm is empty.
- Book lib_b1 is resting on book lib_b4.
- Book lib_b2 is resting on the shelf.
- Book lib_b3 is resting on book lib_b1 and is uncovered.
- Book lib_b4 is resting on book lib_b2.

Your goal is to rearrange the books in the following order:
- Book lib_b1 should be resting on book lib_b2.
- Book lib_b2 should be resting on book lib_b3.
- Book lib_b3 should be resting on book lib_b4.

To achieve this goal, you will need to use the library arm to manipulate the books according to the actions defined in the domain, ensuring that the preconditions for each action are met before execution.