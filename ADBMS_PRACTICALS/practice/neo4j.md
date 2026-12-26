IT13 ADBMS Neo4j Practice Problems
1. POST OFFICE MANAGEMENT SYSTEM
Create a graph database for a Post Office Management System where:
1. Create three customers:
o Amit (age 30)
o Priya (age 25)
o Rahul (age 35)
2. Create three post offices:
o Pune Head Post Office
o Mumbai Post Office
o Nashik Post Office
3. Create three postal services:
o Speed Post
o Registered Post
o Parcel Service
4. Establish the following relationships:
o Amit uses Speed Post at Pune Head Post Office.
o Priya uses Registered Post at Mumbai Post Office.
o Rahul uses Parcel Service at Nashik Post Office.
o Amit also uses Parcel Service.
5. Pune Head Post Office provides Speed Post and Parcel Service.
6. Mumbai Post Office provides Registered Post.
7. Nashik Post Office provides Parcel Service.
Solution 1: Create Customer Nodes
CREATE(c1:Customer {name:'Amit', age:30}),
(c2:Customer {name:'Priya', age:25}),
(c3:Customer {name:'Rahul', age:35});
IT13 ADBMS Neo4j Practice Problems
Solution 2: Create Post Office Nodes
CREATE
(p1:PostOffice {name:'Pune Head Post Office', city:'Pune'}),
(p2:PostOffice {name:'Mumbai Post Office', city:'Mumbai'}),
(p3:PostOffice {name:'Nashik Post Office', city:'Nashik'});
Solution 3: Create Postal Service Nodes
CREATE
(s1:Service {name:'Speed Post', charge:100}),
(s2:Service {name:'Registered Post', charge:60}),
(s3:Service {name:'Parcel Service', charge:150});
Solution 4: Create Relationships
// Customer uses postal services
MATCH (c:Customer {name:'Amit'}),
 (s:Service {name:'Speed Post'})
CREATE (c)-[:USES]->(s);
MATCH (c:Customer {name:'Amit'}), (s:Service {name:'Parcel Service'})
CREATE (c)-[:USES]->(s);
MATCH (c:Customer {name:'Priya'}),
 (s:Service {name:'Registered Post'})
CREATE (c)-[:USES]->(s);
MATCH (c:Customer {name:'Rahul'}),
 (s:Service {name:'Parcel Service'})
CREATE (c)-[:USES]->(s);
Solution 5: Create Post Office and Service Relationships
MATCH (p:PostOffice {name:'Pune Head Post Office'}),
 (s:Service {name:'Speed Post'})
IT13 ADBMS Neo4j Practice Problems
CREATE (p)-[:PROVIDES]->(s);
MATCH (p:PostOffice {name:'Pune Head Post Office'}),
 (s:Service {name:'Parcel Service'})
CREATE (p)-[:PROVIDES]->(s);
MATCH (p:PostOffice {name:'Mumbai Post Office'}),
 (s:Service {name:'Registered Post'})
CREATE (p)-[:PROVIDES]->(s);
MATCH (p:PostOffice {name:'Nashik Post Office'}),
 (s:Service {name:'Parcel Service'})
CREATE (p)-[:PROVIDES]->(s);
Solution 6: Create Customer and Post Office Relationships
MATCH (c:Customer {name:'Amit'}),
 (p:PostOffice {name:'Pune Head Post Office'})
CREATE (c)-[:VISITS]->(p);
MATCH (c:Customer {name:'Priya'}),
 (p:PostOffice {name:'Mumbai Post Office'})
CREATE (c)-[:VISITS]->(p);
MATCH (c:Customer {name:'Rahul'}),
 (p:PostOffice {name:'Nashik Post Office'})
