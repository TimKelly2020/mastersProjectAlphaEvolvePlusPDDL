You control a librarian in a system where the librarian can interact with books and shelves by picking up, putting down, reshelving, and unshelving books.

Initially:
- Book lib_B is uncovered (lib_CLEAR lib_B).
- Book lib_D is on the table (lib_ONTABLE lib_D).
- Book lib_B is on top of book lib_C (lib_ON lib_B lib_C).
- Book lib_C is on top of book lib_A (lib_ON lib_C lib_A).
- Book lib_A is on top of book lib_D (lib_ON lib_A lib_D).
- The librarian's hands are empty (lib_HANDEMPTY).

Your goal is to achieve the following configuration:
- Book lib_D is on top of book lib_C (lib_ON lib_D lib_C).
- Book lib_C is on top of book lib_A (lib_ON lib_C lib_A).
- Book lib_A is on top of book lib_B (lib_ON lib_A lib_B).