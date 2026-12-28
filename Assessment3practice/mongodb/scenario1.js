// Case Study 1 – Employee Management System
// 30 Marks Practice
//  Moderate
// Problem Statement
// A company wants to develop an Employee Management System using MongoDB.
// Create a database named CompanyDB and a collection named Employees.
// Each employee document should contain the following fields:
// {
//     empId: 101,
//     name: "Rahul",
//     age: 25,
//     department: "IT",
//     salary: 45000,
//     skills: ["Python", "SQL"],
//     address: {
//         city: "Pune",
//         pincode: 411001
//     },
//     isActive: true
// }
// Your tasks
// Q1. Database and Collection (3 Marks)
// 1. Switch to the CompanyDB database.
// use companyDB
// 2. Create a collection named Employees.
db.createCollection("Employees")
// Q2. Insert Documents (5 Marks)
// Insert the following five employees into the Employees collection.
// empId	Name	Age	Department	Salary
// 101	Rahul	25	IT	45000
// 102	Priya	28	HR	35000
// 103	Amit	30	IT	55000
// 104	Sneha	24	Finance	40000
// 105	Karan	27	HR	38000
// Additional requirements:
// - Each employee must have a skills array.
// - Each employee must have an address embedded document containing city and pincode.
// - Each employee must have an isActive Boolean field.
db.Employees.insertOne({empID:101,Name:"Rahul",age:25,department:"IT",salary:45000,address:{city:"Pune",pincode:411024},isActive:true,skills:["Python","SQL"]})
db.Employees.insertOne({empID:102,Name:"Priya",age:28,department:"HR",salary:35000,address:{city:"Mumbai",pincode:401045},isActive:false,skills:["MSOffice","Team Collab"]})
db.Employees.insertOne({empID:103,Name:"Amit",age:30,department:"IT",salary:55000,address:{city:"Nashik",pincode:345045},isActive:true,skills:["Java","Dot Net"]})
db.Employees.insertOne({empID:104,Name:"Sneha",age:24,department:"Finance",salary:40000,address:{city:"Nagpur",pincode:445049},isActive:true,skills:["Tally Prime"]})
db.Employees.insertOne({empID:105,Name:"Karan",age:27,department:"HR",salary:38000,address:{city:"Kolhapur",pincode:895049},isActive:false,skills:["Communication"]})
// Q3. Basic Read Operations (6 Marks)
// Write queries to:
// 1. Display all employee documents.
db.Employees.find()
// 2. Display only employees belonging to the IT department.
db.Employees.find({department:"IT"})
// 3. Find the employee whose empId is 103.
db.Employees.find({empID:103})
// 4. Display employees whose salary is greater than 40000.
db.Employees.find({salary:{$gt:40000}})
// 5. Display only employee names and salaries, excluding _id.
db.Employees.find({},{Name:1,salary:1,_id:0})
// 6. Find employees whose age is less than or equal to 25.
db.Employees.find({age:{$lte:25}})
// Q4. Update Operations (5 Marks)
// 1. Increase Rahul's salary to 50000.
db.Employees.updateOne({Name:"Rahul"},{$inc:{salary:5000}})
// 2. Change Priya's department from HR to Finance.
db.Employees.updateOne({Name:"Priya"},{$set:{department:"Finance"}})
// 3. Add a new field designation: "Manager" to Amit.
db.Employees.updateOne({Name:"Amit"},{$set:{designation:"Manager"}})
// 4. Increase the salary of all IT employees by 5000.
db.Employees.updateMany({department:"IT"},{$inc:{salary:5000}})
// 5. Change Sneha's isActive status to false.
db.Employees.updateOne({Name:"Sneha"},{$set:{isActive:false}})
// Q5. Delete Operations (3 Marks)
// 1. Delete employee Karan.
db.Employees.deleteOne({Name:"Karan"})
// 2. Delete all employees belonging to HR.
db.Employees.deleteMany({department:"HR"})
// 3. Display all remaining employees.
db.Employees.find()
// Q6. Arrays and Embedded Documents (8 Marks)
// 1. Find employees having "Python" in their skills.
db.Employees.find({skills:{$in:["Python"]}})
// 2. Add "Java" to Rahul's skills.
db.Employees.updateOne({Name:"Rahul"},{$push:{skills:"Java"}})
// 3. Remove "SQL" from Rahul's skills.
db.Employees.updateOne({Name:"Rahul"},{$pull:{skills:"SQL"}})
// 4. Find employees living in Pune.
db.Employees.find({"address.city":"Pune"})
// 5. Change Amit's city to Mumbai.
db.Employees.updateOne({Name:"Amit"},{$set:{"address.city":"Mumbai"}})
// 6. Find employees whose pincode is 411001.
db.Employees.find({"address.pincode":411001})
// 7. Find employees having both "Python" and "SQL" in their skills.
db.Employees.find({skills:{$in:["Python","SQL"]}})
// 8. Count the total number of employees.
db.Employees.countDocuments()