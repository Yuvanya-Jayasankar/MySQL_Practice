/*Problem 2: Above-Average Department Salary
Table: employees
Write a query to find employees earning more than their department’s average salary.
 */
 use practice; 
create table employees (
 emp_id int, 
 name varchar(20),
 department varchar(50),
 salary int );
 INSERT INTO employees
 VALUES (101, 'Arun', 'HR', 30000),
 (102, 'Bala', 'IT', 45000),
 (103, 'Charan', 'IT', 50000),
 (104, 'Divya', 'Finance', 40000),
 (105, 'Ezhil', 'HR', 32000), 
 (106, 'Farah', 'Finance', 55000), 
 (107, 'Gokul', 'IT', 60000), 
 (108, 'Hari', 'Marketing', 35000),
 (109, 'Isha', 'Marketing', 38000),
 (110, 'Jaya', 'HR', 42000); 
 select name,emp_id,salary from employees
 where salary > (select avg(salary) from employees group by department );
 USE practice;

SELECT emp_id, name, department, salary
FROM employees e1
WHERE salary > (
    SELECT AVG(salary)
    FROM employees e2
    WHERE e2.department = e1.department
);