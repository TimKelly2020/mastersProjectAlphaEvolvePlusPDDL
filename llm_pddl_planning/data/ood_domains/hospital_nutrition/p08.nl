You are tasked with planning the compounding and administering of capsules to patients in a medical environment, where some patients are sensitive to allergens.

Initially:
- There are three carts (med_cart1, med_cart2, med_cart3) at the pharmacy.
- There are ten shell portions (med_shell1 to med_shell10) available in the pharmacy.
- There are ten compound portions (med_compound1 to med_compound10) available in the pharmacy.
- Four shell portions (med_shell2, med_shell9, med_shell4, med_shell8) are allergen-free.
- Four compound portions (med_compound2, med_compound8, med_compound4, med_compound1) are allergen-free.
- There are ten patients (med_patient1 to med_patient10), with patients 1, 10, 3, and 4 being sensitive to allergens, and the rest are not sensitive.
- Patients are queued at different wards:
  - med_patient1 and med_patient4 are at med_ward2.
  - med_patient2 and med_patient3 are at med_ward1.
  - med_patient5, med_patient6, and med_patient7 are at med_ward3.
  - med_patient8 is at med_ward2.
  - med_patient9 is at med_ward1.
  - med_patient10 is at med_ward3.
- There are thirteen capsules (med_sandw1 to med_sandw13) that do not exist yet.

Your goal is to ensure that all patients (med_patient1 to med_patient10) are administered their respective capsules.

To achieve this goal, you can perform the following actions:
1. Compound an allergen-free capsule using an allergen-free shell and allergen-free compound.
2. Compound a regular capsule that may contain allergens using a shell and compound.
3. Place a compounded capsule on a cart.
4. Administer an allergen-free capsule to a patient who is sensitive to allergens.
5. Administer a regular capsule to a patient who is not sensitive to allergens.
6. Move a cart from one place to another.

The compounding and administering must be done in such a way that patients sensitive to allergens receive allergen-free capsules, and the other patients receive regular capsules. Carts must be used to transport the capsules from the pharmacy to the wards where patients are waiting.