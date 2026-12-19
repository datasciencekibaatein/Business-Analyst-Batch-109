use batch109;

-- A subquery is SQL query written inside another SQL Query.

-- also refer it as nested query.

-- Types of subquery 
-- 1. Single row, 2. Multi row subquery

-- 1. Single row Subquery

/*
A single row subquery returns only one row .
*/

select * from employees;


-- Find the employees whose salary is greater than the average salary of all employees.

select
	*
from employees
where monthly_salary > 
	(select
		avg(monthly_salary)
	from employees);
    
    


select 
	* 
from fact_table ft
inner join customers c
on ft.customer_id = c.customer_id

inner join products p
on ft.product_id = p.product_id;

-- Multiple row subqueries
-- which returns you, mutiple rows

-- find records those belong to male and coming from furniture category.


select 
	* 
from fact_table ft
inner join customers c
on ft.customer_id = c.customer_id

inner join products p
on ft.product_id = p.product_id
where ft.product_id in
	(select 
		product_id
	from products
	where category = "Furniture")
and c.gender = "M";




select 
	* 
from fact_table ft
inner join customers c
on ft.customer_id = c.customer_id

inner join products p
on ft.product_id = p.product_id
where ft.product_id not in
	(select 
		product_id
	from products
	where category = "Furniture")
and c.gender = "F";


-- ANY operator

/*
Any means that the condition should be TRUE for at one value returned by the subquery.
*/


-- Find the records of those employees, have salary greater than any Store Manager.

select * from employees
where monthly_salary > any(
	select monthly_salary from employees where role ="Sales Associate"
) and not role="Sales Associate";



select * from employees
where monthly_salary > all(
	select monthly_salary from employees where role ="Sales Associate"
) and not role="Sales Associate";
