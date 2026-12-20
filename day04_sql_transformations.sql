-- TRANSFORMATION
-- 1. Numeric transformation 
select 
price * 0.90 as discount_price,
price + 10 as taxed_price,
price / 10 as fractioned_price,
round(price,1) as rounded_price
from 
orders;

-- 2. DATE transformation
alter table orders add column date date;

select * from orders;
set SQL_SAFE_UPDATES = 0;
update orders set date = date+5 where cust_id = 501;

select 
date, now() as 'current_timestamp', utc_date(), utc_time(), utc_timestamp()
from orders;	

select 
date,
year(date),
month(date),
day(date),
weekday(date),
dayname(date),
date(utc_timestamp()),
adddate(date,2), -- 2 means 2 days (to add 2 days)
subdate(date,2), -- 2 means 2 days (to substract 2 days)
datediff(date(utc_timestamp()), date) as total_days,
cast('2026-12-16' as datetime) -- type casting - converting string into date time
from orders;


-- formatting 
select date, date_format(date,"%W %M %e %Y") as converted_date
from orders;

-- Type casting
select 
	id,
	cast(id as char(100))
from 
	customers;
    
-- String functions
select 
	concat(firstname,' ',lastname) as full_name
from
	customers; -- this will not work just for example it is kept - give error as firstname & lastname is not present in the table
    
select 
	length(email) as email_size,
    lower(name),
    upper(name),
    substring(name,1,6),
    -- replace(email,'@','%')
    left(name,3), -- slicing in sql
    right(name,3),
    reverse(name),
    repeat(name,2)
from
	customers;
    
-- need to combiner 5 columns
select 
	concat_ws(' ', id, name, email)
from customers;

