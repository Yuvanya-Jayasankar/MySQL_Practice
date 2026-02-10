create database practice1;
USE practice1;
CREATE TABLE Department (
    Dept_ID INT,
    Dept_Name VARCHAR(50)
);
CREATE TABLE Employees (
    Emp_ID INT,
    Emp_Name VARCHAR(50),
    Dept INT
);
INSERT INTO Department VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance'),
(4, 'Marketing');
INSERT INTO Employees VALUES
(101, 'Arun', 1),
(102, 'Bala', 2),
(103, 'Charan', 2),
(104, 'Divya', 3),
(105, 'Ezhil', 1),
(106, 'Farah', 4);
SELECT D.Dept_ID, COUNT(E.Emp_ID) AS Total_Employees
FROM Employees E
JOIN Department D
ON E.Dept = D.Dept_ID
GROUP BY D.Dept_ID
HAVING COUNT(E.Emp_ID) > 1;

alter table Employees add column location varchar(20);
select * from employees;
update employees set location ="chittoor" where dept=1;
set sql_safe_updates =0;
update employees set location ="chennai" where dept=2;
update employees set location ="banglore" where dept=3;
update employees set location ="hyderabad" where dept=4;
select * from employees;
select e.emp_name, d.dept_name, e.location
from Employees e
join department d
on e.dept = d.dept_id
where   e.emp_id IN (
    select emp_id
    from Employees
     where location="chennai"
);
select  location ,count(emp_name) as total_count, GROUP_CONCAT(emp_name) AS names
# To see row values → use GROUP_CONCAT()
from employees
group by location;