CREATE (c)-[:VISITS]->(p);
Execute the Following Queries
1. Find all customers and their postal services.
MATCH (c:Customer)-[:USES]->(s:Service)
IT13 ADBMS Neo4j Practice Problems
RETURN c.name AS Customer, s.name AS Service;
2. Find postal services used by Amit.
MATCH (c:Customer {name:'Amit'})-[:USES]->(s:Service)
RETURN s.name AS Service;
3. Find customers who use Parcel Service.
MATCH (c:Customer)-[:USES]->(s:Service {name:'Parcel Service'})
RETURN c.name AS Customer;
Expected Output: Amit, Rahul
4. Find all services provided by Pune Head Post Office.
MATCH (p:PostOffice {name:'Pune Head Post Office'}) -[:PROVIDES]->(s:Service)
RETURN s.name AS Service;
5. Find post offices providing Parcel Service.
MATCH (p:PostOffice)-[:PROVIDES]-> (s:Service {name:'Parcel Service'})
RETURN p.name AS PostOffice;
6. Find customers whose age is greater than 25.
MATCH (c:Customer)WHERE c.age > 25
RETURN c.name AS Customer, c.age AS Age;
7. Count the number of customers using each service.
MATCH (s:Service)
OPTIONAL MATCH (c:Customer)-[:USES]->(s)
RETURN s.name AS Service, COUNT(c) AS TotalCustomers;
8. Find the most expensive postal service.
MATCH (s:Service)
RETURN s.name AS Service, s.charge AS Charge
ORDER BY s.charge DESC
LIMIT 1;
9. Display complete Post Office Management System graph.
MATCH (n)
IT13 ADBMS Neo4j Practice Problems
OPTIONAL MATCH (n)-[r]->(m)
RETURN n, r, m;
10. Delete all nodes and relationships.
MATCH (n)
DETACH DELETE n;
2. CAR BOOKING MANAGEMENT SYSTEM
Create a graph database for a Car Booking Management System where:
1. Create four customers:
o Arun (age 25)
o Bala (age 28)
o Sneha (age 24)
o Riya (age 30)
2. Create three cars:
o Swift (₹2000 per day)
o Honda City (₹3500 per day)
o Hyundai Creta (₹4000 per day)
3. Create three drivers:
o Rajesh
o Suresh
o Mahesh
4. Establish the following relationships:
o Arun booked Swift.
o Bala booked Honda City.
o Sneha booked Hyundai Creta.
o Arun also booked Honda City.
o Riya has not booked any car.
5. Assign drivers:
IT13 ADBMS Neo4j Practice Problems
o Rajesh drives Swift.
o Suresh drives Honda City.
o Mahesh drives Hyundai Creta.
6. Include booking dates for all bookings.
Execute the Following Queries
1. Find all customers and the cars they booked.
2. Find cars booked by Arun.
3. Find customers who booked Honda City.
4. Find customers who have not booked any car.
5. Find cars with a rental charge greater than ₹3000.
6. Find drivers assigned to the cars booked by Arun.
7. Find cars booked by more than one customer.
8. Find the most recently booked car.
9. Display complete Car Booking System graph.
10. Delete all nodes and relationships.
3. GROCERY SHOP MANAGEMENT SYSTEM
Create a graph database for a Grocery Shop Management System where:
1. Create four customers:
o Amit (age 30)
o Priya (age 25)
o Rahul (age 35)
o Neha (age 28)
2. Create four grocery products:
o Rice (₹60)
o Sugar (₹45)
o Milk (₹30)
IT13 ADBMS Neo4j Practice Problems
o Bread (₹40)
3. Create three suppliers:
o Fresh Foods
o Daily Needs
o Quality Suppliers
4. Establish the following relationships:
o Amit purchased Rice and Milk.
o Priya purchased Sugar and Bread.
o Rahul purchased Rice and Sugar.
o Neha has not purchased any product.
5. Suppliers provide products:
o Fresh Foods supplies Rice.
o Daily Needs supplies Milk and Bread.
o Quality Suppliers supplies Sugar.
6. Include purchase dates and product prices.
Execute the Following Queries
1. Find all customers and the products they purchased.
2. Find products purchased by Amit.
3. Find customers who purchased Rice.
4. Find customers who have not purchased any product.
5. Find products costing more than ₹40.
6. Find suppliers of products purchased by Amit.
7. Find products purchased by more than one customer.
9. Display complete Grocery Shop Management System graph.
10. Delete all nodes and relationships.