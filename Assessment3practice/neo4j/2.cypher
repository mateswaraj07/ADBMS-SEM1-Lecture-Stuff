/*
Post Office Management System
20 Marks
Neo4j / Cypher
Case-study based
Problem Statement
Create a graph database for a Post Office Management System.
1. Create Customer Nodes
Create three customers:
- Amit (age 30)
- Priya (age 25)
- Rahul (age 35)
2. Create Post Office Nodes
Create three post offices:
- Pune Head Post Office (city: Pune)
- Mumbai Post Office (city: Mumbai)
- Nashik Post Office (city: Nashik)
3. Create Postal Service Nodes
Create three services:
- Speed Post (charge: 100)
- Registered Post (charge: 60)
- Parcel Service (charge: 150)
4. Establish Relationships
Customer uses services:
- Amit uses Speed Post.
- Amit also uses Parcel Service.
- Priya uses Registered Post.
- Rahul uses Parcel Service.
Post offices provide services:
- Pune Head Post Office provides Speed Post and Parcel Service.
- Mumbai Post Office provides Registered Post.
- Nashik Post Office provides Parcel Service.
Customers visit post offices:
- Amit visits Pune Head Post Office.
- Priya visits Mumbai Post Office.
- Rahul visits Nashik Post Office.
Execute the following queries
No.	Question	Marks
1	Find all customers and their postal services.	2
2	Find postal services used by Amit.	2
3	Find customers who use Parcel Service.	2
4	Find all services provided by Pune Head Post Office.	2
5	Find post offices providing Parcel Service.	2
6	Find customers whose age is greater than 25.	2
7	Count the number of customers using each service.	2
8	Find the most expensive postal service.	2
9	Display the complete Post Office Management System graph.	1
10	Delete all nodes and relationships.	1
	Total 20
*/

/*
Post Office Management System
20 Marks
Neo4j / Cypher
*/
// 1. CREATE CUSTOMER NODES
CREATE
(:Customer {name:'Amit', age:30}),
(:Customer {name:'Priya', age:25}),
(:Customer {name:'Rahul', age:35});
// 2. CREATE POST OFFICE NODES
CREATE
(:POSTOFFICE {name:'Pune Head Post Office', city:'Pune'}),
(:POSTOFFICE {name:'Mumbai Post Office', city:'Mumbai'}),
(:POSTOFFICE {name:'Nashik Post Office', city:'Nashik'});
// 3. CREATE POSTAL SERVICE NODES
CREATE
(:POSTALSERVICE {name:'Speed Post', charge:100}),
(:POSTALSERVICE {name:'Registered Post', charge:60}),
(:POSTALSERVICE {name:'Parcel Service', charge:150});
// 4. CREATE CUSTOMER-SERVICE RELATIONSHIPS
// Amit uses Speed Post
MATCH (c:Customer {name:'Amit'}),
      (ps:POSTALSERVICE {name:'Speed Post'})
CREATE (c)-[:USES]->(ps);
// Amit uses Parcel Service
MATCH (c:Customer {name:'Amit'}),
      (ps:POSTALSERVICE {name:'Parcel Service'})
CREATE (c)-[:USES]->(ps);
// Priya uses Registered Post
MATCH (c:Customer {name:'Priya'}),
      (ps:POSTALSERVICE {name:'Registered Post'})
CREATE (c)-[:USES]->(ps);
// Rahul uses Parcel Service
MATCH (c:Customer {name:'Rahul'}),
      (ps:POSTALSERVICE {name:'Parcel Service'})
CREATE (c)-[:USES]->(ps);
// 5. CREATE POST OFFICE-SERVICE RELATIONSHIPS
// Pune provides Speed Post and Parcel Service
MATCH (p:POSTOFFICE {name:'Pune Head Post Office'}),
      (ps:POSTALSERVICE {name:'Speed Post'})
CREATE (p)-[:PROVIDES]->(ps);
MATCH (p:POSTOFFICE {name:'Pune Head Post Office'}),
      (ps:POSTALSERVICE {name:'Parcel Service'})
CREATE (p)-[:PROVIDES]->(ps);
// Mumbai provides Registered Post
MATCH (p:POSTOFFICE {name:'Mumbai Post Office'}),
      (ps:POSTALSERVICE {name:'Registered Post'})
