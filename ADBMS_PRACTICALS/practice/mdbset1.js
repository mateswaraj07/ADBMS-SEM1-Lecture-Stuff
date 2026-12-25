// Create a database called College
// Create a collection of “Students” with the following attributes:
// StudRollNo, StudName, Grade, Hobbies and Fees write the queries for the following
// use College_DB
db.createCollection("students")
// 1. Insert at least 5 documents.
db.students.insertMany([{StudRollNo:1,StudName:"Swaraj",Grade:"A", Hobbies:["Coding","Cooking"],Fees: 165000},
                        {StudRollNo:2,StudName:"Pravin",Grade:"A",Hobbies:["Swimming","Cycling"],Fess:165000}])
db.students.insertOne({StudRollNo:3,StudName:"Om",Grade:"B", Hobbies:["Cricket","Table Tennis"],Fees: 100000})
db.students.insertOne({StudRollNo:4,StudName:"Harsh",Grade:"C", Hobbies:["Cricket","Volley Ball"],Fees: 50000})
db.students.insertOne({StudRollNo:5,StudName:"Shreepad",Grade:"D", Hobbies:["Cricket","Dancing"],Fees: 78000})
 db.students.insertOne({StudRollNo:6,StudName:"Mahesh",Grade:"D", Hobbies:["Cricket","Reading"],Fees: 78000})
// 2. Find students whose hobbies include 'Reading'
db.students.find({Hobbies:"Reading"})
// 3. Update the grade of a student (e.g., changing ‘Smith’ grade to 'A')
db.students.updateOne({StudName:"Shreepad"},{$set:{Grade:"A"}})
// 4. Increment the StudRollNo of a student by 1 (e.g., for Kiran)
db.students.updateOne({StudName:"Mahesh"},{$inc:{StudRollNo:1}})
// 5. Delete a student by their roll number (e.g., removing the student with StudRollNo 4)
db.students.deleteOne({StudRollNo:7})
// 6. Count the number of students with grade 'B'
db.students.find({Grade:"B"}).count()
// 7. Sort students by their roll number in ascending order
db.students.find().sort({StudRollNo:1})
// 8. Retrieve a page of students, skipping the first 3 documents and limiting to 2 documents
db.students.find().skip(3).limit(2)
// 9. Find students with the grade 'A' and hobbies including 'Cycling'
db.students.find({$and:[{Grade:"A"},{Hobbies:"Cycling"}]})
// 10. Delete any one of the documents from the collection
db.students.deleteOne({StudRollNo:5})
// 11. Use $in and $nin to compare an array of values
db.students.find({Hobbies:{$in:["Cycling","Coding"]}})
db.students.find({Hobbies:{$nin:["Cycling","Coding"]}})
// 12. Find the total number of documents in the student’s collection using the count function
db.students.countDocuments()
// 13. Display the documents based on the specified field using $group function
db.students.aggregate([{$group:{_id:"$Fees",totalFees:{$sum:1}}}])
// 14. Find students whose StudRollNo is greater than 5
db.students.find({StudRollNo:{$gte:5}})
// 15. Find students whose grade is either 'A' or 'C'
db.students.find({$or:[{Grade:"A",Grade:"C"}]})
// 16. Find students with StudRollNo between 1 and 4 (inclusive)
db.students.find({StudRollNo:{$gte:1},StudRollNo:{$lte:4}})
// 17. Drop Collections and Database.
db.students.drop()
db.dropDatabase()