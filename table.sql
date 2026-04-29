
USE test;
-- drop VIEW if EXISTS temp_employess
-- GO
-- create view temp_employees as 
-- select  emp_id, emp_name, emp_salary 
-- from employees 
-- where emp_salary >= 60000

select * from temp_employees

-- create table employees(emp_id INT, 
-- emp_name VARCHAR(100), 
-- emp_age INT,
-- emp_address VARCHAR(100),
-- emp_salary INT)

-- insert into employees(emp_id,emp_name,emp_age,emp_address,emp_salary)
-- VALUES
-- (234,'somu',27,'Tirupati',60000),
-- (235,'basha',26,'Karnool',70000),
-- (236,'satya',27,'Chittor',80000),
-- (237,'Hanumanth',28,'sri kalahasti',70000),
-- (238,'shekar',27,'Kadapa','70000'),
-- (239,'Pooji',27,'Tirupati',60000),
-- (240,'vandana',25,'Anantapur',75000),
-- (241,'sai',26,'Rayachoty',80000)
-- select * from employees;
-- create  DATABASE userdb
-- use userdb
-- SELECT * FROM sys.tables;


-- create table users(id INT IDENTITY(1,1) PRIMARY KEY,
-- username VARCHAR(50),
-- password varchar(50))

-- create table contacts(
-- Name VARCHAR(50) PRIMARY KEY,
-- Phone varchar(50),
-- Email VARCHAR(50))
-- select * from contacts
-- select * from users
-- select * from employees

-- select emp_id, emp_name, emp_salary into salary from employees
-- select * from salary
-- SELECT name FROM sys.databases;
-- CREATE DATABASE test;