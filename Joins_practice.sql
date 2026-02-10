#Joins pratice
# Joins = combining rows from two (or more) tables using a related column
use practice;
create table customers(
customer_id int primary key,
customer_name varchar(50)
);
create table orders (
    order_id int primary key,
    customer_id int,
    order_amount int
);
INSERT INTO customers VALUES
(1, 'Arun'),
(2, 'Bala'),
(3, 'Charan'),
(4, 'Divya');

INSERT INTO orders VALUES
(101, 1, 500),
(102, 1, 1200),
(103, 2, 700),
(104, 5, 900);
select * from customers;
select * from orders;


#INNER JOIN -> (common records) returns only matching records from both the tables
#only customer who placed order 
select customers.customer_name , orders.order_id, orders.order_amount
from customers 
inner join orders 
on customers.customer_id = orders.customer_id;

#LEFT JOIN /left outer join -> (customers are priority)
#returns all the records from the left table and match records from the right table,
#if no match returns null value
#All customers, orders if available
SELECT c.customer_name, o.order_id, o.order_amount
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id;

#RIGHT JOIN /right outer join-> (Orders are priority) returns all records from right table 
#and match records from the left table
#All orders, customers if available
SELECT c.customer_name, o.order_id, o.order_amount
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id = o.customer_id;

#in mysql full join is not supported, so we use UNION keyword
#FULL JOIN -> all the records from both tables, non matching fields filled with null
#(Customers with orders,Customers without orders,Orders without customers)
#All customers + all orders
SELECT c.customer_name, o.order_id, o.order_amount
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id
UNION
SELECT c.customer_name, o.order_id, o.order_amount
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id = o.customer_id;

#SELF JOIN -> Table joins itself data exists in the same table
-- A SELF JOIN is when a table is joined with itself to compare rows inside the same table.
-- when one ROW depends on another ROW of the SAME table
CREATE TABLE Employeee (
    emp_id INT,
    emp_name VARCHAR(50),
    manager_id INT
);
INSERT INTO Employeee VALUES
(1, 'Arun', NULL),
(2, 'Bala', 1),
(3, 'Charan', 1),
(4, 'Divya', 2);
SELECT 
    e.emp_name AS Employeee,
    m.emp_name AS Manager
FROM Employeee e
LEFT JOIN Employeee m
ON e.manager_id = m.emp_id;



#CROSS JOIN -> If 4 customers & 4 orders → 16 rows
#Every customer × every order
SELECT c.customer_name, o.order_id
FROM Customers c
CROSS JOIN Orders o;


#common questions practice
#Customers who did NOT place any order
select c.customer_id, c.customer_name
from customers c
left join orders o
on c.customer_id = o.customer_id
where o.order_id is null;

#Total order amount per customer
select c.customer_name,sum(o.order_amount) as total_amount
from customers c
left join orders o
on c.customer_id = o.customer_id
group by customer_name;

/*Mental picture (super important 🧠)
INNER JOIN → “common only”
Give me only students who actually enrolled in a course.
students JOIN courses

LEFT JOIN → “left is boss”
Give me all students, even if they didn’t enroll in any course.
students LEFT JOIN courses

Left table = main table you care about

RIGHT JOIN → “right is boss”
Give me all courses, even if no student enrolled.
students RIGHT JOIN courses
(Real talk: most people avoid RIGHT JOIN and just swap tables + use LEFT JOIN) */