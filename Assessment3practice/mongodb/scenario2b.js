//Continued from Scenario 2:
// Practice Set 2B - Advanced practice
// We'll use the same ShoppingDB database and Orders collection.
// New questions – 20 Marks
// Q1. Starts With and Ends With (4 Marks)
// 1. Find customers whose names start with "R".
db.Orders.find({customerName:{$regex:"^R"}})
// 2. Find customers whose names end with "a".
db.Orders.find({customerName:{$regex:"a$"}})
// 3. Find products whose names start with "L".
db.Orders.find({customerName:{$regex:"^L",$options:"i"}})
// 4. Find customers whose names contain "an".
db.Orders.find({customerName:{$regex:"an",$options:"i"}})
// Hint: $regex
// Example syntax:
// db.Orders.find({
//     customerName:{$regex:"^R"}
// })
// Remember:
// - ^R → Starts with R.
// - a$ → Ends with a.
// - an → Contains an.
// Q2. Increment and Decrement (4 Marks)
// 1. Increase Rahul's quantity by 2.
db.Orders.updateOne({customerName:"Rahul"},{$inc:{quanity:2}})
// 2. Decrease Priya's quantity by 1.
db.Orders.updateOne({customerName:"Priya"},{$inc:{quanity:-1}})
// 3. Increase Amit's price by 500.
db.Orders.updateOne({customerName:"Amit"},{$inc:{price:500}})
// 4. Decrease Sneha's price by 1000.
db.Orders.updateOne({customerName:"Sneha"},{$inc:{price:-1000}})
// Hint: $inc
// Remember:
// // Increment
// {$inc:{quantity:2}}
// // Decrement
// {$inc:{quantity:-1}}
// Q3. Remove Fields (2 Marks)
// 1. Remove the discount field from Amit's order.
db.Orders.updateOne({customerName:"Amit"},{$unset:{discount:""}})
// 2. Remove the isPaid field from all orders.
db.Orders.updateMany({},{$unset:{isPaid:""}})
// Hint: $unset
// {$unset:{discount:""}}
// Q4. Aggregation and Grouping (5 Marks)
// 1. Group orders based on their category.
db.Orders.aggregate([{$group:{_id:"$category"}}])
// 2. Count the number of orders in each category.
db.Orders.aggregate([{$group:{_id:"$category",count:{$sum:1}}}])
// 3. Calculate the total price of orders in each category.
db.Orders.aggregate([{$group:{_id:"$category",count:{$sum:1}}}])
// 4. Find the average price of orders.
db.Orders.aggregate([{$group:{_id:null,avg:{$avg:"$price"}}}])
// 5. Group orders based on their status and count each status.
db.Orders.aggregate([{$group:{_id:"$status",total:{$sum:1}}}])
// Hint: $group, $sum, $avg
// Example:
// db.Orders.aggregate([
//     {
//         $group:{
//             _id:"$category",
//             totalOrders:{$sum:1}
//         }
//     }
// ])
// Q5. Date Operations (5 Marks)
// First, add an orderDate field to your documents using MongoDB Date values.
// Example:
// orderDate: ISODate("2026-12-20")
db.Orders.updateMany({},{$set:{orderDate:ISODate()}}) //new Date()
// Now solve:
// 1. Find orders placed after 20 December 2026.
db.Orders.find({orderDate:{$gt:"2026-12-20"}})
// 2. Find orders placed before 25 December 2026.
db.Orders.find({orderDate:{$lt:"2026-12-25"}})
// 3. Find orders placed between 20 and 28 December 2026 (inclusive).
db.Orders.find({$and: [{orderDate: {$gte: ISODate("2026-12-20")}},{orderDate: {$lte: ISODate("2026-12-28")}}]})
// 4. Sort orders by orderDate in descending order.
db.Orders.find().sort({orderDate:-1})
// 5. Group orders by their orderDate and count the orders for each date.
db.Orders.aggregate([{$group:{_id:"$orderDate",count:{$sum:1}}}])
// Hint: $gt, $lt, $gte, $lte, $group

// Remember this one pattern. It will solve many case-study questions.
// db.collection.aggregate([
//     {
//         $group:{
//             _id:"$FIELD",
//             total:{$sum:1},
//             sum:{$sum:"$PRICE"},
//             average:{$avg:"$PRICE"}
//         }
//     }
// ])


// Change FIELD and PRICE according to the question.