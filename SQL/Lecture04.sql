use batch109;

CREATE TABLE EMPLOYEES(
	emp_id int primary key,
    name varchar(50),
    age int,
    department varchar(50),
    salary decimal(10,2),
    city varchar(50)
);

INSERT INTO employees
(emp_id, name, age, department, salary, city)
VALUES
(101, 'Rahul', 25, 'IT', 35000, 'Delhi'),
(102, 'Priya', 28, 'HR', 45000, 'Mumbai'),
(103, 'Amit', 24, 'IT', 30000, 'Delhi'),
(104, 'Neha', 30, 'Finance', 55000, 'Pune'),
(105, 'Karan', 27, 'HR', 40000, 'Mumbai'),
(106, 'Simran', 26, 'IT', 42000, 'Chandigarh'),
(107, 'Rohit', 32, 'Finance', 60000, 'Delhi'),
(108, 'Anjali', 29, 'Marketing', 48000, 'Pune'),
(109, 'Vikas', 23, 'Marketing', 32000, 'Delhi'),
(110, 'Pooja', 31, 'HR', 52000, 'Chandigarh'),
(111, 'Arjun', 27, 'IT', 50000, 'Mumbai'),
(112, 'Meera', 25, 'Finance', 47000, 'Pune');


select * from employees;


-- where , where is used to filter records based on a specified condition.

-- select those records wehre department in IT
select
	emp_id,
    name,
    salary,
    city
from 
employees
where department = "IT";


-- Select employee if their salary is greater than 40000

select
	*
from employees
where salary > 40000;

/*

conditional operator
= , !=, > , < ,>= , <=

*/

select 
	*
from employees
where city != "Pune";


select * from employees where salary > 40000;


-- select only those records where salary >40000 also the city should be Pune

/*
logical operators

and, or , not
*/


select
	*
from employees
where salary > 40000 and city ="Pune";

select
	*
from employees
where salary > 50000 or city ="Pune";


select
	*
from employees
where not city = "Mumbai";

select
	*
from employees
where not salary >= 40000;




-- between

-- select those employee, if the salary is in between 35000 - 50000

select
	*
from employees
where salary >=35000 and salary <=50000;

select
	*
from employees
where salary between 35000 and 50000;


-- in operator
select
	*
from employees
where city in
("Delhi","Mumbai","Pune");

select
	*
from employees
where city = "Delhi"
or city = "Mumbai"
or city = "Pune";


-- like operator
-- it is used to matching pattern in string
-- % , _

-- fetch the records where name is starting from A

select
	*
from employees
where name like 'A%';

-- fetch the records where name is ending at a
select
	*
from employees
where name like '%a';

-- fetch the records where name contains "an"
select
	*
from employees
where name like '%an%';


-- fetch the employee name where second character should be "a"
select
	*
from employees
where name like '_a%';

select
	*
from employees
where name like '__i_';



-- order by 


-- ascending order 
select
	*
from employees
order by salary;


select
	*
from employees
order by salary asc;


-- descending order by
select
	*
from employees
order by salary desc;


-- text sorts in dictionary order.
select
	*
from employees
order by name desc;



-- limit

select
	*
from employees
limit 5;

-- top 3 high paid employees

select
	*
from employees
order by salary desc
limit 3;


-- top low paid employees
select
	*
from employees
order by salary 
limit 3;



-- order by with where

-- fetch top 3 the record of IT employees in descending order by salary

select
	*
from employees
where department = "IT"
order by salary desc
limit 3;


