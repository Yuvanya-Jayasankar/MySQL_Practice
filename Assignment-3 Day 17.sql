/*Problem 3: Salary Audit Report Table: employees (emp_id, name, department, salary) 
Write a query to display the name and salary of the top 3 highest paid employees 
whose salary is greater than the average salary. */ 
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
select name, salary
 from employees 
where salary > (select salary > avg(salary))
 order by salary desc
 limit 3;