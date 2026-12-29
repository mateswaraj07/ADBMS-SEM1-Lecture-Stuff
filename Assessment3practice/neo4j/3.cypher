/*
Car Booking Management System
20 Marks
Neo4j / Cypher
Case-study based
Problem Statement
Create a graph database for a Car Booking Management System.
1. Create Customer Nodes
Create four customers:
- Arun (age 25)
- Bala (age 28)
- Sneha (age 24)
- Riya (age 30)
2. Create Car Nodes
Create three cars:
- Swift (rental charge: ₹2000 per day)
- Honda City (rental charge: ₹3500 per day)
- Hyundai Creta (rental charge: ₹4000 per day)
3. Create Driver Nodes
Create three drivers:
- Rajesh
- Suresh
- Mahesh
4. Establish Relationships
Customer bookings:
- Arun booked Swift.
- Bala booked Honda City.
- Sneha booked Hyundai Creta.
- Arun also booked Honda City.
- Riya has not booked any car.
Driver assignments:
- Rajesh drives Swift.
- Suresh drives Honda City.
- Mahesh drives Hyundai Creta.
Additional requirement:
Include booking dates for all bookings as relationship properties.
Use these dates:
- Arun → Swift: 2026-12-20
- Bala → Honda City: 2026-12-22
- Sneha → Hyundai Creta: 2026-12-23
- Arun → Honda City: 2026-12-25
Execute the following queries
No.	Question	Marks
1	Find all customers and the cars they booked.	2
2	Find cars booked by Arun.	2
3	Find customers who booked Honda City.	2
4	Find customers who have not booked any car.	2
5	Find cars with rental charge greater than ₹3000.	2
6	Find drivers assigned to cars booked by Arun.	2
7	Find cars booked by more than one customer.	2
8	Find the most recently booked car.	2
9	Display the complete Car Booking System graph.	1
10	Delete all nodes and relationships.	1
	Total	20
*/
CREATE (:Customer{name:'Arun',age:25}),
       (:Customer{name:'Bala',age:28}),
       (:Customer{name:'Sneha',age:24}),
       (:Customer{name:'Riya',age:30});
CREATE (:Car{name:'Swift',charge:2000}),
       (:Car{name:'Honda City',charge:3500}),
       (:Car{name:'Hyundai Creta',charge:4000});
CREATE (:Driver{name:'Rajesh'}),
       (:Driver{name:'Suresh'}),
       (:Driver{name:'Mahesh'});
MATCH (c:Customer{name:'Arun'}),(car:Car{name:'Swift'})
CREATE (c)-[:BOOKED{bookingDate:date('2026-12-20')}]->(car);
MATCH (c:Customer{name:'Bala'}),(car:Car{name:'Honda City'})
CREATE (c)-[:BOOKED{bookingDate:date('2026-12-22')}]->(car);
MATCH (c:Customer{name:'Sneha'}),(car:Car{name:'Hyundai Creta'})
CREATE (c)-[:BOOKED{bookingDate:date('2026-12-23')}]->(car);
MATCH (c:Customer{name:'Arun'}),(car:Car{name:'Honda City'})
CREATE (c)-[:BOOKED{bookingDate:date('2026-12-25')}]->(car);
MATCH (d:Driver{name:'Rajesh'}),(car:Car{name:'Swift'})
CREATE (d)-[:DRIVES]->(car);
MATCH (d:Driver{name:'Suresh'}),(car:Car{name:'Honda City'})
CREATE (d)-[:DRIVES]->(car);
MATCH (d:Driver{name:'Mahesh'}),(car:Car{name:'Hyundai Creta'})
CREATE (d)-[:DRIVES]->(car);
// Q1. Find all customers and the cars they booked. (2 Marks)
MATCH (c:Customer)-[r:BOOKED]->(car:Car)
RETURN c.name, car.name, r.bookingDate;
//Q2. Find cars booked by Arun. (2 Marks)
MATCH (c:Customer{name:'Arun'})-[:BOOKED]->(car:Car)
Return car.name;
//Q3. Find customers who booked Honda City. (2 Marks)
MATCH (c:Customer)-[:BOOKED]->(car:Car{name:'Honda City'})
RETURN c.name;
//Q4. Find customers who have not booked any car. (2 Marks)
MATCH (c:Customer) WHERE NOT (c)-[:BOOKED]->(:Car)
RETURN c.name;
// Q5. Find cars with rental charge greater than ₹3000. (2 Marks)
MATCH (car:Car)
WHERE car.charge > 3000
RETURN car.name, car.charge;
//Q6. Find drivers assigned to cars booked by Arun. (2 Marks)
MATCH (c:Customer{name:'Arun'})-[:BOOKED]->(car:Car)<-[:DRIVES]-(d:Driver)
RETURN d.name, car.name;
//Q7. Find cars booked by more than one customer. (2 Marks)
MATCH (c:Customer)-[:BOOKED]->(car:Car)
RETURN car.name, COUNT(DISTINCT c) AS totalCustomers;
//Q8. Find the most recently booked car. (2 Marks)
MATCH (c:Customer)-[r:BOOKED]->(car:Car)
RETURN c.name, car.name, r.bookingDate
ORDER BY r.bookingDate DESC
LIMIT 1;
//Q9. Display the complete Car Booking System graph. (1 Mark)
Match (n)
OPTIONAL MATCH (n)-[r]-(m)
return n,r,m;
//Q10. Delete all nodes and relationships. (1 Mark)
MATCH (n)
DETACH DELETE n;