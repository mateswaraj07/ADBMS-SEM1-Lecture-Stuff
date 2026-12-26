-- Create a database called LibraryDB.
create database LibraryDB;
use LibraryDB;
-- Create the following three tables:
-- - Members
-- - Books
-- - IssuedBooks
/*Table structures
1. Members 
Column	Data type
MemberID	INT PRIMARY KEY
MemberName	VARCHAR(50)
Age	INT
City	VARCHAR(50)*/
Create table Member(MemberID INT PRIMARY KEY,
MemberName	VARCHAR(50),
Age	INT,
City	VARCHAR(50));
/*2. Books
Column	Data type
BookID	INT PRIMARY KEY
BookName	VARCHAR(100)
Author	VARCHAR(50)
Price	DECIMAL(10,2)*/
Create table Books(BookID INT PRIMARY KEY,
BookName	VARCHAR(100),
Author	VARCHAR(50),
Price	DECIMAL(10,2)
);
/*3. IssuedBooks
Column	Data type
IssueID	INT PRIMARY KEY
MemberID	INT (Foreign Key)
BookID	INT (Foreign Key)
IssueDate	DATE
ReturnDate	DATE*/
Create table IssuedBooks(IssueID INT PRIMARY KEY,
MemberID INT,
BookID INT,
Foreign Key(MemberID) references Member(MemberID),
Foreign Key(BookID) references Books(BookID),
IssueDate	DATE,
ReturnDate	DATE);
/*Questions
Write SQL queries for the following:*/

-- 1. Create the LibraryDB database and use it.

-- 2. Create all three tables with appropriate primary and foreign keys.

-- 3. Insert at least 5 records into each table.
INSERT INTO Member (MemberID, MemberName, Age, City)
VALUES
(1, 'Swaraj', 21, 'Pune'),
(2, 'Rahul', 22, 'Mumbai'),
(3, 'Priya', 20, 'Nashik'),
(4, 'Amit', 23, 'Nagpur'),
(5, 'Sneha', 21, 'Satara');
INSERT INTO Books (BookID, BookName, Author, Price)
VALUES
(101, 'Python Programming', 'Guido Rossum', 550.00),
(102, 'Java Programming', 'James Gosling', 650.00),
(103, 'Database Management', 'Raghu Ramakrishnan', 700.00),
(104, 'Data Structures', 'Mark Allen Weiss', 600.00),
(105, 'Computer Networks', 'Andrew Tanenbaum', 750.00);
INSERT INTO IssuedBooks (IssueID, MemberID, BookID, IssueDate, ReturnDate)
VALUES
(1, 1, 101, '2026-12-01', '2026-12-10'),
(2, 2, 102, '2026-12-02', '2026-12-12'),
(3, 3, 103, '2026-12-03', '2026-12-13'),
(4, 4, 104, '2026-12-04', '2026-12-14'),
(5, 5, 105, '2026-12-05', '2026-12-15');
-- 4. Display all members whose age is greater than 20.
Select * from Member where age>20;
-- 5. Display books whose price is between 300 and 800.
select * from Books where Price between 300 and 800;
-- 6. Display members whose names start with the letter 'A'.
Select * from Member where MemberName like 'A%';
-- 7. Display the total number of books using COUNT().
Select count(*) from Books;
-- 8. Find the maximum and minimum book price using aggregate functions.
Select max(Price) as MAX_PRICE, min(Price) as MIN_PRICE from Books;
-- 9. Calculate the average book price.
select avg(Price) from Books;
-- 10. Display the number of books issued by each member using GROUP BY.
select MemberID, Count(BookID) From IssuedBooks Group By MemberID;
-- 11. Display members who have issued at least 2 books using HAVING.
select MemberID, Count(BookID) From IssuedBooks group by MemberID having Count(BookID)>=2;
-- 12. Display member names along with their issued book names using INNER JOIN.
select m.MemberName, b.BookName from Member m INNER JOIN IssuedBooks i ON m.MemberID=i.MemberID INNER JOIN Books b ON i.BookID=b.BookID;
-- 13. Display all members, including members who have not issued any books, using LEFT JOIN.
select m.*, b.* from Member m LEFT JOIN IssuedBooks i ON m.MemberID=i.MemberID LEFT JOIN Books b ON b.BookID=i.BookID;
-- 14. Find members who have not issued any books using LEFT JOIN and IS NULL.
select m.MemberName from Member m LEFT JOIN IssuedBooks i On m.MemberID=i.MemberID LEFT JOIN Books b ON i.BookID=b.BookID where i.MemberID is null;
-- 15. Display members who issued books after 2025-01-01.
select * from Member, IssuedBooks, Books where  IssueDate > "2025-01-01" and Member.MemberID=IssuedBooks.MemberID and IssuedBooks.BookID=Books.BookID;
/*
SELECT * FROM Member m INNER JOIN IssuedBooks i ON m.MemberID = i.MemberID INNER JOIN Books b ON i.BookID = b.BookID WHERE i.IssueDate > '2025-01-01';
*/
-- 16. Find the second-highest book price using a subquery.
select max(Price) as SECOND_HIGHEST_PRICE from Books Where Price<(Select max(Price) from Books);
-- 17. Increase the price of all books by 10%.
update Books set Price=Price*1.10;
-- 18. Add a new column called Email to the Members table using ALTER TABLE.
Alter table Member add column Email Varchar(20); 
-- 19. Update the city of a particular member using UPDATE.
update Member set City="Pune" Where MemberID=2;
-- 20. Delete a particular book using DELETE and WHERE.
DELETE FROM IssuedBooks WHERE BookID = 101;
delete from Books Where BookID=101;
-- 21. Start a transaction, update a book price, and use ROLLBACK to cancel the change.
set autocommit=0;
begin;
update Books set Price =1000;
savepoint sp1;
rollback to sp1;
commit;
-- 22. Drop all three tables and the database.
Drop Table IssuedBooks;
Drop table Member, Books;
Drop database LibraryDB;