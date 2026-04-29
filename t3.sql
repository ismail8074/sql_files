-- A. Aggregate Function
-- 1.	Write a query to find the total salary paid to all employees.
select sum(sal) from employee;
-- 2.	Write a query to find the average salary of employees.
select avg(sal) 
from employee;
-- 3.	Write a query to count how many employees are working in each department.
select count(empno) from employee
group by deptno;
-- 4.	Write a query to find the maximum salary in the EMP table.
select max(sal) 
from employee;
-- 5.	Write a query to find the minimum salary for employees whose job is CLERK.
select min(sal) 
from employee 
where job = 'clerk';
-- 6.	Write a query to display department number and total salary paid per department.
select deptno, sum(sal)
from employee
group by deptno;
-- 7.	Write a query to display department number and average salary, but only for departments having more than 3 employees.
select deptno, avg(sal) as average, count(*) as total 
from employee
group by deptno
having count(*) > 3;

-- 8.	Write a query to list job-wise total salary.
select sum(sal) as total 
from employee
group by job;

-- 9.	Write a query to count how many employees receive commission.
select count(*) from employee 
where comm is not null;
-- 10.	Write a query to concatenate employee names department-wise using GROUP_CONCAT (MySQL equivalent conceptually).
select deptno, group_concat(ename separator ', ') as employees_names
from employee
group by deptno;

-- Comparison Functions
-- 1.	Write a query to display employee name and the greatest value between salary and commission.
select * from employee;
select ename, greatest(sal, ifnull(comm, 0)) as highest_value
from employee;
/*
2.	Write a query to display employee name and the least value between salary and commission.
*/
select ename, 
	   least(sal, ifnull(comm, 0)) as least_value 
from employee;

-- 3.	Write a query to display employee name and salary, replacing NULL commission with 0 using COALESCE.
select ename, sal, coalesce(comm, 0) as commision
from employee;
-- 4.	Write a query to display employees whose commission is NULL using ISNULL / IS NULL logic.
select * 
from employee 
where comm is null;
-- 5.	Write a query to display salary only when salary is greater than commission using comparison functions.
select ename,
case
when sal > ifnull(comm, 0) then sal 
end as salary
from employee ;
-- 6.	Write a query to display employee name and salary after replacing NULL salary with 0.
select ename, coalesce(sal, 0) as salary
from employee; 
-- 7.	Write a query to show the highest value among salary, commission, and a fixed bonus amount.
select ename, greatest(sal, ifnull(comm,0), 1000) as highest_value
from employee;
-- 8.	Write a query to identify employees where salary and commission are equal using NULL-safe comparison logic.
select ename, sal, comm 
from employee
where ifnull(sal, 0) = ifnull(comm, 0);
-- C. Control Flow Functions
-- 1.	Write a query to display employee name and salary grade using IF condition.
select ename, sal, 
if(sal > 3000, 'HIGH' , 
if(sal > 2500, 'MEDIUM', 
if(sal > 1500, 'LOW' , 'VERY LOW'))) as salary
from employee;

-- 2.	Write a query to categorize employees as HIGH, MEDIUM, or LOW salary using CASE.
select ename, sal, 
case 
when sal between 3000 and 5000 then 'HIGH'
when sal between 2000 and 3000  then 'MEDIUM'
when sal between 500 and 2000 then 'LOW'
end as salary
from employee;

-- 3.	Write a query to display commission as 0 when commission is NULL using IFNULL.
select *, ifnull(comm, 0) as commision
from employee;

-- 4.	Write a query to return NULL when salary and commission are equal using NULLIF.
select *, nullif(sal, comm) 
from employee;
-- 5.	Write a query to display employee type as MANAGER or STAFF based on job column.
select ename, job,
if(job = 'manager', 'MANAGER', 'STAFF') as work
from employee;

select * from dept;
select * from employee;-- 

-- 6 	Write a query to display salary remarks such as “ABOVE AVERAGE” or “BELOW AVERAGE” using CASE.
select ename, sal,
case 
when sal > (select avg(sal) from employee) then 'ABOVE AVERAGE'
else 'BELOW AVERAGE'
end as average_sal
from employee;

-- 7.	Write a query to display “NO COMMISSION” when commission is NULL, else display commission.
select *, ifnull(comm, 'NO COMMMISSION') as comm
from employee;

-- 8.	Write a query to assign bonus eligibility using IF function.
select *,
if(sal < 2000, 'BONUS ELIGIBLE', 'NO BONUS') as bonus
from employee;

