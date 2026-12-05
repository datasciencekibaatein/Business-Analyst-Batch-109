-- Primary key & Foreign Key

use batch109;


/*
A Primary key is a column (or combination of columns) that uniquely identifies each record in a table.

Rules of Primary key:
- Primary key must contain unique values.
- It can't contain NULL value.
- A table can have only one Primary key.
- It consists of single or multiple columns(composite primary key).


A Foreign key is column (or combination of columns) in one table that references a primary key
or another eligible unique key in another table.


*/

create table employees(
	emp_id int primary key,
    name varchar(20),
    age int,
    salary float,
    dept_id int,
    foreign key (dept_id)
    references department(dept_id)
);

insert into employees values
(1,"Rohit",25,34000,102),
(2,"Neha",22,28000,101),
(3,"Krish",26,35000,103),
(4,"Vaibhav",24,40000,104),
(5,"Mohit",30,50000,101),
(6,"Amit",27,42000,103);




create table department(
	dept_id int primary key,
    dept_name varchar(20),
    projects int,
    deadline date
);

insert into department values
(101,"Finance",10,"2026-12-12"),
(102,"IT",5,"2026-11-30"),
(103,"HR",12,"2026-11-25"),
(104,"Sales",20,"2026-12-20");


-- Referential Integrity

/*
Referential Integrity ensures that relationships between table remain valid.

We can not delete a parent record if doing so would violate the foreign key 
relationship, unless an appropriate action is configured.
*/

-- ON delete and ON update

/*
What happens to child records when the referenced parent record is deleted of updated.

Action

CASCADE -> Automatically deletes or updates related child records.
SETNULL -> Sets the foreign key value to null.
RESTRICT -> Prevents deletion or update when related record exist.
NO ACTION -> Similar to restrict in MYSQL
*/


alter table employees
drop foreign key employees_ibfk_1;


alter table employees
add constraint fk_department 
foreign key (dept_id)
references department(dept_id)
on delete cascade;



select * from employees;



delete from department where dept_id=102;



-- set Null

alter table employees
drop foreign key fk_department;

alter table employees
add constraint fk_department
foreign key (dept_id)
references department(dept_id)
on delete set null;

select * from employees;

delete from department where dept_id = 101;


-- Composite key primary key

create table student(
	std_id int ,
    course_id int ,
    enrole_date date ,
    primary key(std_id,course_id)
    );
    

desc student;

desc employees;