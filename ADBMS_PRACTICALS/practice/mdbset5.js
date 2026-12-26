// Employee Management System
// Database: CompanyDB

// Collection: Employees
// Sample document
// {
//     empId: 101,
//     name: "Rahul",
//     age: 25,
//     department: "IT",
//     salary: 45000,
//     skills: ["Python", "SQL"],
//     city: "Pune"
// }
// Insert at least 5 employee documents with different values.
// Questions
// 1. Create or switch to CompanyDB. (0.5)
// use CompanyDB;
// 2. Insert at least 5 employee documents. (0.5)
db.Employees.insertMany([
    {
        empId: 101,
        name: "Rahul",
        age: 25,
        department: "IT",
        salary: 45000,
        skills: ["Python", "SQL"],
        city: "Pune"
    },
    {
        empId: 102,
        name: "Priya",
        age: 28,
        department: "HR",
        salary: 55000,
        skills: ["Communication", "Recruitment"],
        city: "Mumbai"
    },
    {
        empId: 103,
        name: "Amit",
        age: 30,
        department: "Finance",
        salary: 60000,
        skills: ["Accounting", "Excel"],
        city: "Nashik"
    },
    {
        empId: 104,
        name: "Sneha",
        age: 24,
        department: "IT",
        salary: 40000,
        skills: ["Java", "MongoDB"],
        city: "Pune"
    },
    {
        empId: 105,
        name: "Rohit",
        age: 27,
        department: "Marketing",
        salary: 50000,
        skills: ["SEO", "Digital Marketing"],
        city: "Nagpur"
    }
])
// 3. Display employees whose salary is greater than 40000
//    AND age is less than 30 using $and. (0.5)
db.Employees.find({$and:[{salary:{$gt:40000}},{age:{$lt:30}}]});
// 4. Display employees who belong to either IT or HR
//    department using $or. (0.5)
db.Employees.find({$or:[{department:"HR"},{department:"IT"}]});
// 5. Display employees whose department is NOT IT
//    using $ne. (0.5)
 db.Employees.find({department:{$ne:"IT"}});
// 6. Display employees whose salary is between 30000 and 60000
//    using comparison operators. (0.5)
db.Employees.find({salary:{$gte:30000,$lte:60000}});
// 7. Display employees who have Python in their skills array
//    using array matching. (0.5)
db.Employees.find({skills:{$in:["Python"]}});
// 8. Add 5000 to the salary of employees belonging
//    to the IT department using $inc. (0.5)
db.Employees.updateMany({department:"IT"},{$inc:{salary:5000}});
// 9. Remove the city field from the employee whose empId is 103
//    using $unset. (0.5)
db.Employees.updateOne({empId:103},{$unset:{city:""}})
// 10. Rename the field department to deptName
//     using $rename. (0.5)
db.Employees.updateMany({},{$rename:{department:"deptName"}})
// 11. Add "MongoDB" to the skills array of employee 101
//     using $push. (0.5)
db.Employees.updateOne({empId:101},{$push:{skills:"MongoDB"}})
// 12. Remove "SQL" from the skills array of employee 101
//     using $pull. (0.5)
db.Employees.updateOne({empId:101},{$pull:{skills:"SQL"}})
// 13. Display employees whose salary is not equal to 50000
//     using $ne. (0.5)
db.Employees.find({salary:{$ne:50000}});
// 14. Display the total number of employees in each department
//     using aggregate() and $group. (1)
 db.Employees.aggregate([{$group:{_id:"$department",totalEmployee:{$sum:1}}}])
// 15. Find the average salary of employees in each department
//     using aggregate() and $avg. (1)
 db.Employees.aggregate([{$group:{_id:"$department",avgSalary:{$avg:"$salary"}}}])
// 16. Display the employee with the second-highest salary
//     using sort() and skip(). (1)
db.Employees.find({}).sort({salary:-1}).skip(1).limit(1);
// 17. Display the top 3 highest-paid employees. (0.5)
db.Employees.find({}).sort({salary:-1}).limit(3);
// 18. Delete employees whose age is less than 20. (0.5)
db.Employees.deleteOne({age:{$lt:20}})