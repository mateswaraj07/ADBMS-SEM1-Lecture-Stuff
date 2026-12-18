
test> use College
switched to db College
College> db.createCollection("Staff")
{ ok: 1 }
College> db.createCollection("Department")
{ ok: 1 }
College> db.Staff.insertMany({StaffID:101,Name:"Swaraj",DepartmentID:1,Skills:"Java",DOJ: new Date()},{StaffID:101,Name:"Swaraj",DepaCollege> db.Staff.insertMany({StaffID:101,Name:"Swaraj",DepartmentID:1,Skills:"Java",DOJ: new Date()},{StaffID:101,Name:"Swaraj",DepartmentID:1,Skills:"Java",DOJ: new Date()})
College> db.Staff.insertMany({StaffID:101,Name:"Swaraj",DepartmentID:1,Skills:"Java",DOJ: new Date()},{StaffID:101,Name:"Swaraj",DepaCollege> db.Staff.insertMany({StaffID:101,Name:"Swaraj",DepartmentID:1,Skills:"Java",DOJ: new Date()},{StaffID:102,Name:"Swaraj",DepartmentID:1,Skills:"Java",DOJ: new Date()})
College> db.Staff.insertOne({StaffID:101,Name:"Swaraj",DepartmentID:1,Skills:"Java",DOJ: new Date()})
{
  acknowledged: true,
  insertedId: ObjectId('6b24c5ea7ede97877db02d42')
}
College> db.Staff.insertOne({StaffID:102,Name:"Pravin",DepartmentID:1,Skills:"Python",DOJ: new Date()})
{
  acknowledged: true,
  insertedId: ObjectId('6b24c5fe7ede97877db02d43')
}
College> db.Staff.insertOne({StaffID:103,Name:"Harsh",DepartmentID:1,Skills:"PowerBi",DOJ: new Date()})
{
  acknowledged: true,
  insertedId: ObjectId('6b24c6137ede97877db02d44')
}
College> db.Staff.insertOne({StaffID:104,Name:"Shreepad",DepartmentID:2,Skills:"CICD",DOJ: new Date()})
{
  acknowledged: true,
  insertedId: ObjectId('6b24c6267ede97877db02d45')
}
College> db.Staff.insertOne({StaffID:105,Name:"Om",DepartmentID:2,Skills:"Management",DOJ: new Date()})
{
  acknowledged: true,
  insertedId: ObjectId('6b24c6397ede97877db02d46')
}
College> db.Department.insertOne({DeptId:1,DeptName:"MCA",Manager:"RSZ"})
{
  acknowledged: true,
  insertedId: ObjectId('6b24c6717ede97877db02d47')
}
College> db.Department.insertOne({DeptId:2,DeptName:"MBA",Manager:"JSP"})
{
  acknowledged: true,
  insertedId: ObjectId('6b24c6817ede97877db02d48')
}
College>