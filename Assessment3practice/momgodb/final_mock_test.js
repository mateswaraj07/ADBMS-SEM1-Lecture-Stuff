// Final Mock Test – MongoDB
// 30 Marks
// Final Practice
// Case-study based
// Case Study: Hospital Management System
// A hospital wants to maintain patient records using MongoDB.
// Database: HospitalDB
// Collection: Patients
// Each patient document should contain:
// {
//     patientId: 101,
//     name: "Rahul",
//     age: 25,
//     disease: "Fever",
//     billAmount: 5000,
//     medicines: ["Paracetamol", "Vitamin C"],
//     doctor: {
//         name: "Dr. Sharma",
//         department: "General"
//     },
//     isDischarged: false
// }
// Questions
// Q1. Database and Insertion (5 Marks)
// 1. Create/use the HospitalDB database.
// use HospitalDB
// 2. Create the Patients collection.
db.createCollection("Patients")
// 3. Insert 5 patient documents using insertMany().
db.Patients.insertMany([
    {
        patientId: 101,
        name: "Rahul",
        age: 25,
        disease: "Fever",
        billAmount: 5000,
        medicines: ["Paracetamol", "Vitamin C"],
        doctor: {
            name: "Dr. Sharma",
            department: "General"
        },
        isDischarged: false
    },
    {
        patientId: 102,
        name: "Priya",
        age: 30,
        disease: "Diabetes",
        billAmount: 12000,
        medicines: ["Metformin", "Insulin"],
        doctor: {
            name: "Dr. Patil",
            department: "Endocrinology"
        },
        isDischarged: true
    },
    {
        patientId: 103,
        name: "Amit",
        age: 45,
        disease: "Heart Disease",
        billAmount: 25000,
        medicines: ["Aspirin", "Atorvastatin"],
        doctor: {
            name: "Dr. Deshmukh",
            department: "Cardiology"
        },
        isDischarged: false
    },
    {
        patientId: 104,
        name: "Sneha",
        age: 22,
        disease: "Migraine",
        billAmount: 8000,
        medicines: ["Sumatriptan", "Ibuprofen"],
        doctor: {
            name: "Dr. Joshi",
            department: "Neurology"
        },
        isDischarged: true
    },
    {
        patientId: 105,
        name: "Rohan",
        age: 35,
        disease: "Asthma",
        billAmount: 15000,
        medicines: ["Salbutamol", "Budesonide"],
        doctor: {
            name: "Dr. Kulkarni",
            department: "Pulmonology"
        },
        isDischarged: false
    }
])
// Q2. Basic Queries (5 Marks)
// 1. Display all patients.
db.Patients.find()
// 2. Find patients whose age is greater than 30.
db.Patients.find({age:{$gt:30}})
// 3. Display only name and disease using projection.
db.Patients.find({},{name:1,disease:1,_id:0})
// 4. Find patients suffering from Fever.
db.Patients.find({disease:"Fever"})
// 5. Find patients whose bill amount is between 3000 and 8000.
db.Patients.find({billAmount:{$gte:3000,$lte:8000}})
// Q3. Update and Delete (5 Marks)
// 1. Increase Rahul's bill amount by 1000.
db.Patients.updateOne({name:"Rahul"},{$inc:{billAmount:5000}})
// 2. Decrease Priya's bill amount by 500.
db.Patients.updateOne({name:"Priya"},{$inc:{billAmount:-500}})
// 3. Change Amit's disease to "Recovered".
db.Patients.updateOne({name:"Amit"},{$set:{disease:"Recovered"}})
// 4. Remove the isDischarged field from all documents.
db.Patients.updateMany({},{$unset:{isDischarged:""}})
// 5. Delete one patient whose age is below 18.
db.Patients.deleteOne({age:{$lt:18}})
// Q4. Arrays, Embedded Documents and Regex (5 Marks)
// 1. Find patients who take "Paracetamol".
db.Patients.find({medicines:"Paracetamol"})
// 2. Find patients who take both "Paracetamol" and "Vitamin C".
db.Patients.find({$and:[{medicines:"Paracetamol",medicines:"Vitamin C"}]})
// 3. Add "Calcium" to Priya's medicines.
 db.Patients.updateOne({name:"Priya"},{$push:{medicines:"Calcium"}})
// 4. Find patients belonging to the "General" department.
db.Patients.find({department:"General"})
// 5. Find patients whose names start with "R".
db.Patients.find({ name: { $regex: "^R", $options: "i" } })
// Q5. Aggregation and Dates (10 Marks)
// 1. Count the number of patients in each disease category.
db.Patients.aggregate([{$group:{_id:"$disease",count:{$sum:1}}}])
// 2. Calculate the total bill amount for each disease.
db.Patients.aggregate([{$group:{_id:"$disease",count:{$sum:"$billAmount"}}}])
// 3. Calculate the average bill amount of all patients.
db.Patients.aggregate([{$group:{_id:null,average:{$avg:"$billAmount"}}}])
// 4. Add a admissionDate field using ISODate().
db.Patients.updateMany({},{$set: {admissionDate: ISODate("2026-12-22")}})
// 5. Find patients admitted after 20 December 2026.
db.Patients.find({admissionDate: {$gt: ISODate("2026-12-20")}})
// 6. Find patients admitted between 20 and 28 December 2026.
db.Patients.find({admissionDate: {$gte: ISODate("2026-12-20"),$lte: ISODate("2026-12-28")}})
// 7. Sort patients by bill amount in descending order.
db.Patients.find().sort({billAmount: -1})
// 8. Count the total number of patients.
db.Patients.countDocuments()