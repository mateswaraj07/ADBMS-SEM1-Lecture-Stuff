Practical Assignment 2 – University Course Management System
Q1. Create a University Course Management System with two students, two courses and one professor. Establish the given relationships.
Answer:

1. Create Student Nodes
CREATE (:Student {name: 'Arun', age: 20});
CREATE (:Student {name: 'Bala', age: 21});


2. Create Course Nodes
CREATE (:Course {name: 'CSE'});
CREATE (:Course {name: 'IT'});


3. Create Professor Node
CREATE (:Professor {name: 'Dr. Smith'});


4. Create Relationships

Arun enrolled in CSE.
MATCH (s:Student {name: 'Arun'}),
      (c:Course {name: 'CSE'})
CREATE (s)-[:ENROLLED_IN]->(c);


Bala enrolled in IT.
MATCH (s:Student {name: 'Bala'}),
      (c:Course {name: 'IT'})
CREATE (s)-[:ENROLLED_IN]->(c);


Dr. Smith teaches CSE and IT.
MATCH (p:Professor {name: 'Dr. Smith'}),
      (c:Course)
WHERE c.name IN ['CSE', 'IT']
CREATE (p)-[:TEACHES]->(c);



Q2. Find all students and the courses they are enrolled in.
Answer:
MATCH (s:Student)-[:ENROLLED_IN]->(c:Course)
RETURN s.name, c.name;


Q3. Find which courses are taught by "Dr. Smith".
Answer:
MATCH (p:Professor {name: 'Dr. Smith'})-[:TEACHES]->(c:Course)
RETURN c.name;


Q4. Find all students who are enrolled in a course taught by "Dr. Smith".
Answer:
MATCH (s:Student)-[:ENROLLED_IN]->(c:Course)<-[:TEACHES]-(p:Professor {name: 'Dr. Smith'})
RETURN s.name;


Q5. Find which course Bala enrolled in.
Answer:
MATCH (s:Student {name: 'Bala'})-[:ENROLLED_IN]->(c:Course)
RETURN c.name;


Q6. Find all students enrolled in CSE.
Answer:
MATCH (s:Student)-[:ENROLLED_IN]->(c:Course {name: 'CSE'})
RETURN s.name;


Q7. Find all students enrolled in IT.
Answer:
MATCH (s:Student)-[:ENROLLED_IN]->(c:Course {name: 'IT'})
RETURN s.name;


Q8. Find professor teaching Arun's course.
Answer:
MATCH (s:Student {name: 'Arun'})-[:ENROLLED_IN]->(c:Course)<-[:TEACHES]-(p:Professor)
RETURN p.name, c.name;


Q9. Show complete system details.
Answer:
MATCH (s:Student)-[:ENROLLED_IN]->(c:Course)<-[:TEACHES]-(p:Professor)
RETURN s, c, p;


Q10. List all students.
Answer:
MATCH (s:Student)
RETURN s;


Q11. Drop Database.
Answer:
:DROP DATABASE neo4j;