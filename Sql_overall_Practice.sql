# OVERALL PRATICE OF SQL 
create database practice;
create database if not exists practice;
# drop database practice;
# drop database if exists practice;
use  practice;
show databases;
show tables;
create table student(
rollno int primary key,
name varchar(50),
fav_subject varchar(50)
);
insert into students 
values (1,"Yuvanya","maths"),(2,"Shalini","science"),
(3,"Rahul","science"),(4,"Ram","social"),(5,"Rekha","english");

select * from student;
select name from student;

alter table student add column marks int ;
alter table student add column city varchar(20) ;
alter table student add column parent_name varchar(20) ;
select * from student;
alter table student drop column parent_name;
alter table student change column marks total_marks int;
alter table student modify city char;
alter table student rename to students;
alter table students modify city varchar(20);
select * from students;

insert into students
values (3,"Rahul","science",80,"banglore");
--------------------------------------------------
-- DELETE (removes specific rows-- Delete one record)
--------------------------------------------------
start transaction;
DELETE FROM students
WHERE rollno = 3;
rollback;
-- Delete records based on condition
DELETE FROM students
WHERE city = 'chittoor';
-- Delete all rows (table structure remains)
DELETE FROM students;
--------------------------------------------------
-- TRUNCATE (removes all rows fast, cannot rollback)
# truncate table students -> to delete table's data
--------------------------------------------------
# TRUNCATE TABLE students;
--------------------------------------------------
-- DROP (removes table completely-- Deletes table + data + structure)
--------------------------------------------------
# DROP TABLE students;

set SQL_SAFE_UPDATES =0; #this query is to disable the safe mode and then we can update
update students set total_marks=80, city="chittoor" where rollno=1;
update students set total_marks=90, city="chittoor" where rollno=2;
update students set total_marks=75, city="chennai" where rollno=3;
update students set total_marks=87, city="bangalore" where rollno=4;
update students set total_marks=67, city="hyderabad" where rollno=5;

select * from students;


select* from students where fav_subject = "science";
select* from students where fav_subject = "science" and total_marks >80;
select * from students limit 2;
select * from students where city ="chittoor" order by name;
select * from students order by total_marks;
select * from students order by total_marks desc;

select count(name) from students;
select max(total_marks) from students;
select min(total_marks) from students;
select sum(total_marks) from students;
select avg(total_marks) from students;

# group by generally used with some aggregate function // GROUP BY is used when you want to apply aggregate functions//
select city, count(name) as student_count from students group by city;
# Any column in SELECT must be in GROUP BY OR inside an aggregate function
# having -> used when we want to apply any conditioning after grouping
# Only when the condition involves an aggregate function (COUNT, SUM, AVG, MAX, MIN) -> we use having 
select city, sum(total_marks) as total_marks from students group by city having sum(total_marks) > 80;

#like operator %
-- Cities ENDING with 'A'
SELECT CITY FROM STATION WHERE CITY LIKE '%A';
-- Returns: SANTA, BOSTONA, etc.
-- Cities STARTING with 'A'
SELECT CITY FROM STATION WHERE CITY LIKE 'A%';
-- Returns: ALBANY, AUSTIN, etc.
-- Cities CONTAINING 'A' anywhere
SELECT CITY FROM STATION WHERE CITY LIKE '%A%';
-- Returns: SANTA, ALBANY, DALLAS, etc.

# DATE AND HOW IT CAN BE USED
-- Create and use database
CREATE DATABASE practice;
USE practice;
-- Create table
CREATE TABLE employe (
    emp_id INT,
    name VARCHAR(20),
    department VARCHAR(20),
    joining_date DATE
);
-- Insert sample data
INSERT INTO employe VALUES
(101, 'Arun',   'HR',        '2022-01-15'),
(102, 'Bala',   'IT',        '2021-06-10'),
(103, 'Charan', 'Finance',   '2023-03-05'),
(104, 'Divya',  'IT',        '2020-11-20'),
(105, 'Ezhil',  'HR',        '2022-08-01'),
(106, 'Farah',  'Marketing','2021-02-14'),
(113, 'Kiran',  'HR',        '2024-01-10'),
(114, 'Latha',  'IT',        '2024-03-15');
-- View all records
SELECT * FROM employe;
-- 1. Find employees who joined on a specific date
SELECT *
FROM employe
WHERE joining_date = '2022-01-15';
-- 2. Find employees who joined in a particular year (2024)
SELECT name, joining_date
FROM employe
WHERE YEAR(joining_date) = 2024;
-- 3. Find employees who joined in a particular month (March)
SELECT name, joining_date
FROM employe
WHERE MONTH(joining_date) = 3;
-- 4. Find employees who joined on a particular day (15th)
SELECT name, joining_date
FROM employe
WHERE DAY(joining_date) = 15;
-- 5. Best practice: find employees joined in 2024 using date range
SELECT name, joining_date
FROM employe
WHERE joining_date BETWEEN '2024-01-01' AND '2024-12-31'
ORDER BY joining_date DESC;

INSERT INTO students VALUES
(1, 'Yuvanya',  'Maths',    80, 'Chittoor'),
(2, 'Shalini', 'Science',  90, 'Chittoor'),
(3, 'Rahul',   'Science',  75, 'Chennai'),
(4, 'Ram',     'Social',   87, 'Bangalore'),
(5, 'Rekha',   'English',  67, 'Hyderabad'),
(6, 'Anu',     'Maths',    72, 'Chennai'),
(7, 'Kiran',   'Science',  95, 'Bangalore'),
(8, 'Meena',   'English',  60, 'Chittoor');

/*A subquery is a query written inside another query.
->Inner query runs first
->Its result is used by the outer query*/
-- Find students who scored more than the average marks.
SELECT name, total_marks
FROM students
WHERE total_marks > (
    SELECT AVG(total_marks)
    FROM students
);



