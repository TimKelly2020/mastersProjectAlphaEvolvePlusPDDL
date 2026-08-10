You are tasked with planning the compounding and administering of capsules to patients in a medical facility, ensuring that patients with allergen sensitivities receive allergen-free capsules.

The environment consists of a pharmacy, carts, wards, patients, shells, compounds, and capsules. Some patients are sensitive to allergens, while others are not. Capsules can be compounded with or without allergens, placed on carts, moved between places, and administered to patients.

Initially:
- There are two carts, med_cart1 and med_cart2, both located at the pharmacy.
- There are eight shell portions (med_shell1 to med_shell8) available in the pharmacy.
- There are eight compound portions (med_compound1 to med_compound8) available in the pharmacy.
- Shell portions med_shell2, med_shell7, and med_shell3 are allergen-free.
- Compound portions med_compound4, med_compound1, and med_compound5 are allergen-free.
- Patients med_patient1, med_patient4, and med_patient6 are sensitive to allergens.
- Patients med_patient8, med_patient2, med_patient3, med_patient5, and med_patient7 are not sensitive to allergens.
- Patients are queued at different wards:
  - med_patient1 and med_patient4 at med_ward2
  - med_patient2, med_patient3, med_patient5, and med_patient6 at med_ward1
  - med_patient7 at med_ward2
  - med_patient8 at med_ward3
- Eleven capsules (med_sandw1 to med_sandw11) do not exist yet.

Your goal is to ensure that all patients (med_patient1 to med_patient8) are administered their respective capsules.