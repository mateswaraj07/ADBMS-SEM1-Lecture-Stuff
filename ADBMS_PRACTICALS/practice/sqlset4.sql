-- University Management System
create database UniversityDB;
use UniversityDB;
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(30),
    Location VARCHAR(30)
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(30),
    Age INT,
    Marks INT,
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(30),
    StudentID INT,
    Fees DECIMAL(10,2),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);

INSERT INTO Departments VALUES
(1, 'Computer Science', 'Pune'),
(2, 'Management', 'Mumbai'),
(3, 'Commerce', 'Nashik'),
(4, 'Mathematics', 'Nagpur'),
(5, 'Physics', 'Satara');
INSERT INTO Students VALUES
(101, 'Rahul', 22, 85, 1),
(102, 'Priya', 21, 90, 2),
(103, 'Amit', 23, 78, 3),
(104, 'Sneha', 22, 88, 4),
(105, 'Rohit', 24, 75, 5);
INSERT INTO Courses VALUES
(201, 'Python Programming', 101, 15000),
(202, 'Business Management', 102, 18000),
(203, 'Accounting', 103, 12000),
(204, 'Statistics', 104, 14000),
(205, 'Physics Fundamentals', 105, 16000);
-- Each question carries marks as shown. Total: 10 marks.
-- 1. Display students whose marks are greater than 70
--    and age is between 20 and 25. (0.5)
select * FROM Students where Marks>70 and Age between 20 and 25; 
-- 2. Display the second-highest marks obtained by students. (0.5)
Select max(Marks) from Students where Marks<(Select Max(Marks) from Students);
-- 3. Display the department name and average marks
--    of each department. (0.5)
SELECT d.DeptName, AVG(s.Marks) AS AverageMarks
FROM Departments d
INNER JOIN Students s
ON d.DeptID = s.DeptID
GROUP BY d.DeptID, d.DeptName;
-- or
-- Select DeptName, Avg(Marks) from Departments, Students Where Students.DeptID=Departments.DeptID Group by DeptID, DeptName;
-- 4. Display departments having an average student mark
--    greater than 75 using HAVING. (0.5)
Select d.DeptName , Avg(s.Marks) from Departments d INNER JOIN Students s ON d.DeptID=s.DeptID Group By d.DeptID, d.DeptName having avg(s.Marks)>75;
-- 5. Display student names along with their department names
--    using INNER JOIN. (0.5)
select s.StudentName, d.DeptName from Students s INNER JOIN Departments d on s.DeptID=d.DeptID;
-- 6. Display all departments, including departments
--    that do not have students. (0.5)
select d.DeptName from Students s RIGHT JOIN Departments d on d.DeptID=s.DeptID;

-- 7. Display students who have not enrolled in any course
--    using a subquery. (1)
SELECT StudentID, StudentName FROM Students WHERE StudentID NOT IN (SELECT StudentID FROM Courses);
-- 8. Display students whose marks are greater than
--    the average marks of all students. (1)
SELECT StudentID, StudentName, Marks FROM Students WHERE Marks>(SELECT Avg(Marks) FROM Students);

-- 9. Find the department having the maximum number
--    of students. (1)
SELECT DeptID, COUNT(*) AS TotalStudents FROM Students GROUP BY DeptID ORDER BY TotalStudents DESC LIMIT 1;
-- 10. Display the student who has paid the highest course fees. (0.5)
SELECT StudentID, Fees
FROM Courses
WHERE Fees = (SELECT MAX(Fees) FROM Courses);
-- 11. Increase marks by 5 for students belonging
--     to the IT department. (0.5)
UPDATE Students
SET Marks = Marks + 5
WHERE DeptID = (
    SELECT DeptID
    FROM Departments
    WHERE DeptName = 'IT'
);
-- 12. Add a constraint to ensure student age is
--     greater than or equal to 18. (0.5)
alter table Students add constraint chk_age check(Age>=18);
-- 13. Display student names in descending order of marks. (0.5)
select StudentName from Students Order by Marks Desc;
-- 14. Display courses whose fees are NOT between
--     10000 and 30000. (0.5)
select CourseName, Fees from Courses where Fees not between 10000 and 30000; 
-- 15. Create a transaction that updates marks of two students.
--     Use SAVEPOINT and ROLLBACK TO SAVEPOINT. (1)
START TRANSACTION;
UPDATE Students
SET Marks = Marks + 5
WHERE StudentID = 101;
SAVEPOINT s1;
UPDATE Students
SET Marks = Marks + 5
WHERE StudentID = 102;
ROLLBACK TO SAVEPOINT s1;
COMMIT;
-- 16. Display the total fees collected by each course
--     using GROUP BY. (0.5)
SELECT CourseName, SUM(Fees) AS TotalFees
FROM Courses
GROUP BY CourseID, CourseName;