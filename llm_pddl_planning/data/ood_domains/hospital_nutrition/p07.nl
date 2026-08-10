You are tasked with planning the compounding and administering of capsules to patients in a medical environment, where some patients are sensitive to allergens.

Initially:
- There are nine patients, med_patient1 through med_patient9.
- There are nine shell portions, med_shell1 through med_shell9, and nine compound portions, med_compound1 through med_compound9, all available in the pharmacy.
- There are three carts, med_cart1 through med_cart3, all located at the pharmacy.
- There are three wards, med_ward1 through med_ward3.
- There are twelve capsules, med_sandw1 through med_sandw12, which do not exist yet.
- Shells med_shell6, med_shell2, and med_shell7 are allergen-free.
- Compounds med_compound9, med_compound4, and med_compound5 are allergen-free.
- Patients med_patient9, med_patient2, and med_patient3 are sensitive to allergens.
- Patients med_patient1, med_patient4, med_patient5, med_patient6, med_patient7, and med_patient8 are not sensitive to allergens.
- Patients are queued at the following wards:
  - med_patient1 and med_patient3 are at med_ward3.
  - med_patient2, med_patient4, med_patient5, and med_patient6 are at med_ward1.
  - med_patient7 is at med_ward3.
  - med_patient8 and med_patient9 are at med_ward2.

Your goal is to ensure that all patients, med_patient1 through med_patient9, are administered their respective capsules.

To achieve this, you may need to compound capsules with or without allergens, place them on carts, move the carts to the wards, and administer the capsules to the patients, taking into account the allergen sensitivities of each patient.