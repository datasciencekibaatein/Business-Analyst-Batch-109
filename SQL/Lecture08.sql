-- Types of subqueries based on their locations

-- Subquery inside where clause

use batch109;


select 
	* 
from employees 
where 
	monthly_salary > 
    (select 
		avg(monthly_salary) 
    from employees);
    
    
-- subquery inside from clause


select * from products;

-- select the brands those avg value is greater than avg of them.
	
select 
	t.brand,
    t.avg_price
from 
    (select 
		brand,
		round(avg(unit_price),3) avg_price
	from products
	group by brand)t
where t.avg_price > (
select avg(avg_price) avg_ttl
from (
select 
	brand,
round(avg(unit_price),3) avg_price
from products
group by brand)t) ;




select 
	brand,
	round(avg(unit_price),3) avg_price
from products
group by brand
having avg_price > (
select 
	avg(avg_price) avg_ttl
from
(select 
	brand,
	round(avg(unit_price),3) avg_price
from products
group by brand)t);




-- subquery inside select clause


-- display the record of products, along with unit price and overall avg value.

select 
	product_name,
    unit_price,
    (select avg(unit_price) from products) avg_product_price,
    abs(unit_price - (select avg(unit_price) from products)) diff
from products;


-- correlated subquery

-- when inner query depends on outer query.

/*
display the employees their salary should be 
greater than the avg salary.
*/

/*
display the employees their salary should
be greater than the avg salary of their department.
*/

select 
	* 
from employees e1
where 
	monthly_salary > 
	(select 
		avg(monthly_salary) 
	from 
    employees e2
    where e1.role = e2.role);
    
select role,avg(monthly_salary) from employees group by role;

-- store manager 74057.6000
-- sales associate 31759.7200


select * from products;


/*
Find the categories whose total cost is greater than
the average of categories total cost
*/


select
	category,
    sum(unit_cost) total_cost
from products
group by category
having total_cost >
	(select 
		avg(total_cost) avg_ttl
	from
		(select 
			category,
			sum(unit_cost) total_cost
		from products
		group by category)t);


select * from fact_table;
select * from stores;
-- display the employee's id their store should be in Delhi Central.

select 
    distinct(e.employee_name)
from fact_table ft
inner join stores s
on s.store_id = ft.store_id
inner join employees e
on e.employee_id = ft.employee_id
where s.store_name = "Delhi Central";



select
	employee_name
from employees
where employee_id 
in(
	select 
		employee_id
	from 
	fact_table
	where store_id in
		(select
			store_id
		from stores
		where store_name = "Delhi Central"));

