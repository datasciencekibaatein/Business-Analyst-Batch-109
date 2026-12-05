use batch109;

select * from employees;

-- Group by 

/*
GROUP BY combines records into logical groups so that we can perform calculation on each group.

syntax

select
	column_name,
    aggregation_function(column_name)
from table
group by column_name;
*/

-- count, sum, avg, min, max
-- avg salary by department

select
	department,
    round(avg(salary),2) avg_salary
from employees
group by department;


-- total employees by department
select
	department,
    count(*) emp_by_dept
from employees
group by department;


-- max salary by department
select
	department,
    max(salary) max_salary,
    min(salary) min_salary
from employees
group by department;


select * from employees;

-- avg salary of IT employees of different city

select
	department,
    city,
    avg(salary) avg_salary,
    max(salary) max_salary,
    min(salary) min_salary
from employees
group by department,city;

-- group by with where

-- Avg salary of employees by department , those are earning more than 35000

select
	department,
    round(avg(salary),2) as avg_salary
from employees
where salary > 35000
group by department;


-- group by with order by
select
	department,
    round(sum(salary),2) as salary_pool
from employees
group by department
order by salary_pool desc;


-- having : used to filter the grouped result

select
	*
from employees
where salary > 50000;



select
	department,
    round(avg(salary),2) avg_salary
from employees
group by department
having avg_salary > 50000;


select
	department,
    count(*)
from employees
group by department
having department = "IT";


select
	count(*) it_employees 
from employees
where department = "IT";


-- where and having together

select
	department,
    round(avg(salary),2) as avg_salary
from employees
where salary > 35000
group by department
having avg_salary > 46000;




-- offset

-- offset: if we want to skip some records and retrieve the next set of records.

-- top 3 high paid employees, but skip top 2 records high paid records

select
	*
from employees
order by salary desc;

-- 4th high paid employee

select
	*
from employees
order by salary desc
limit 2 offset 4;


-- find the department having more than 2 employees

select
	department,
    count(*) emp_count
from employees
group by department
having emp_count>2
order by emp_count desc;


-- find the city where where avg salary of employee is more than 40000

select
	city,
    round(avg(salary),2) avg_salary
from employees
group by city
having avg_salary > 40000;


-- JOINS

create table employees(
	emp_id int primary key,
    name varchar(50),
    dept_id int,
    salary decimal(10,5)
    );
    
create table department(
	dept_id int primary key,
    dept_name varchar(20),
    no_project int
);


insert into employees
values
(101,"Rahul",1,35000),
(102,"Priya",2,45000),
(103,"Amit",1,30000),
(104,"Neha",3,55000),
(105,"Karan",4,40000),
(106,"Simran",NULL,42000);

insert into department
values
(1,"IT",12),
(2,"HR",10),
(3,"Finance",5),
(5,"Marketing",6);


select * from employees;
select * from department;


-- inner join
-- only common records

select
	*
from employees e
inner join department d
on e.dept_id = d.dept_id;


select
	e.emp_id,
    e.name,
    e.salary,
    d.dept_id,
    d.dept_name
from employees e
inner join department d
on e.dept_id = d.dept_id;



-- left join
-- fetch all the records from left table, fill the null if data is not there in right table

select
	*
from employees e 
left join department d
on e.dept_id = d.dept_id;


-- right join
-- fetch all the records of the right table.. if the record exist or may be not.
select
	*
from employees e 
right join department d
on e.dept_id = d.dept_id;

-- full outer join
select
	*
from employees e 
left join department d
on e.dept_id = d.dept_id

union

select
	*
from employees e 
right join department d
on e.dept_id = d.dept_id;


-- cross join
select
*
from employees
cross join department;

