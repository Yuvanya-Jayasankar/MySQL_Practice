-- USE CASE
 /*Problem 9: Delete Inactive Users
Table: users
Write a query to delete inactive users who haven’t logged in for 1 year. */
use practice1;
drop table if exists users;
create table users(
user_id int primary key,
username varchar(50),
email varchar(50),
status varchar(15),
last_login date 
);
insert into users 
values
(111, 'yuvanya', 'yuvanya@gmail.com', 'active', '2026-01-01'),
(112, 'rahul', 'rahul@yahoo.com', 'inactive', '2024-12-25'),
(113, 'shalini', 'shalini@gmail.com', 'active', '2025-11-28'),
(114, 'ram', 'ram@outlook.com', 'blocked', '2022-11-15'),
(115, 'rekha', 'rekha@gmail.com', 'active',null );
insert into users 
values
(116, 'yuvi', 'yuvanya@gmail.com', 'active', '2025-10-20'),
(117, 'rahull', 'rahul@yahoo.com', 'inactive', '2025-11-30');
select * from users;
start transaction;
delete from users where status = 'inactive' and (last_login < '2025-02-06' or last_login is null);
set sql_safe_updates =0;
rollback;


