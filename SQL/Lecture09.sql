-- CTE (Common table expressions)

/*
commom table expressions is an SQL feature that
allows us to create a temporary, named result set 
that can be referenced within a SQL query.
*/

-- Use of CTE

/*
- Writing complex SQL query
- Breaking large queries into smaller manageble steps.
- Performing calculations on aggregated data.
- Reusing intermediate query result
- Replace complicated nested subqueries
*/
use batch109;

select * from products;


-- display the products where the unit price greater than avg unit price.

select
	*
from products
where unit_price > 
	(select
		avg(unit_price)
	from products);


-- using CTE
with avg_salary as(
	select
		avg(unit_price) average
	from products
)
select
	*
from products
where unit_price > 
(select average from avg_salary);


-- select the avg value of given categories, 
-- it should greater than the avg of all categories.
with avg_category_price as(
	select
		category,
		avg(unit_price) average
	from products
	group by category
),
avg_all as(
	select
		avg(average) avg_ttl
	from avg_category_price
)
select
	*
from avg_category_price 
where average > (select avg_ttl from avg_all);


-- using subquery
select
	category,
	avg(unit_price) average
from products
group by category
having average > 
	(select avg(average)
	from
	(select
		category,
		avg(unit_price) average
	from products
	group by category)t);
    
    
    
-- if you are writing the mutiple CTE then, first one start with 'with' rest will start with their name only.


-- find records those belong to male and coming from furniture category.


with fact_customer as(

select 
	ft.order_id,
	ft.product_id,
    c.customer_id,
    c.gender,
    p.category,
    ft.net_amount,
    ft.quantity
from fact_table ft
inner join customers c
on ft.customer_id = c.customer_id

inner join products p
on ft.product_id = p.product_id
),

furniture_male as(
select 
	product_id
from fact_customer
where category = "Furniture"
and gender = "M")

select
	*
from fact_customer
where product_id in (select product_id from furniture_male);


-- CTE with Case statement

select * from products;

select min(unit_price) from products; -- 380
select max(unit_price) from products; -- 85360

-- categorize products based on their unit_price
with price_band as(
	select 
		product_name,
		unit_price,
		case 
			when unit_price >= 50000 Then "high"
			when unit_price >= 10000 Then "Medium"
			When unit_price >= 1000 Then "Low"
			Else "Lowest"
		END as product_price_band
	from products
)
select 
	product_price_band,
    round(avg(unit_price),3) average
from price_band
group by product_price_band
order by average desc;
		
      
-- CTE executes top-to-down
-- subquery executes bottom-to-up




-- Views

/*
A view in SQL is a virtual table created using a SQL Query. 
It does not store the actual data itself. Instead, is store the SQL query.
*/

select * from product_more_than_avg;

