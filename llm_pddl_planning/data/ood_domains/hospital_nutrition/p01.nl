You are tasked with planning the compounding and administering of capsules to patients in a medical facility, taking into account the presence of allergens for certain patients.

Initially:
- There are six patients, named med_patient1 through med_patient6.
- There are six shell portions, named med_shell1 through med_shell6.
- There are six compound portions, named med_compound1 through med_compound6.
- There are two carts, named med_cart1 and med_cart2, both located at the pharmacy.
- There are three places, named med_ward1, med_ward2, and med_ward3.
- There are eight capsules, named med_sandw1 through med_sandw8, which do not exist yet.
- Shell portions med_shell1 and med_shell4 are allergen-free.
- Compound portions med_compound5 and med_compound6 are allergen-free.
- Patients med_patient3 and med_patient4 are sensitive to allergens.
- Patients med_patient1, med_patient2, med_patient5, and med_patient6 are not sensitive to allergens.
- Patients med_patient1, med_patient2, and med_patient5 are queued at med_ward1.
- Patients med_patient3 is queued at med_ward1.
- Patients med_patient4 and med_patient6 are queued at med_ward3.

Your goal is to ensure that all six patients are administered their respective capsules:
- med_patient1 must be administered a capsule.
- med_patient2 must be administered a capsule.
- med_patient3 must be administered an allergen-free capsule due to allergen sensitivity.
- med_patient4 must be administered an allergen-free capsule due to allergen sensitivity.
- med_patient5 must be administered a capsule.
- med_patient6 must be administered a capsule.