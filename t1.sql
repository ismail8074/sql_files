use test;
show columns from employee;
show create table employee;
explain select * from employee;
select * from employee;
select * from dept;
select * from student;
select * from course;
select * from enrollment;

/*
1.	List employees with salary greater than 2000.
2.	Find all SALESMAN employees in department 30.
3.	Retrieve students whose status is ACTIVE.
4.	Show courses with fee between 8000 and 20000.
5.	List employees whose name starts with ‘S
*/

select * from employee where sal > 2000;
select * from employee where job = 'salesman' and deptno = 30;
select * from student where status = 'active';
select * from course where fee between 8000 and 20000;
select * from employee where ename like 's%';

/*
6.	Find total salary per department.
7.	Count the number of employees in each department.
8.	Find number of students enrolled in each course.
9.	Total commission received by each SALESMAN.
10.	Count how many courses each student has enrolled in.

*/
select deptno, sum(sal) as total 
from employee 
group by(deptno); 
select deptno, count(ename) as total_employee 
from employee 
group by(deptno);
select count(student_id) as total_students 
from enrollment 
group by (course_id);
select deptno, job, sum(comm) as total_comm 
from employee 
where job = 'salesman' 
group by(deptno);
select course_id, count(student_id) as toatal 
from enrollment 
group by(course_id);

/*
11.	List departments where total salary > 5000.
12.	Show courses with more than 1 student enrolled.
13.	Departments with average salary > 2000.
14.	SALESMAN who earned total commission > 1000.
15.	Students enrolled in more than 1 course.
*/
select avg(sal) as average 
from employee 
group by(deptno);

select *
from employee 
where job = 'salesman' and comm > 1000; 

select deptno, sum(sal)  
from employee 
where sal > 5000 
group by(deptno);

SELECT 
    course_id, COUNT(student_id) AS tottal
FROM
    enrollment
GROUP BY (course_id)
HAVING COUNT(student_id) > 1; 


/*
16.	List all employees sorted by salary descending.
*/
select * 
from employee
order by sal desc;
/*
17.	Show students sorted by DOB ascending.
*/
select * 
from student
order by dob;
/*
18.	Courses sorted by FEE descending.
*/
select * 
from course
order by fee desc;
/*
19.	Employees sorted by department number ascending, then salary descending.
*/
select * 
from employee 
order by deptno, sal desc;
/*
20.	Enrollment records sorted by ENROLL_DATE descending.
*/
select * 
from enrollment
order by enroll_date desc;
/*
21.	Display top 3 highest-paid employees.
*/
select *
from employee
order by sal desc 
limit 3;
/*
22.	Show first 2 students in alphabetical order.
*/
select * 
from employee
order by ename
limit 2; 
/*
23.	Skip first 5 employees and show next 5.
*/
select * 
from employee
order by ename 
limit 5 offset 5;
/*
24.	Display the last 2 courses in fee descending order.
*/
select * 
from course
order by fee desc
limit 2;


/*
25.	Retrieve 2 students starting from 3rd record.
*/
select * from student
order by student_name
limit 2 offset 2;
/*
F. DISTINCT Clause Questions
26.	List all distinct job titles in EMP table.
*/
select distinct(job) 
from employee;
/*
27.	Show unique department numbers from EMP.
*/
select distinct(deptno) 
from dept;
/*
28.	List distinct courses that students have enrolled in.
*/
select distinct(course_id) from enrollment;
/*
29.	Retrieve unique student statuses.
*/
select distinct(status) 
from student;
/*
30.	Show all unique salary values from EMP table.
*/
select distinct(sal) 
from employee;
/*
G. Combined Clause Scenarios
31.	List top 2 departments with highest total salary.
*/
select deptno, sum(sal) as total
from employee 
group by deptno
order by total desc
limit 2;
/*
32.	Show students enrolled in more than 1 course, sorted by student name.
*/
select * 
from student
order by student_name;

-- 33.	Retrieve SALESMAN employees in dept 30 with commission > 500, sorted by commission descending.
select * 
from employee
where deptno = 30 and comm > 500
order by comm desc;

-- 34.	Display courses with average enrollment count > 1, sorted by course fee ascending.
select course_id, course_name, count(*) as count
from course
group by course_id, course_name
having count > 1
order by fee ;

-- 35.	Show top 3 highest-salary employees in departments where total salary > 5000.

/*
H. Conceptual Questions
36.	Explain why WHERE cannot use aggregate functions.
37.	Explain the difference between WHERE and HAVING with examples.
38.	Why is GROUP BY necessary for aggregate functions?
39.	Explain the execution order of a query with WHERE, GROUP BY, HAVING, ORDER BY, and LIMIT.
40.	Design a query to show active students with total enrollment count > 1, sorted by latest enrollment date, limiting to 2 records.
*/

