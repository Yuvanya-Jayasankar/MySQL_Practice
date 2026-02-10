#problem1: Active Users without login Day 17 assignment-1
/* Table: users (user_id, username, email, status, last_login)
Write a query to retrieve the username and email of all users who are ACTIVE but have never logged in.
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
select username,email from users where status = "active" and last_login is null;
