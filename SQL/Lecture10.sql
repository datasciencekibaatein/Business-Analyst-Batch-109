-- What is Window Functions ?
/*
A Window function performs a calculation across a
set of related rows while preserving individual
rows in the output

*/

use batch109;


select * from products;


select 
	category,
	avg(unit_price) 
from products
group by category;


select 
	*,
    avg(unit_price) over() as avg_price
from products;


-- over() : Defines the window over which calculaiton happens.


-- Partion by: It used with windows and work like group by.


select
	*,
    avg(unit_price) over(partition by category) avg_price
from products;

-- order by

/*
Order by inside over() determines the sequence
in which rows are processed
*/

-- cumulative Unit price in ascending order

select
	*,
    sum(unit_price) over(order by unit_price) as running_ttl
from products;

-- Aggregate Window functions
-- sum(), avg(), count(), min(), max()

select
	*,
    min(unit_price) over(partition by category) min_unit_price
from products;

-- Ranking function
/*
row_number()
rank()
dense_rank()
ntile
*/
-- row number

select
	*,
    row_number() over(order by unit_price) as row_numberr
from products;

create table dummy(
	product varchar(5),
    price int
);

insert into dummy values
('a',20),
('b',30),
('c',40),
('d',40),
('e',50),
('f',60),
('g',60),
('h',60),
('i',70);

select
	*,
    row_number() over(order by price desc) rn
from dummy;

-- rank
select
	*,
    rank() over(order by price) rnk
from dummy;

-- dense_rank

select
	*,
    rank() over(order by price) rnk,
    dense_rank() over(order by price) drnk
from dummy;


select
	*,
    dense_rank() over(partition by category order by unit_price desc) ctor
from products;
-- Value function
/*
first_value
last_value
lead
lag
*/

select
	*,
    lead(price) over() lead_value,
    lag(price) over() lag_value,
    first_value(price) over() fst_value,
    last_value(price) over(rows between unbounded preceding and unbounded following) lst_val
from dummy;



select 
order_date,
payment_mode,
net_amount,
lead(net_amount) over(partition by payment_mode order by order_date) lead_value
from fact_table;




