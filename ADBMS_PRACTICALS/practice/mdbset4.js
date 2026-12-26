// Scenario: Student Management System
// Create a database called CollegeDB and a collection called Students.
// use CollegeDB;
db.createCollection("Students");
// Assume these documents:
// {
//     rollNo: 101,
//     name: "Rahul",
//     age: 21,
//     course: "MCA",
//     marks: 85,
//     city: "Pune"
// }
// Insert at least 5 student documents with different values.
 db.Students.insertMany([
     {
         rollNo: 101,
         name: "Rahul",
         age: 21,
         course: "MCA",
         marks: 85,
         city: "Pune"
     },
     {
         rollNo: 102,
         name: "Priya",
         age: 22,
         course: "MBA",
         marks: 90,
         city: "Mumbai"
     },
     {
         rollNo: 103,
         name: "Amit",
         age: 20,
         course: "MCA",
         marks: 75,
         city: "Nashik"
     },
     {
         rollNo: 104,
         name: "Sneha",
         age: 23,
         course: "BCA",
         marks: 92,
         city: "Pune"
     },
     {
         rollNo: 105,
         name: "Rohit",
         age: 21,
         course: "MBA",
         marks: 68,
         city: "Nagpur"
     }
 ])
// Questions
// 1. Create or switch to the CollegeDB database.

// 2. Insert at least 5 student documents into the Students collection.

// 3. Display all student documents.
db.Students.find();
// 4. Display only name and marks of all students.
db.Students.find({},{name:1,marks:1});
// 5. Find students whose marks are greater than 75.
db.Students.find({marks:{$gt:75}});
// 6. Find students whose age is between 20 and 25.
db.Students.find({age:{$gte:20,$lte:25}});
// 7. Find students belonging to MCA course.
db.Students.find({course:"MCA"});
// 8. Update the city of the student whose rollNo is 101.
db.Students.updateOne({rollNo:101},{$set:{city:"Ratnagiri"}});
// 9. Increase marks by 5 for students whose course is MCA.
db.Students.updateMany({course:"MCA"},{$inc:{marks:5}});
// 10. Delete the student whose rollNo is 105.
db.Students.deleteOne({rollNo:105});
// 11. Count the total number of students.
db.Students.countDocuments();
// 12. Sort students according to marks in descending order.
db.Students.find().sort({marks:-1});
// 13. Display the student with the highest marks.
 db.Students.find().sort({marks:-1}).limit(1);
// 14. Find students whose city is Pune.
db.Students.find({city:"Pune"});
// 15. Display only the first 3 student documents.
db.Students.find({}).limit(3);