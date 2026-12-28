// Case Study 2: Online Shopping Management System
// An online shopping company wants to maintain customer orders using MongoDB.
// Create a database named ShoppingDB and a collection named Orders.
// Each document should contain the following fields:
// {
//     orderId: 101,
//     customerName: "Rahul",
//     product: "Laptop",
//     category: "Electronics",
//     quantity: 2,
//     price: 50000,
//     status: "Delivered",
//     paymentModes: ["UPI", "Card"],
//     address: {
//         city: "Pune",
//         pincode: 411001
//     },
//     isPaid: true
// }
// Sample records
// Insert at least these five records (you can add more).
// Order ID	Customer	Product	Category	Quantity	Price	Status
// 101	Rahul	Laptop	Electronics	2	50000	Delivered
// 102	Priya	Mobile	Electronics	1	20000	Pending
// 103	Amit	Chair	Furniture	4	3000	Delivered
// 104	Sneha	Table	Furniture	2	7000	Cancelled
// 105	Karan	Headphones	Electronics	3	2000	Pending
// Each record must also have:
// - paymentModes – an array containing payment methods.
// - address – an embedded document with city and pincode.
// - isPaid – Boolean value.
// Questions
// Q1. Database and Collection (2 Marks)
// 1. Switch to ShoppingDB.
// use ShoppingDB
// 2. Create collection Orders.
db.createCollection("Orders")
// Q2. Insert Operations (4 Marks)
// 1. Insert all five documents using a single command.
db.Orders.insertOne({orderId:101,customerName:"Rahul",product:"Laptop",category:"Electronics",quantity:2,price:50000,status:"Delivered",payementModes:["UPI","Card"],address:{city:"Pune",pincode:411001},isPaid:true})
db.Orders.insertOne({orderId:102,customerName:"Priya",product:"Mobile",category:"Electronics",quantity:1,price:20000,status:"Pending",payementModes:["UPI","Card"],address:{city:"Pune",pincode:411002},isPaid:false})
db.Orders.insertOne({orderId:103,customerName:"Amit",product:"Chair",category:"Furniture",quantity:4,price:3000,status:"Delivered",payementModes:["UPI","Card"],address:{city:"Pune",pincode:411003},isPaid:true})
db.Orders.insertOne({orderId:104,customerName:"Sneha",product:"Table",category:"Furniture",quantity:2,price:7000,status:"Cancelled",payementModes:["UPI","Card"],address:{city:"Pune",pincode:411004},isPaid:false})
db.Orders.insertOne({orderId:105,customerName:"Karan",product:"Headphones",category:"Electronics",quantity:3,price:7000,status:"Pending",payementModes:["UPI","Card"],address:{city:"Pune",pincode:411005},isPaid:false})
//I've not read the question so used insertOne() but i know that i need to use insertMany()
// Q3. Read Operations (6 Marks)
// 1. Display all orders.
db.Orders.find()
// 2. Find orders belonging to Electronics category.
db.Orders.find({category:"Electronics"})
// 3. Find the order with orderId 103.
db.Orders.find({orderId:103})
// 4. Find orders whose price is greater than 5000.
db.Orders.find({price:{$gt:5000}})
// 5. Display only customerName and product, excluding _id.
db.Orders.find({},{customerName:1,product:1,_id:0})
// 6. Find orders whose quantity is less than or equal to 2.
db.Orders.find({quantity:{$lte:2}})
// Q4. Update Operations (5 Marks)
// 1. Change Rahul's order status to Shipped.
db.Orders.updateOne({customerName:"Rahul"},{$set:{status:"Shipped"}})
// 2. Increase Priya's price by 2000.
db.Orders.updateOne({customerName:"Priya"},{$inc:{price:2000}})
// 3. Add a new field discount: 10 to Amit's order.
db.Orders.updateOne({customerName:"Amit"},{$set:{discount:10}})
// 4. Change all Pending orders to Processing.
db.Orders.updateMany({status:"Pending"},{$set:{status:"Processing"}})
// 5. Change Sneha's isPaid status to false.
db.Orders.updateOne({customerName:"Sneha"},{$set:{isPaid:false}})
// Q5. Delete Operations (3 Marks)
// 1. Delete Karan's order.
db.Orders.deleteOne({customerName:"Karan"})
// 2. Delete all Cancelled orders.
db.Orders.deleteMany({status:"Cancelled"})
// 3. Display remaining orders.
db.Orders.find()
// Q6. Advanced Queries (10 Marks)
// 1. Find orders having UPI in paymentModes.
db.Orders.find({payementModes:{$in:["UPI"]}})
// 2. Add Cash to Rahul's payment modes.
db.Orders.updateOne({customerName:"Rahul"},{$push:{payementModes:"Cash"}})
// 3. Remove Card from Rahul's payment modes.
db.Orders.updateOne({customerName:"Rahul"},{$pull:{payementModes:"Card"}})
// 4. Find orders placed in Pune.
db.Orders.find({"address.city":"Pune"})
// 5. Change Amit's city to Mumbai.
db.Orders.updateOne({customerName:"Amit"},{$set:{"address.city":"Mumbai"}})
// 6. Find orders whose pincode is 411001.
db.Orders.find({"address.pincode":411001})
// 7. Find orders having both UPI and Card in payment modes.
db.Orders.find({$and:[{payementModes:"UPI"},{payementModes:"Card"}]})
// 8. Find orders with status Delivered or Processing.
db.Orders.find({$or:[{status:"Delivered"},{status:"Processing"}]})
// 9. Sort orders by price in descending order.
db.Orders.find().sort({price:-1})
// 10. Count total orders.
db.Orders.find().count()