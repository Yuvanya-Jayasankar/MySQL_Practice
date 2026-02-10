# Problem 2: High-Value Customers from Day 17 assignment -2 
/* Tables: customers (customer_id, customer_name), 
orders (order_id, customer_id, order_amount)
Write a query to find the customer name and total order amount
 for customers whose total purchase amount exceeds 50,000.
*/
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
select c.customer_name, sum(o.order_amount) as total_order_amount
from customers c
inner join orders o
on c.customer_id = o.customer_id
group by c.customer_name
having sum(o.order_amount) > 50000;


