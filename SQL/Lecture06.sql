use batch109;

create table fact_table(
	order_id varchar(15),
    order_date date,
    ship_date date,
    customer_id int,
    product_id int,
    store_id int,
    employee_id int,
    quantity int,
    unit_price float,
    discount float,
    net_amount float,
    profit float,
    payment_mode varchar(20),
    order_status varchar(15),
    rating int

);



create table customers(
	customer_id int,
    customer_name varchar(30),
    gender varchar(2),
    age int,
    email text,
    city varchar(20),
    region varchar(10),
    segment varchar(15),
    signup_date date
);


create table employees(
	employee_id int,
    employee_name varchar(20),
    role varchar(15),
    store_id int,
    manager_id int,
    monthly_salary int,
    hire_date date
);

create table products(
	product_id int,
    product_name varchar(30),
    category varchar(20),
    sub_category varchar(15),
    brand varchar(15),
    unit_price float,
    unit_cost float
);


create table stores(
	store_id int,
    store_name varchar(30),
    city varchar(20), 
    region varchar(10),
    store_type varchar(10),
    opened_date date
);


select * from customers;
select * from employees;

select * from products;
select * from stores;



-- case statement

/*
CASE is SQL's version of if/else. It checks conditions from top to bottom
and returns the value for the first condition that is true.


*/



select * from fact_table;

select 
	order_id,
    payment_mode,
    case payment_mode
		when "UPI" THEN "Digital"
        WHEN "Net Banking" THEN "Digital"
        WHEN "Credit Card" THEN "Card"
        when "Debit Card" THEN "Card"
        ELSE "Cash"
	END as payment_type
from fact_table;



select 
	order_id,
    payment_mode,
    case 
		when payment_mode IN ("UPI","Net Banking") THEN "Digital"
        WHEN payment_mode LIKE "%Card" THEN "Card"
        ELSE "Cash"
	END as payment_type
from fact_table;


-- case statement with group by

select * from fact_table;


select
	CASE
		WHEN discount = 0 THEN "No Discount"
        WHEN discount <= 0.10 THEN "Low"
        WHEN discount <= 0.20 THEN "Medium"
        Else "High" 
	end as discount_band,
	count(*) orders,
    sum(net_amount) as revenue
from fact_table
group by discount_band
order by orders desc;
    
    
    
-- conditional aggregation

select
	s.region,
	sum(case when f.payment_mode in ("Net Banking","UPI") Then 1 else 0 end) as Digital,
    sum(case when f.payment_mode = "Cash" THEN 1 else 0 end) as Cash,
    sum(case when f.payment_mode like "%Card" THEN 1 else 0 end) as card
from fact_table f
inner join stores s
on f.store_id = s.store_id
group by s.region;

-- case statment with order by

-- UPI , Credit Card, Net Banking, Debit Card, Cash
select * from fact_table order by payment_mode;

select
	*
from fact_table
order by
	case payment_mode
		when "UPI" THEN 1
        when "Credit Card" THEN 2
        when "Net Banking" THEN 3
        when "Debit Card" THEN 4
        else 5
	end;





