// Create a database called University.
// use University
// Create a collection called Employees with the following attributes:
db.createCollection("Employees")
// EmpID, EmpName, Department, Salary, Skills and JoiningDate.
// Write MongoDB queries for the following:
// 1. Insert at least 5 documents into the Employees collection.
db.Employees.insertOne({EmpID:101,EmpName:"Swaraj",Department:"MCA",Salary:75000,Skills:["Java","Web Tech","Postman"],DOJ: ISODate("2026-01-01")})
db.Employees.insertOne({EmpID:102,EmpName:"Pravin",Department:"MCA",Salary:65000,Skills:["Python","Git"],DOJ: ISODate("2026-02-02")})
db.Employees.insertOne({EmpID:103,EmpName:"Om",Department:"MCA",Salary:45000,Skills:["Research","Excel"],DOJ: ISODate("2026-01-03")})
db.Employees.insertOne({EmpID:104,EmpName:"Harsh",Department:"MCA",Salary:55000,Skills:["CICD","Django"],DOJ: ISODate("2026-04-04")})
db.Employees.insertOne({EmpID:105,EmpName:"Shreepad",Department:"MBA",Salary:65000,Skills:["TallyPrime","Costing"],DOJ: ISODate("2026-04-05")})
// 2. Find employees whose skills include 'Python'.
db.Employees.find({Skills:"Python"})
// 3. Update the department of an employee (e.g., change Amit's department to 'IT').
db.Employees.updateOne({EmpName:"Shreepad"},{$set:{Department:"IT"}})
// 4. Increment the salary of an employee (e.g., increase Rahul's salary by 5000).
db.Employees.updateOne({EmpName:"Shreepad"},{$inc:{Salary:5000}})
// 5. Delete an employee using their EmpID (e.g., remove the employee with EmpID 104).
db.Employees.deleteOne({EmpID:104})
// 6. Count the number of employees working in the 'IT' department.
db.Employees.find({Department:"IT"}).count()
// 7. Sort employees by their salary in descending order.
db.Employees.find().sort({Salary:-1})
// 8. Retrieve a page of employees by skipping the first 2 documents and limiting the result to 3 documents.
db.Employees.find().skip(2).limit(3)
// 9. Find employees whose department is 'IT' and skills include 'Java'.
db.Employees.find({$and:[{Department:"IT",Skills:"Java"}]})
// 10. Delete any one document from the collection.
db.Employees.deleteOne({EmpID:106})
// 11. Use $in and $nin to find employees belonging to specified departments.
db.Employees.find({Department:{$in:["MBA","MCA"]}})
db.Employees.find({Department:{$nin:["MBA","MCA"]}})
// 12. Find the total number of documents using the count() function.
db.Employees.countDocuments()
// 13. Use $group to display employees grouped by department.
db.Employees.aggregate({$group:{_id:"$Department"}})
// 14. Find employees whose salary is greater than 30000.
db.Employees.find({Salary:{$gt:30000}})
// 15. Find employees whose department is either 'IT' or 'HR'.
db.Employees.find({$or:[{Department:"IT"},{Department:"HR"}]})
// 16. Find employees whose salary is between 20000 and 50000 (inclusive).
db.Employees.find({Salary:{$gte:20000,$lte:50000}})
// 17. Use $push to add a new skill to an employee's skills array.
db.Employees.updateMany({},{$push:{Skills:"Teaching"}})
// 18. Use $unset to remove the JoiningDate field from multiple documents.
db.Employees.updateMany({},{$unset:{DOJ:""}})
// 19. Find employees whose EmpName starts with 'A' using regex.
db.Employees.find({EmpName:{$regex:"^A"}})
// 20. Use $expr to find employees whose salary is greater than another numeric field, such as bonus.
db.Employees.updateMany({},{$set:{Bonus:500}})
db.Employees.find({$expr:{$gt:["$Salary","$Bonus"]}})
// 21. Drop the Employees collection.
db.Employees.drop()
// 22. Drop the University database.
db.dropDatabase()