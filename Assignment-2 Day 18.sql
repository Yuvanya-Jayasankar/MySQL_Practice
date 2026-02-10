/*Problem 2 : Orders Without Customers
Tables: customers, orders
Write a query to list order IDs that do not have a matching customer record.
 */
USE practice;
CREATE TABLE customerss (
    customer_id INT,
    customer_name VARCHAR(50)
);
CREATE TABLE orderss (
    order_id INT,
    customer_id INT,
    order_amount INT
);
INSERT INTO customerss VALUES
(1, 'Arun'),
(2, 'Bala'),
(3, 'Charan'),
(4, 'Divya');
INSERT INTO orderss VALUES
(101, 1, 500),
(102, 1, 1200),
(103, 2, 700),
(104, 5, 900);
SELECT o.order_id
FROM customerss c
RIGHT JOIN orderss o
ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;
