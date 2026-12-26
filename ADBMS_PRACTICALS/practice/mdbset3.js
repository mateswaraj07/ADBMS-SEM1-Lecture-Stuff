// Create a database called Hospital.

// Create a collection called Patients with the following attributes:

// PatientID, PatientName, Age, Disease, BillAmount, Medicines, AdmissionDate.

// Write MongoDB queries for the following:
// 1. Insert at least 6 documents into the Patients collection.
// 2. Find patients whose medicines include 'Paracetamol'.
// 3. Update the disease of a patient (e.g., change Amit's disease to 'Fever').
// 4. Increase the bill amount of a patient by 2000 using $inc.
// 5. Delete a patient using their PatientID (e.g., PatientID 106).
// 6. Count the number of patients whose disease is 'Fever'.
// 7. Sort patients by their age in ascending order.
// 8. Skip the first 2 documents and retrieve the next 3 documents.
// 9. Find patients whose age is greater than 30 and disease is 'Diabetes'.
// 10. Delete any one document from the collection.
// 11. Use $in and $nin to find patients with specified diseases.
// 12. Count all documents using count().
// 13. Group patients by disease and calculate the total number of patients in each disease using $group and $sum.
// 14. Find patients whose bill amount is less than 10000.
// 15. Find patients whose disease is either 'Fever' or 'Diabetes' using $or.
// 16. Find patients whose age is between 20 and 50 (inclusive).
// 17. Add 'Vitamin C' to the medicines array of all patients using $push.
// 18. Remove the AdmissionDate field from multiple documents using $unset.
// 19. Find patients whose names end with 'a' using regex.
// 20. Use $expr to find patients whose bill amount is greater than their discount.
// 21. Find patients admitted after 2026-01-01.
// 22. Drop the Patients collection.
// 23. Drop the Hospital database.