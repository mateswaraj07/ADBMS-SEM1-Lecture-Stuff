CREATE DATABASE CompanyDB1;
use CompanyDB1;
create table Departments(DeptID INT PRIMARY KEY, DeptName Varchar(20),Location Varchar(20));
create table Employees(EmpID INT PRIMARY KEY, EmpName VArCHAR(20), Salary DECIMAL(10,2), AGE INT, DeptID INT, FOREIGN KEY(DeptID) references Departments(DeptID));
create table Projects(ProjectID INT PRIMARY KEY, ProjectName Varchar(20),EmpID INt, Budget DECIMAL(10,2), foreign key(EmpID) references Employees(EmpID));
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
-- 1. Display employee names in alphabetical order.
select EmpName from Employees Order by EmpName asc;
-- 2. Display unique department IDs from Employees using DISTINCT.
select distinct DeptID From Employees;
-- 3. Display employees whose DeptID is either 1 or 3 using IN.
select EmpID, EmplName from Employees where DeptID in (1,3);
-- 4. Display employees who do not have an Email using IS NULL.
alter table Employees Add column Email Varchar(20);
select EmpID, EmpName from Employees Where Email is null;
-- 5. Display employees who joined after 1 January 2022.
alter table Employees Add column DOJ date;
select * from Employees where DOJ > "2022-01-01";
-- 6. Display employees whose salary is outside the range of 30000 to 50000.
select * from Employees where Salary not between 30000 and 50000;
-- 7. Display all departments, including departments that have no employees, using RIGHT JOIN.
select e.EmpID, e.EmpName, d.DeptID from Employees e RIGHT JOIN Departments d ON d.DeptID=e.DeptID;
-- 8. Display all employees and all projects, including unmatched records,
-- using LEFT JOIN, UNION, and RIGHT JOIN.
select e.*, p.* from Employees e LEFT JOIN Projects p ON e.EmpID=p.EmpID
UNION
select e.*, p.* from Employees e RIGHT JOIN Projects p ON e.EmpID=p.EmpID;

-- 9. Find employees whose salary is greater than the average salary
-- of their own department using a correlated subquery.
select e.EmpID, e.EmpName, e.Salary From Employees e where Salary>(select avg(Salary) from Employees WHERE DeptID = e.DeptID);
-- 10. Find the department with the highest total salary using
-- GROUP BY, SUM(), ORDER BY, and LIMIT.
select DeptID, SUM(Salary) from Employees GROUP BY DeptID order by SUM(Salary) desc limit 1;
-- 11. Add a CHECK constraint to ensure that Salary is greater than 0.
Alter table Employees Add constraint chk_sal check(Salary>0);
INSERT INTO Employees (EmpID, EmpName, Salary, AGE, DeptID)
VALUES
(106, 'Rohit',0, 25, 1); -- gives error
INSERT INTO Employees (EmpID, EmpName, Salary, AGE, DeptID)
VALUES(107, 'Priyanka', 55000, 28, 2);
-- 12. Add a Bonus column to Employees.
alter table Employees add column Bonus Decimal(10,2);
-- 13. Give a bonus of 5000 to employees whose salary is greater than 50000.
update Employees set bonus=5000 where Salary>50000;
select * from Employees;
-- 14. Rename the column EmpName to EmployeeName using ALTER TABLE.
Alter table Employees Rename column EmpName to EmployeeName;
-- 15. Remove the Bonus column using ALTER TABLE.
alter table Employees Drop column Bonus;
-- 16. Create a transaction that updates two account balances.
-- Use COMMIT to save the changes.
START TRANSACTION;
UPDATE Employees
SET Salary = Salary + 1000
WHERE EmpID = 101;
UPDATE Employees
SET Salary = Salary + 2000
WHERE EmpID = 102;
COMMIT;
-- 17. Perform another account balance update and use ROLLBACK
-- to cancel the changes.
START TRANSACTION;
UPDATE Employees
SET Salary = Salary + 5000
WHERE EmpID = 101;
ROLLBACK;
-- 18. Explain the difference between DELETE, TRUNCATE, and DROP.
-- Delete: Removes all rows or specifies rows but keeps the structure
-- Truncate: Removes all rows but keeps the structure
-- Drop: Removes the table structure