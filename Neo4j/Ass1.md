Practical Assignment 1 – Library Management
Q1. Create a graph for a library with three books and four members. Include book genres, member joining dates, and borrowing dates.
Answer:

1. Create Book Nodes
CREATE (:Book {title: 'Harry Potter', genre: 'Fantasy'});
CREATE (:Book {title: 'Lord of the Rings', genre: 'Fantasy'});
CREATE (:Book {title: 'The Hobbit', genre: 'Adventure'});


2. Create Member Nodes
CREATE (:Member {name: 'Emma', joining_date: date('2024-01-10')});
CREATE (:Member {name: 'Jack', joining_date: date('2024-02-15')});
CREATE (:Member {name: 'Sophie', joining_date: date('2024-03-20')});
CREATE (:Member {name: 'David', joining_date: date('2024-05-10')});


3. Create Borrowing Relationships
MATCH (m:Member {name: 'Emma'}),
      (b:Book {title: 'Harry Potter'})
CREATE (m)-[:BORROWED {borrow_date: date('2024-06-01')}]->(b);


MATCH (m:Member {name: 'Emma'}),
      (b:Book {title: 'The Hobbit'})
CREATE (m)-[:BORROWED {borrow_date: date('2024-06-05')}]->(b);


MATCH (m:Member {name: 'Jack'}),
      (b:Book {title: 'Lord of the Rings'})
CREATE (m)-[:BORROWED {borrow_date: date('2024-06-10')}]->(b);


MATCH (m:Member {name: 'Sophie'}),
      (b:Book {title: 'Harry Potter'})
CREATE (m)-[:BORROWED {borrow_date: date('2024-06-15')}]->(b);



Q2. Find all books borrowed by Emma.
Answer:
MATCH (m:Member {name: 'Emma'})-[:BORROWED]->(b:Book)
RETURN b.title;


Q3. Find members who haven't borrowed any books.
Answer:
MATCH (m:Member)
WHERE NOT (m)-[:BORROWED]->()
RETURN m.name;


Q4. Find books that have been borrowed more than once.
Answer:
MATCH (m:Member)-[:BORROWED]->(b:Book)
WITH b, COUNT(m) AS total
WHERE total > 1
RETURN b.title, total;


Q5. Find the most recent borrower for each book.
Answer:
MATCH (m:Member)-[r:BORROWED]->(b:Book)
WITH b, m, r
ORDER BY r.borrow_date DESC
WITH b, COLLECT({member: m.name, date: r.borrow_date})[0] AS recent
RETURN b.title, recent.member, recent.date;


Q6. Find all members who borrowed "Harry Potter".
Answer:
MATCH (m:Member)-[:BORROWED]->(b:Book {title: 'Harry Potter'})
RETURN m.name;


Q7. Find members who borrowed more than one book.
Answer:
MATCH (m:Member)-[:BORROWED]->(b:Book)
WITH m, COUNT(b) AS total
WHERE total > 1
RETURN m.name, total;


Q8. Find members who joined after a specific date.
Answer:
MATCH (m:Member)
WHERE m.joining_date > date('2024-02-01')
RETURN m.name, m.joining_date;


Q9. Drop Database.
Answer:
:drop database library;