/* Problem 3: Recently Joined Employees
Table: employees
Write a query to display employees who joined in 2024, sorted by joining date descending, limit to 5.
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
INSERT INTO employe VALUES
(111, 'Ganesh', 'IT', '2021-09-01'),
(112, 'Hari',   'IT', '2022-04-18');

INSERT INTO employe VALUES
(113, 'cherry', 'Finance',   '2024-03-05'),
(114, 'Div',  'IT',        '2024-11-20'),
(115, 'orry',  'HR',        '2024-08-01');
select * from employe;
select name , emp_id
from employe
where year(joining_date) = 2024
order by joining_date desc
limit 5;


