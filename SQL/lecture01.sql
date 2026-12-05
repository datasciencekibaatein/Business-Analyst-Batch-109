/*
- create and delete database/table
- CRUD on table
- primary key, foreign key
- where, orderby , groupby , limit
- join
- case statment
- subquery
- CTE
- views
- window functions
- procedures, triggers, userdefined functions

*/




/*
SQL(Structured Query Language) is used to communicate with RELATIONAL DATABASE
(Relational Database: Database where we store data in form of tables.).

- create database and tables
- store data inside database
- retrieve data from database
- update existing records
- delete existing records
- manage and manipulate structured data.


What is database?
A database is an organized collection of data that can be stored, accessed, managed and modified.

What is table?
A table is a collection of related data organized into rows and columns. 

Row(Records): Represents one entity, eg, employee
Column(Field): Represents an attribute.
Primary Key: Uniquely identifies each record.
Data type: Defines what kind of data a column can store.

-- sample data
emp_id(int),name(varchar),phone(text),salary(decimal)
001,rohan sharma,34543,50000.0
002,krish,45233,45000.0
003,rohan sharma,34534,35000.0



orders(oid,serial_number,...)
products(serial_number,...)


student(name,class,mob,...)
reg(name,class,mob,...)

krish,12,3434
rohan,11,3434



DBMS(Database management System)
RDBMS(Relational Database management System)
- MySQL, PostgreSQL, Oracle database, Microsoft SQL Server, SQLlite

How SQL Works

- User writes the query
- Mysql receives the query
- Mysql processes and executes the query(understand the query, and interact with database)
- MySQL returns the results


Types of SQL commands

DDL
- data definition language
- used to define database structure
- CREATE, ALTER, DROP, TRUNCATE

DML
- data manipulation language
- used to insert, update and delete the data
- insert, update, delete

DQL
- Data query language
- used to retrieve data from database
- select

DCL
- Data control language
- used to manage permissinons 
- grant, revoke

TCL
- Transaction control language
- used to manage transactions
- commit, rollback, savepoint



SQL IS NOT CASE SENSITIVE.
*/


-- command to create database

create database batch109;

create database if not exists asix;

-- command to display database

show databases;

-- before creating table or performing operations we need to select the database first.
use batch109;

-- delete database
drop database batch109;

drop database if exists batch109;



-- 

create database batch109;

use batch109;


CREATE TABLE employee(
	emp_id int,
    name varchar(20),
    age int,
    salary decimal(10,2)
);



insert into employee values(1,"Rohan",26,34000),(2,"Krish",28,45000);


-- read the data from table

select * from employee;