-- D. Date Functions (DATE Only)
-- 1.	Write a query to display employee name and year of joining.
select ename, hiredate 
from employee;

-- 2.	Write a query to display employees who joined in the year 1981.
select * 
from employee
where hiredate between '1981-01-01' and '1981-12-31';
select *
from employee
where year(hiredate) = 1981 
order by hiredate;

-- 3.	Write a query to calculate number of days each employee has worked in the company.
select *,
datediff(curdate(), hiredate) as days
from employee;
-- select *,
-- datediff('1982-01-24', hiredate) as days
-- from employee;

-- 4.	Write a query to display employees hired in the month of December.
select * 
from employee 
where month(hiredate) = 12;
 
-- 5.	Write a query to display hiredate and last day of the joining month.
select hiredate, LAST_DAY(hiredate) as last_month 
from employee;

-- 6.	Write a query to display employee name and formatted hire date.
select ename, date_format(hiredate, '%d/%M/%Y')as date 
from employee;

-- 7.	Write a query to find employees hired before a specific date.
select *
from employee 
where hiredate < '1981-02-22';

-- 8.	Write a query to calculate experience in years using hiredate.
select ename, hiredate, timestampdiff(year, hiredate, curdate()) as experience
from employee;

-- 9.	Write a query to display employees hired in the current year.
select *
from employee 
where year(hiredate) = year(curdate());

-- 10.	Write a query to display hiredate after adding 6 months.
select ename, hiredate, date_add(hiredate, interval 6 month )new_date
from employee;

-- (DEPT columns: deptno, dname, loc)
-- 1.	Write a query to display all department names in uppercase.
select upper(dname) as deptname
from dept;

-- 2.	Write a query to count number of departments location-wise.
select count(dname) 
from dept
group by loc;

-- 3.	Write a query to display department name and length of department name.
select dname, length(dname) as length
from dept;

-- 4.	Write a query to sort departments by location name.
select dname, loc 
from dept
order by loc;

-- 5.	Write a query to display departments located in NEW YORK.
select dname
from dept
where loc = 'newyork';

-- 6.	Write a query to display department names without duplicates.
select distinct dname 
from dept;

-- 7.	Write a query to display department name with default value if location is NULL.
select dname, ifnull(loc, 'not avilable') 
from dept;

-- 8.	Write a query to display departments created in the current year (assume created_date column).
select * 
from dept
where year(created_date) = year(curdate());

select distinct(greatest(source, destination)) as s, 
least(source, destination) as d, distance 
from travel;

select greatest('shaik', 200, 'ismail');
/* select * from employee;
select *, 
case
when sal%2 = 0 then 
case
when mod(abs(sal-empno), ifnull(comm, 1)) < 2 then ename
else job
end
when sal%2 <> 0 then 
case
when 
end as result
from employee 
where sal % 2 = 0;
*/

-- Find the Employee details who have exactly two vowels in their name
select *
from employee
where ( 
length(ename) - length(replace(lower(ename),'a','')) +
length(ename) - length(replace(lower(ename),'e','')) +
length(ename) - length(replace(lower(ename),'i','')) +
length(ename) - length(replace(lower(ename),'o','')) +
length(ename) - length(replace(lower(ename),'u',''))
) = 2 ;
-- Fetch the employee name along with count of vowels and count of consonants in their name 
select ename,
(length(ename) - length(replace(lower(ename), 'a', '')) +
length(ename) - length(replace(lower(ename), 'e', '')) +
length(ename) - length(replace(lower(ename), 'i', '')) +
length(ename) - length(replace(lower(ename), 'o', '')) +length(ename) - length(replace(lower(ename), 'u', ''))
) as vowel,
length(ename)-
(length(ename) - length(replace(lower(ename), 'a', '')) +
length(ename) - length(replace(lower(ename), 'e', '')) +
length(ename) - length(replace(lower(ename), 'i', '')) +
length(ename) - length(replace(lower(ename), 'o', '')) +
length(ename) - length(replace(lower(ename), 'u', ''))
) as consonent
from employee;

select replace('hello world', 'world','');
-- Fetch the employee detail if count of vowels in their name is multiple of count of consonants in their job title.
select *
from employee
where ( 
length(ename) - length(replace(lower(ename),'a','')) +
length(ename) - length(replace(lower(ename),'e','')) +
length(ename) - length(replace(lower(ename),'i','')) +
length(ename) - length(replace(lower(ename),'o','')) +
length(ename) - length(replace(lower(ename),'u',''))
) 
%
(
length(job) -
(
length(job)- length(replace(job, 'a', '')) +
length(job)- length(replace(job, 'e', '')) +
length(job)- length(replace(job, 'i', '')) +
length(job)- length(replace(job, 'o', '')) +
length(job)- length(replace(job, 'u', '')) 
)
)
= 0 ;
-- Fetch the deptno if the job title holds more vowels than count of consonants in the ename.
 
