create database Employee_db;
 
USE Employee_db;
select* from student;
 
CREATE table Employee( 
Employee_ID INT primary key,
First_Name varchar(50),
Last_Name varchar(50),
Gender varchar(50),
Age int,
Address varchar(500),
Mobile_Number varchar(10),
Dept varchar(50),
Salary int(15)
);
select * from  Employee;
Insert into Employee values(1,'Yuvanya','Jaysankar','F',22,'Chittoor','23888123','Testing',22000);
select * from  Employee;
Insert into Employee values(2,'Shalini','Jaysankar','F',24,'Chittoor','843432','Doc',40000);
select * from  Employee;
update Employee set Last_Name = 'Jayasankar' where Last_Name = 'Jaysankar';
Set SQL_SAFE_UPDATES = 0;
select * from  Employee where salary > 25000;
select* from Employee order by salary desc;
# Aggregate functions
select count(*) from Employee;
select max(salary) from Employee;
select min(salary) from Employee;
select sum(salary) from Employee;
select avg(salary) from Employee;
select First_Name, count(*) from Employee group by First_Name;
select First_Name,count(*) from Employee group by First_Name having count(*)=1;

use employee_db;
create table emp
(
id int,
name varchar(50),
salary int
);
insert into emp values (1, 'Vinay', 100000),( 2, 'Sonali', 800000 );
 
DELIMITER $$

CREATE PROCEDURE getAllEmployees()
BEGIN
    SELECT * FROM employees;
END $$
DELIMITER ;

 
CALL getAllEmployees();
SHOW PROCEDURE STATUS WHERE Db = 'employee_db';

 