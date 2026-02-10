/* Problem 1 : Department-Wise Employee Count
Table: employees (emp_id, name, department, joining_date)
Write a query to find departments having more than 5 employees.
 */
 use practice;
 create table employe (
 emp_id int,
 name varchar(20),
 department varchar(20),
 joining_date DATE
 );
 INSERT INTO employe VALUES
(101, 'Arun',   'HR',        '2022-01-15'),
(102, 'Bala',   'IT',        '2021-06-10'),
(103, 'Charan', 'Finance',   '2023-03-05'),
(104, 'Divya',  'IT',        '2020-11-20'),
(105, 'Ezhil',  'HR',        '2022-08-01'),
(106, 'Farah',  'Marketing','2021-02-14');

INSERT INTO employe VALUES
(107, 'Ganesh', 'IT', '2021-09-01'),
(108, 'Hari',   'IT', '2022-04-18'),
(109, 'Isha',   'IT', '2023-01-25'),
(110, 'Jaya',   'IT', '2020-07-10');

select department 
from employe
group by department
having count(name) > 5 ;

 