select deptno
from employee
where ( 
length(job) - length(replace(lower(job),'a','')) +
length(job) - length(replace(lower(job),'e','')) +
length(job) - length(replace(lower(job),'i','')) +
length(job) - length(replace(lower(job),'o','')) +
length(job) - length(replace(lower(job),'u',''))
) 
>
(
length(ename) -
(
length(ename)- length(replace(ename, 'a', '')) +
length(ename)- length(replace(ename, 'e', '')) +
length(ename)- length(replace(ename, 'i', '')) +
length(ename)- length(replace(ename, 'o', '')) +
length(ename)- length(replace(ename, 'u', '')) 
)
);

-- emp_id, emp_name, email, phone, department, salary
-- 1.	Write a query to display employee names in uppercase.
select upper(ename) from employee;
-- 2.	Display employee emails in lowercase.
select lower(email)
from employee;
-- 3.	Remove extra spaces from employee names.
select trim(ename) from employee;
-- 4.	Create a column showing masked phone numbers (last 4 digits visible).
select concat('*****' , right(job , 4) ) 
from employee;
-- 5.	Display full employee details where name contains the word "an".
select * 
from employee
where position('an' in lower(ename));

-- 6.	Generate a formatted employee code like EMP00001 using emp_id.
select concat('EMP', lpad(empno, 5, 0)) as emp_id
from employee;

-- 7.	Replace department name "HR" with "Human Resources" in SELECT output.
select replace(dname, 'sales', 'HR')
from dept;

-- 8.	Display first 3 characters of employee names.
select left(ename, 3)
from employee;
-- 9.	Display last 2 characters of department names.
select right(dname, 2)
from dept;
-- 10.	Compare two employee names using STRCMP() and interpret the result.
select ename, strcmp(ename, 'smith') as comparison
from employee;
-- dept_id, dept_name, location
-- 1.	Display department names in uppercase.
select upper(dname) 
from dept;
-- 2.	Find departments where location starts with the letter "B".
select * 
from dept 
where loc like 'B%';
-- 3.	Display department name length.
select dname, length(dname) 
from dept; 
-- 4.	Extract first 4 characters of department name.
select dname, left(dname, 4)
from dept;
-- 5.	Pad department ID with zeros to make it 5 digits.
select deptno, concat('DEPT', lpad(deptno, 5, 0)) as dept_id, dname
from dept;
-- 6.	Replace location name "Hyd" with "Hyderabad".
select replace(dname, 'hyd', 'Hyderabad') 
from dept;
-- 7.	Display departments where name contains the word "Tech".
select dname
from dept 
where lower(dname) like '%tech%';
-- 8.	Trim spaces from department names.
select trim(dname) 
from dept;
-- 9.	Display reversed department names.
select reverse(dname)
from dept;
-- 10.	Compare two department names alphabetically.
select 
case when dname <  dname then 'sale'
else 'research'
end as comparison
from dept;

-- 1.	Write a query to return the positive value of -120.
select abs(-120) as positive;

-- 2.	Write a query to convert -450.75 into a non-negative number.
select abs(-450.75) as positive;

-- 3.	Write a query to round 18.23 up to the nearest whole number
select ceil(18.23) as nearest;

-- 4.	Write a query to round 99.01 up to the nearest integer.
select ceil(99.01) as nearest;

-- 5.	Write a query to round 67.89 down to the nearest integer.
select floor(67.89) as downnearest;

-- 6.	Write a query to round 45.12 down to a whole number.
select floor(45.12) as downnearest;

-- 7.	Write a query to round the value 23.6789 to 2 decimal places.
select round(23.6789, 2) as twodecimal;

-- 8.	Write a query to round 89.5 to the nearest integer.
select round(89.5) as nearest;

-- 9.	Write a query to find the remainder when 145 is divided by 12.
select mod(145, 12) as reminder;

-- 10.	Write a query to check whether the number 37 is divisible by 5 by returning the remainder.
select mod(37, 5) as reminder;

-- 11.	Write a query to calculate 4 raised to the power 5.
select power(4, 5) as power;

-- 12.	Write a query to calculate the square root of 196.
select sqrt(196) as squareroot;

-- 13.	Write a query to generate a random number between 1 and 50.
select floor(1+ rand() * 50) as randomnumber;

