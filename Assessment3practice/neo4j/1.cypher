/*
University Course Management System
Practice 1 · 20 Marks
This is a good starting case because it covers node creation, relationships, filtering, and retrieving connected nodes.
Given data
Students
- Arun, age 20
- Bala, age 21
Courses
- CSE
- IT
Professor
- Dr. Smith
Relationships
- Arun → enrolled in CSE
- Bala → enrolled in IT
- Dr. Smith → teaches CSE
- Dr. Smith → teaches IT
Your task
Write Cypher queries for these:
No.	Task	Marks
1	Create all student nodes	2
2	Create all course nodes	2
3	Create professor node	1
4	Create all relationships	3
5	Find students and their enrolled courses	2
6	Find courses taught by Dr. Smith	2
7	Find students enrolled in a course taught by Dr. Smith	2
8	Find which course Bala enrolled in	1
9	Find all students enrolled in CSE	1
10	Find the professor teaching Arun's course	2
11	Display complete graph	1
12	Delete all nodes and relationships	1
Total		20
*/
CREATE (:Student{name:'Arun',age:20}),
(:Student{name:'Bala',age:21});
CREATE(:Course{name:'CSE'}),
(:Course{name:'IT'});
CREATE(:Professor{name:'Dr.Smith'});
// Find a particular Node
MATCH(s:Student{name:'Arun'})
RETURN s;
MATCH (s:Student{name:'Arun'}),(c:Course{name:'CSE'})
Create (s)-[:ENROLLED_IN]->(c);
MATCH (s:Student{name:'Bala'}),(c:Course{name:'IT'})
CREATE (s)-[:ENROLLED_IN]->(c);
MATCH (p:Professor{name:'Dr.Smith'}),(c:Course{name:'CSE'})
CREATE (p)-[:TEACHES]->(c);
MATCH (p:Professor{name:'Dr.Smith'}),(c:Course{name:'IT'})
CREATE (p)-[:TEACHES]->(c);
MATCH (s:Student)-[ :ENROLLED_IN]->(c:Course)
RETURN s.name, c.name;
MATCH (p:Professor)-[ :TEACHES]->(c:Course)
RETURN c.name;
MATCH (s:Student{name:'Bala'})-[ :ENROLLED_IN]->( c:Course)
RETURN c.name;
MATCH(s:Student)-[ :ENROLLED_IN]->(c:Course{name:'CSE'})
RETURN s.name;
MATCH (s:Student{name:'Arun'})-[ :ENROLLED_IN]->(c:Course)<-[ :TEACHES]-(p:Professor)
RETURN p.name;
MATCH (n)
OPTIONAL MATCH (n)-[r]-(m)
RETURN n,r,m;
MATCH(n)
DETACH DELETE n;