CREATE (p)-[:PROVIDES]->(ps);
// Nashik provides Parcel Service
MATCH (p:POSTOFFICE {name:'Nashik Post Office'}),
      (ps:POSTALSERVICE {name:'Parcel Service'})
CREATE (p)-[:PROVIDES]->(ps);
// 6. CREATE CUSTOMER-POST OFFICE RELATIONSHIPS
MATCH (c:Customer {name:'Amit'}),
      (p:POSTOFFICE {name:'Pune Head Post Office'})
CREATE (c)-[:VISITS]->(p);
MATCH (c:Customer {name:'Priya'}),
      (p:POSTOFFICE {name:'Mumbai Post Office'})
CREATE (c)-[:VISITS]->(p);
MATCH (c:Customer {name:'Rahul'}),
      (p:POSTOFFICE {name:'Nashik Post Office'})
CREATE (c)-[:VISITS]->(p);
// EXECUTE THE FOLLOWING QUERIES
// 1. Find all customers and their postal services
MATCH (c:Customer)-[:USES]->(ps:POSTALSERVICE)
RETURN c.name AS Customer, ps.name AS Service;
// 2. Find postal services used by Amit
MATCH (c:Customer {name:'Amit'})-[:USES]->(ps:POSTALSERVICE)
RETURN ps.name AS Service;
// 3. Find customers who use Parcel Service
MATCH (c:Customer)-[:USES]->(ps:POSTALSERVICE {name:'Parcel Service'})
RETURN c.name AS Customer;
// 4. Find all services provided by Pune Head Post Office
MATCH (p:POSTOFFICE {name:'Pune Head Post Office'})
      -[:PROVIDES]->(ps:POSTALSERVICE)
RETURN ps.name AS Service;
// 5. Find post offices providing Parcel Service
MATCH (p:POSTOFFICE)-[:PROVIDES]->
      (ps:POSTALSERVICE {name:'Parcel Service'})
