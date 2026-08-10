You are tasked with planning the compounding and administering of capsules to patients in a medical environment, where some patients are sensitive to allergens.

Initially:
- There are nine patients, med_patient1 through med_patient9.
- There are nine shell portions, med_shell1 through med_shell9, and nine compound portions, med_compound1 through med_compound9, available in the pharmacy.
- There are three carts, med_cart1 through med_cart3, all located at the pharmacy.
- Shell portions med_shell2, med_shell8, and med_shell3 are allergen-free.
- Compound portions med_compound5, med_compound1, and med_compound6 are allergen-free.
- Patients med_patient2, med_patient5, and med_patient7 are sensitive to allergens.
- Patients med_patient1, med_patient3, med_patient4, med_patient6, med_patient8, and med_patient9 are not sensitive to allergens.
- Patients are queued at different wards:
  - med_patient1 and med_patient4 are queued at med_ward2.
  - med_patient2, med_patient3, med_patient5, and med_patient6 are queued at med_ward1.
  - med_patient7, med_patient8, and med_patient9 are queued at med_ward3.
- There are twelve capsules, med_sandw1 through med_sandw12, which do not exist yet.

Your goal is to ensure that all patients, med_patient1 through med_patient9, are administered their respective capsules.

To achieve this goal, you can perform the following actions:
1. Compound an allergen-free capsule using an allergen-free shell and allergen-free compound.
2. Compound a regular capsule that may contain allergens using a shell and compound.
3. Place a capsule on a cart when both are at the pharmacy.
4. Administer an allergen-free capsule to a patient sensitive to allergens when they are waiting at the same place as the cart with the allergen-free capsule.
5. Administer a capsule to a patient not sensitive to allergens when they are waiting at the same place as the cart with the capsule.
6. Move a cart from one place to another.

You must carefully plan to compound the correct type of capsules and administer them to the right patients while considering their allergen sensitivities and the locations of the carts and patients.