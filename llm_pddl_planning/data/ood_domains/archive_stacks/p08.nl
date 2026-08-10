You are managing a library system with a library arm that can handle books for various operations such as checking out, returning, reshelving, and unshelving.

Initially:
- The library arm is empty.
- Book lib_b1 is resting on book lib_b3.
- Book lib_b2 is resting on the shelf.
- Book lib_b3 is resting on book lib_b2.
- Book lib_b4 is resting on book lib_b5.
- Book lib_b5 is resting on book lib_b1.
- Book lib_b6 is resting on book lib_b4 and is uncovered.

Your goal is to achieve the following configuration:
- Book lib_b1 must be resting on book lib_b6.
- Book lib_b3 must be resting on book lib_b5.
- Book lib_b6 must be resting on book lib_b2.

The library arm must be empty at the end of the task, and all other conditions regarding the books' states (such as being checked out or uncovered) are not specified in the goal and therefore can be in any state that does not conflict with achieving the goal configuration.