RETURN p.name AS PostOffice;
// 6. Find customers whose age is greater than 25
MATCH (c:Customer)
WHERE c.age > 25
RETURN c.name AS Customer, c.age AS Age;
// 7. Count customers using each service
MATCH (c:Customer)-[:USES]->(ps:POSTALSERVICE)
RETURN ps.name AS Service, COUNT(DISTINCT c) AS TotalCustomers;
// 8. Find the most expensive postal service
MATCH (ps:POSTALSERVICE)
RETURN ps.name AS Service, ps.charge AS Charge
ORDER BY ps.charge DESC
LIMIT 1;
// 9. Display complete Post Office Management System graph
MATCH (n)
OPTIONAL MATCH (n)-[r]-(m)
RETURN n, r, m;
// 10. Delete all nodes and relationships
MATCH (n)
DETACH DELETE n;
// CREATE (:Customer{name:'Amit',age:30}),
// (:Customer{name:'Priya',age:25}),
// (:Customer{name:'Rahul',age:35});
// CREATE (:POSTOFFICE{name:'Pune Head Post Office',city:'Pune'}),
// (:POSTOFFICE{name:'Mumbai Post Office',city:'Mumbai'}),
// (:POSTOFFICE{name:'Nashik Post Office',city:'Nashik'});
// CREATE (:POSTALSERVICE{name:'Speed Post',charge:100}),
// (:POSTALSERVICE{name:'Registered Post',charge:60}),
// (:POSTALSERVICE{name:'Parcel Servide',charge:150});
// MATCH (c:Customer{name:'Amit'}),(ps:POSTALSERVICE{name:'Speed Post'})
// CREATE (c)-[:USES]->(ps);
// MATCH (c:Customer{name:'Amit'}),(ps:POSTALSERVICE{name:'Parcel Servide'})
// CREATE (c)-[:USES]->(ps);
// CREATE (:Customer{name:'Amit',age:30}),
// (:Customer{name:'Priya',age:25}),
// (:Customer{name:'Rahul',age:35});
// CREATE (:POSTOFFICE{name:'Pune Head Post Office',city:'Pune'}),
// (:POSTOFFICE{name:'Mumbai Post Office',city:'Mumbai'}),
// (:POSTOFFICE{name:'Nashik Post Office',city:'Nashik'});
// CREATE (:POSTALSERVICE{name:'Speed Post',charge:100}),
// (:POSTALSERVICE{name:'Registered Post',charge:60}),
// (:POSTALSERVICE{name:'Parcel Servide',charge:150});
// MATCH (c:Customer{name:'Amit'}),(ps:POSTALSERVICE{name:'Speed Post'})
// CREATE (c)-[:USES]->(ps);
// MATCH (c:Customer{name:'Priya'}),(ps:POSTALSERVICE{name:'Registered Post'})
// CREATE (c)-[:USES]->(ps);
// CREATE (:Customer{name:'Amit',age:30}),
// (:Customer{name:'Priya',age:25}),
// (:Customer{name:'Rahul',age:35});
// CREATE (:POSTOFFICE{name:'Pune Head Post Office',city:'Pune'}),
// (:POSTOFFICE{name:'Mumbai Post Office',city:'Mumbai'}),
// (:POSTOFFICE{name:'Nashik Post Office',city:'Nashik'});
// CREATE (:POSTALSERVICE{name:'Speed Post',charge:100}),
// (:POSTALSERVICE{name:'Registered Post',charge:60}),
// (:POSTALSERVICE{name:'Parcel Servide',charge:150});
// MATCH (c:Customer{name:'Amit'}),(ps:POSTALSERVICE{name:'Speed Post'})
// CREATE (c)-[:USES]->(ps);
// MATCH (c:Customer{name:'Rahul'}),(ps:POSTALSERVICE{name:'Parcel Servide'})
// CREATE (c)-[:USES]->(ps);
// CREATE (:Customer{name:'Amit',age:30}),
// (:Customer{name:'Priya',age:25}),
// (:Customer{name:'Rahul',age:35});
// CREATE (:POSTOFFICE{name:'Pune Head Post Office',city:'Pune'}),
// (:POSTOFFICE{name:'Mumbai Post Office',city:'Mumbai'}),
// (:POSTOFFICE{name:'Nashik Post Office',city:'Nashik'});
// CREATE (:POSTALSERVICE{name:'Speed Post',charge:100}),
// (:POSTALSERVICE{name:'Registered Post',charge:60}),
// (:POSTALSERVICE{name:'Parcel Servide',charge:150});
// MATCH (c:Customer{name:'Amit'}),(ps:POSTALSERVICE{name:'Speed Post'})
// CREATE (c)-[:USES]->(ps);
// MATCH (p:POSTOFFICE{name:'Pune Head Post Office'}),(ps:POSTALSERVICE{name:'Parcel Servide'})
// CREATE (p)-[:PROVIDES]->(ps);
// MATCH (p:POSTOFFICE{name:'Pune Head Post Office'}),(ps:POSTALSERVICE{name:'Speed Post'})
// CREATE (p)-[:PROVIDES]->(ps);
// MATCH (p:POSTOFFICE{name:'Mumbai Post Office'}),(ps:POSTALSERVICE{name:'Registered Post'})
// CREATE (p)-[:PROVIDES]->(ps);
// MATCH (p:POSTOFFICE{name:'Nashik Post Office'}),(ps:POSTALSERVICE{name:'Parcel Servide'})
// CREATE (p)-[:PROVIDES]->(ps);
// //1
// MATCH(n)
// OPTIONAL MATCH (n)-[r]-(m)
// RETURN n,r,m;
// //2
// MATCH (c:Customer{name:'Amit'})-[ :USES]->(ps:POSTALSERVICE)
// RETURN ps.name;
// //3
// MATCH (c:Customer)-[ :USES]->(ps:POSTALSERVICE{name:'Parcel Servide'})
// RETURN c.name;
// //4
// MATCH (p:POSTOFFICE{name:'Pune Head Post Office'})-[ :PROVIDES]->(ps:POSTALSERVICE)
// RETURN ps.name;
// //5
// MATCH (p:POSTOFFICE)-[ :PROVIDES]->(ps:POSTALSERVICE{name:'Parcel Servide'})
// RETURN p.name;
// //6
// MATCH (c:Customer)
// WHERE c.age>25
// RETURN c;
// //7
// MATCH (c:Customer)-[ :USES]->(ps:POSTALSERVICE)
// RETURN ps.name, COUNT(DISTINCT c.name);
// //8
// MATCH (ps:POSTALSERVICE)
// RETURN ps.name,ps.charge
// ORDER BY ps.charge DESC
// LIMIT 1;
// //9
// MATCH(n)
// OPTIONAL MATCH (n)-[r]-(m)
// RETURN n,r,m;
// //10
// MATCH (n)
// DETACH DELETE n;