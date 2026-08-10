You are tasked with planning the compounding and administering of capsules to patients in a medical environment, where some patients are sensitive to allergens.

The environment consists of a pharmacy, wards, patients, shells, compounds, carts, and capsules. Capsules can be compounded with or without allergens, placed on carts, moved between places, and administered to patients.

Initially:
- There are two carts, med_cart1 and med_cart2, both located at the pharmacy.
- There are seven shell portions (med_shell1 to med_shell7) available in the pharmacy.
- There are seven compound portions (med_compound1 to med_compound7) available in the pharmacy.
- Shell portions med_shell5 and med_shell2 are free of allergens.
- Compound portions med_compound7 and med_compound6 are free of allergens.
- Patients med_patient4 and med_patient7 are sensitive to allergens.
- Patients med_patient1, med_patient2, med_patient3, med_patient5, and med_patient6 are not sensitive to allergens.
- Patients are queued at different wards:
  - med_patient1, med_patient2, med_patient3, and med_patient7 are queued at med_ward1.
  - med_patient4 and med_patient6 are queued at med_ward3.
  - med_patient5 is queued at med_ward1.
- Ten capsules (med_sandw1 to med_sandw10) do not exist yet.

Your goal is to ensure that all patients (med_patient1 to med_patient7) are administered their respective capsules. This involves compounding the capsules, placing them on carts, moving the carts to the wards, and administering the capsules to the patients, taking into account the allergen sensitivities of med_patient4 and med_patient7.