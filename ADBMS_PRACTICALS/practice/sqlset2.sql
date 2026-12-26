-- Create a database called CompanyDB.
-- Use the CompanyDB database.

-- Create the following three tables:

-- 1. Departments
-- DeptID INT PRIMARY KEY
-- DeptName VARCHAR(50)
-- Location VARCHAR(50)

-- 2. Employees
-- EmpID INT PRIMARY KEY
-- EmpName VARCHAR(50)
-- Salary DECIMAL(10,2)
-- Age INT
-- DeptID INT FOREIGN KEY

-- 3. Projects
-- ProjectID INT PRIMARY KEY
-- ProjectName VARCHAR(100)
-- EmpID INT FOREIGN KEY
-- Budget DECIMAL(10,2)

-- 1. Create the CompanyDB database and use it.
CREATE DATABASE CompanyDB1;
use CompanyDB1;
-- 2. Create all three tables with appropriate primary and foreign keys.
create table Departments(DeptID INT PRIMARY KEY, DeptName Varchar(20),Location Varchar(20));
create table Employees(EmpID INT PRIMARY KEY, EmpName VArCHAR(20), Salary DECIMAL(10,2), AGE INT, DeptID INT, FOREIGN KEY(DeptID) references Departments(DeptID));
create table Projects(ProjectID INT PRIMARY KEY, ProjectName Varchar(20),EmpID INt, Budget DECIMAL(10,2), foreign key(EmpID) references Employees(EmpID));

-- 3. Insert at least 5 records into each table.
INSERT INTO Departments (DeptID, DeptName, Location)
VALUES
(1, 'IT', 'Pune'),
(2, 'HR', 'Mumbai'),
(3, 'Finance', 'Nashik'),
(4, 'Marketing', 'Nagpur'),
(5, 'Sales', 'Satara');
INSERT INTO Employees (EmpID, EmpName, Salary, AGE, DeptID)
VALUES
(101, 'Rahul', 45000, 25, 1),
(102, 'Priya', 55000, 28, 2),
(103, 'Amit', 60000, 30, 3),
(104, 'Sneha', 40000, 24, 4),
(105, 'Rohit', 50000, 27, 5);
INSERT INTO Projects (ProjectID, ProjectName, EmpID, Budget)
VALUES
(201, 'SmartStock', 101, 150000),
(202, 'Payroll', 102, 100000),
(203, 'Banking', 103, 200000),
(204, 'MarketingApp', 104, 120000),
(205, 'SalesPortal', 105, 180000);
-- 4. Display employees whose salary is greater than 40000.
select * from Employees where Salary>40000;
-- 5. Display employees whose age is between 20 and 30.
Select * from Employees where Age between 20 and 30;
-- 6. Display employees whose names start with the letter 'S'.
select * from Employees where EmpName like 'S%';
-- 7. Display the total number of employees using COUNT().
select count(*) as Total from Employees;
-- 8. Find the maximum and minimum salary of employees.
select max(Salary), min(Salary) from Employees;
-- 9. Calculate the average salary of all employees.
select avg(Salary) from Employees;
-- 10. Display the number of employees in each department using GROUP BY.
select DeptID, Count(EmpID) From Employees group by DeptID;
-- 11. Display departments having more than 2 employees using HAVING.
Select DeptID, Count(EmpID) From Employees group by DeptID having count(EmpID)>2;
-- 12. Display employee names along with their department names using INNER JOIN.
Select e.EmpName, d.DeptName from Employees e INNER JOIN Departments d ON e.DeptID=d.DeptID;
-- 13. Display all employees, including employees who are not assigned to any project, using LEFT JOIN.
select e.EmpName, p.ProjectName from Employees e LEFT JOIN Projects p on e.EmpID=p.EmpID;
-- 14. Find employees who are not assigned to any project using LEFT JOIN and IS NULL.
select e.EmpName, p.ProjectName from Employees e LEFT JOIN Projects p on e.EmpID=p.EmpID where p.EmpID is null;
-- 15. Display employees whose salary is greater than the average salary using a subquery.
select * from Employees where Salary>(select avg(Salary) from Employees);
-- 16. Find the second-highest salary using a subquery.
select max(Salary) from Employees where Salary>(select max(Salary) from Employees);
-- 17. Increase the salary of all employees by 5%.
update Employees Set Salary=Salary*0.05;
-- 18. Add a new column called Email to the Employees table using ALTER TABLE.
alter table Employees Add Column Email varchar(20);
-- 19. Update the salary of a particular employee using UPDATE.
update Employees set Salary=90000 where EmpID=101;
-- 20. Delete a particular project using DELETE and WHERE.
Delete from Projects where ProjectID=202;
-- 21. Start a transaction, update an employee's salary, and use ROLLBACK to cancel the change.
set AUTOCOMMIT=0;
start transaction;
savepoint s1;
update Employees set Salary=90 where EmpID=101;
rollback to s1;
-- 22. Drop all three tables and the database.
drop tables Projects, Employees, Departments;
drop database CompanyDB1;