-- 14.	Write a query to determine whether the number -78 is positive, negative, or zero.
select 
case when -78 > 0 then 'psitive'
when -78 <0 then 'negative'
else 'zero'
end as number;

-- 15.	Write a query to display the value of π and calculate the sine of π / 2.
select pi() as pi, sin(pi() / 2) as sinvalue;


-- 1.	Write a query to fetch details of the employee who joined on the even months of the year.
select * from
employee 
where month(hiredate) % 2 = 0
order by month(hiredate);

-- 2.	Write a query to extract the details of the employees who have joined on ‘Monday’ or ‘Wednesday’ or ‘Friday’.
select *
from employee
where dayofweek(hiredate) in (2,4);

-- 3.	Write a query to find the employees who joined on the last day of the month and
--  day must be week day.
select * 
from employee
where hiredate = last_day(hiredate) and dayofweek(hiredate) between 2 and 6;

-- 4.	Extract the details of the employees who have the most experience in the company.
select ename, hiredate, timestampdiff(year, hiredate, curdate()) as total_experience
from employee 
where hiredate = (select max(hiredate) from employee);

-- 5.	Write a dynamic query to find the number of days left from the current day to last day of the year.
select datediff(concat(year(curdate()), '-12-31'),curdate()) as date_diff;

-- 6.	Write a query to extract the number days completed to the current date from the start day of the year.
select datediff(concat(year(curdate()), '-01-01'), curdate()) as date_diff;

-- 7.	Write a query to find the employees who joined in the last 40 years in the even months.
select *
from employee
where hiredate >= date_sub(curdate(), interval 40 year) and month(hiredate) % 2 = 0;

-- 8.	Write a query to find the employees who have not joined in the year of odd number.
select * 
from employee
where year(hiredate) % 2 = 1
order by year(hiredate);

-- 9.	Write a query to find the count of employees who joined before last 30 years.
select count(*) as count
from employee
where hiredate < date_sub(curdate(), interval 30 year);

-- 10.	Create a table product consists of productname, productid, manufacture_date, expire_date
select * from product;

-- a.	write a query to fetch the details of the product which will expire within 30 day’s 
-- from the date of manufacture.
select * 
from product
where datediff(expire_date, manufacture_date) <= 30;

-- b.	Write a query to fetch the productname which is about to expire in the next 2 months.
select * 
from product
where expire_date between curdate() and date_add(curdate(), interval 2 month);

-- 11.	Create a table student with columns SID, S_name, joining_Date, DOB.
-- a.	Write a query to fetch the students whose day of joining date is same as day of their
--  birth date.
select * 
from students
where day(j_date) = day(DOB);

-- b.	Write a query to fetch the details of the students who have joined on 
-- last day of the odd month and the last day must be ‘Monday’ or ‘Wednesday’ or ‘Friday’ 
-- and their age must be at least 18 years.
select * 
from students
where month(j_date) % 2 = 1 and dayofweek(j_date) in (2,4,6)
and timestampdiff(year, DOB, curdate()) >= 18;
-- c.	Fetch details of employees whose birth month is same as join month.
select *
from students
where month(DOB) = month(j_date);

-- 12.	Create an order table with columns as orderID, orderdate, shipped_Date, required_date
-- a.	Fetch the details of the order if the difference between shipped date and required date is 
-- at most 5 day’s.
select * 
from ordered
where timestampdiff(day,shippeddate, requireddate) <= 5;

-- b.	Fetch the details of the orders whose required date is within 10 day’s of the orderdate.
select * 
from ordered
where timestampdiff(day, orderdate, requireddate) <= 10;
-- c.	Fetch the details of the orders where difference between ordered date and shippement will 
-- take less time than shipment to required date.
select * 
from ordered
where timestampdiff(day, orderdate, shippeddate) <
timestampdiff(day, shippeddate, requireddate);
-- 13.	Find employees who joined in the first week of any month.
select *
from employee
where day(hiredate) between 1 and 7;

-- 14.	Find employees who joined on weekends.
select * 
from employee
where dayofweek(hiredate) in (7,1);

-- 15.	Fetch employees who joined in a leap year.
select *
from employee
where (year(hiredate) % 4 = 0 and year(hiredate) % 100 != 0)
or
(year(hiredate) % 400 = 0);

-- 16.	Find employees who joined on the 15th of any month.
select *
from employee
where day(hiredate) = 15;

select *
from employee
where month(hiredate) = 5;

select * 
from employee
where year(hiredate) = 1981;



				


