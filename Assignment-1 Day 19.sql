/*Problem 1: Duplicate Email Detection
Table: users
Write a query to find email IDs that appear more than once.
 */
 use practice;
create table users(
user_id int primary key,
username varchar(50),
email varchar(50),
status varchar(15),
last_login date 
);
insert into users 
values
(111, 'yuvanya', 'yuvanya@gmail.com', 'active', '2026-01-10'),
(112, 'rahul', 'rahul@yahoo.com', 'inactive', '2025-12-25'),
(113, 'shalini', 'shalini@gmail.com', 'active', '2026-01-28'),
(114, 'ram', 'ram@outlook.com', 'blocked', '2025-11-15'),
(115, 'rekha', 'rekha@gmail.com', 'active',null );

insert into users 
values
(116, 'yuvi', 'yuvanya@gmail.com', 'active', '2026-01-10'),
(117, 'rahull', 'rahul@yahoo.com', 'inactive', '2025-12-25');
select * from users;
select  email 
from users
group by email
having count(email) >1;