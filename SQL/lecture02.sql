-- Data type
/*
int - integer 
bigint - large integer 
float - decimal
double - higher decimal
decimal(10,2) - Exact decimal
char(n) - Fixed length text
varchar(50) - variable length text
text - long text 
date - date '2026-12-01'
time - time '10:30:00'
datetime - date and time '2026-11-15 10:30:00'
boolean - boolean 1 or 0
*/

-- Constraint 

/*
primary key (uniquely identifies each row)
not null (does not allow null value)
unique (Prevents duplicate values)
default (assign a default value)
check (enforces a condition)
foreign key
auto_increment (automatically generates numeric IDs)
*/


use batch109;

-- create operation

create table employees(
	emp_id int primary key auto_increment,
    name varchar(50) not null,
    age int check(age >=18),
    department varchar(20) default 'General',
    salary decimal(10,2)
);


show tables;

describe employees;

insert into employees(name,age,department,salary) values('Krish',19,"Finance",45000.00);
insert into employees(name,age,salary) values('Neha',23,34000.00);
insert into employees(name,department,age,salary) values('Rohan',"IT",25,60000.00),('Ram','Sales',23,30000);

insert into employees(name,age,department,salary) values('Sourabh',26,"Finance",65000.00);

-- READ

select * from employees;

select 
	emp_id,
    name,
    department,
    salary
from employees;


-- Reading based on condition

-- select employee comes from IT department

select
	*
from employees
where department = "IT";

-- select employee earning more than 50000

select
	*
from employees
where salary > 40000 and department = "Finance";


-- Read sorted data

select 
	*
from employees
order by salary; -- by default it is ascending order

select 
	*
from employees
order by salary asc; -- same like previous

select 
	*
from employees
order by salary desc; -- use desc for descending order


-- order by department(it will sort in dictionary order)
select
	*
from employees
order by department desc;

-- reading limited records

-- Top 2 employees with highest earning

select
	*
from employees
order by salary desc
limit 2;


-- update 

update employees
set salary = 35000
where emp_id = 4;



-- update salary of finance department
update employees
set salary = 50000
where department = "Finance";

set sql_safe_updates = False;


update employees
set department = "IT", salary = 70000
where emp_id = 2;


-- whenever u use the update make sure u r using the where clause.
update employees
set salary = 40000;


-- Delete operations

delete from employees
where emp_id = 5;

delete from employees
where department = "IT";


-- to remove all the rows, but preserves the table structure

delete from employees;




-- alter : used to modify the structure of an exiting table.

-- change the data type of the column
alter table employees
modify salary double;


-- add the column
alter table employees 
add city varchar(20);

alter table employees
modify city varchar(20) default "not known";

-- rename the column
alter table employees
rename column city to location;


-- drop a column
alter table employees
drop column location;


-- rename the table
rename table employees to staff;

desc employees;
desc staff;



insert into staff(name,age,department,salary) values('Neha',25,"IT",65000.00);

select * from staff;

drop table staff; -- it will delete the entire table along with structure
truncate table staff; -- it will delete all the record of table but preserve the structure
delete from staff; -- behave like truncate if condition is not given , with condition it will choosen records
delete from staff where department = "Finance";



/*
1.Create a database named student_db.
2.Select the student_db database.
3.Create a table named students.
4.Add columns: student_id, name, age, course and marks.
5.Insert five student records.
6.Display all records.
7.Display only name and marks.
8.Retrieve students whose marks are greater than 80.
9.Retrieve students belonging to the Python course.
10.Display all students in descending order of marks.
11.Update the marks of a particular student.
12.Change the course of a student using their ID.
13.Delete a student whose age is below 18.
14.Add a new column named email.
15.Modify the data type of the name column.
16.Rename the course column to specialization.
17.Find students from a particular course with marks greater than 70.
18.Display the top three students based on marks.
19.Find all distinct courses.
20.Delete all records without deleting the table.

*/