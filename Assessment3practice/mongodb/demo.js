// Maharashtra Education Society’s
// Institute of Management and Career Courses (IMCC), Pune
// AUTONOMOUS
// IT13: ADBMS
// Chapter 3: NoSQL Database using MongoDB
// Practical Assignment
// Create a database called College
// use College
// Create a collection of “Students” with the following attributes:
db.createCollection("Students")
// StudRollNo, StudName, Grade, Hobbies and Fees write the queries for the following
// 1. Insert at least 5 documents.
db.Students.insertOne({StudRollNo:1,StudName:"Swaraj",Grade:"A",Hobbies:["Reading", "Cooking", "Coding"],Fees:165000})
db.Students.insertOne({StudRollNo:2,StudName:"Pravin",Grade:"A",Hobbies:["Cycling", "Coding"],Fees:165000})
db.Students.insertOne({StudRollNo:3,StudName:"Om",Grade:"B",Hobbies:["Table Tennis", "Swimming"],Fees:165000})
db.Students.insertOne({StudRollNo:4,StudName:"Harsh",Grade:"B",Hobbies:["Coding", "Hiking"],Fees:165000})
db.Students.insertOne({StudRollNo:5,StudName:"Shreepad",Grade:"C",Hobbies:["Public Speaking", "Running"],Fees:90000})
// 2. Find students whose hobbies include 'Reading'
db.Students.find({Hobbies:"Reading"})
// 3. Update the grade of a student (e.g., changing ‘Shreepad’ grade to 'A')
db.Students.updateOne({StudName:"Shreepad"},{$set:{Grade:"A"}})
// 4. Increment the StudRollNo of a student by 1 (e.g., for Shreepad)
db.Students.updateOne({StudName:"Shreepad"},{$inc:{StudRollNo:1}})
// 5. Delete a student by their roll number (e.g., removing the student with StudRollNo 6)
db.Students.deleteOne({StudRollNo:6})
// 6. Count the number of students with grade 'B'
db.Students.find({Grade:"B"}).count()
// 7. Sort students by their roll number in ascending order
db.Students.find().sort({StudRollNo:1})
// 8. Retrieve a page of students, skipping the first 3 documents and limiting to 2 documents
db.Students.find().skip(3).limit(2)
// 9. Find students with the grade 'A' and hobbies including 'Cycling'
db.Students.find({$and:[{Grade:"A"},{Hobbies:"Cycling"}]})
// 10. Delete any one of the documents from the collection
db.Students.deleteOne({StudRollNo:4})
// 11. Use $in and $nin to compare an array of values
db.Students.find({Hobbies:{$in:["Coding","Cooking","Cycling"]}})
db.Students.find({Hobbies:{$nin:["Coding","Cooking","Cycling"]}})
// 12. Find the total number of documents in the student’s collection using the count function
db.Students.countDocuments()
// 13. Display the documents based on the specified field using $group function
db.Students.aggregate([{$group:{_id:"$Fees",totalFees:{$sum:1}}}])
// 14. Find students whose StudRollNo is greater than 5
db.Students.find({StudRollNo:{$gt:5}})
// 15. Find students whose grade is either 'A' or 'C'
db.Students.find({$or:[{Grade:'A'},{Grade:'C'}]})
// 16. Find students with StudRollNo between 3 and 7 (inclusive)
db.Students.find({$or:[{Grade:'A'},{Grade:'C'}]})
// 17. Drop Collections and Database.
db.Students.drop()
db.dropDatabase()