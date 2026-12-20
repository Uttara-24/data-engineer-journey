-- conditionals
-- case when statement

select
	*,
    case
    when price <= 1000 then 'affordable'
    when price <= 2000 then 'normal'
    else 'expensive'
    end as price_category
from 
	orders;
    
    
-- Window Functions
-- special functions that perform calculations across a set of rows but without collapsing them into a single o/p row (unlike aggregate)
-- they allow you to do things link ranking, running totals, moving avges, and comparisons between rows while still keeping all rows int he result.

select
	avg(price)
from 
	orders;
    
-- we want a separate column for avg values in front of price.alter
-- 1)
select 
	*,
    sum(price) over(order by price) -- order by used to sort data on the basis of price
from 
	orders; -- this is called running sum or running total
    
-- 2) Frames - Manipulating frames

select
	*,
    sum(price) over (order by date rows between unbounded preceding AND current row) -- previous row and current row (stop at current row)
from
	orders;
    
select
	*,
    sum(price) over (order by date rows between unbounded preceding AND unbounded following) -- previous row and forward row - total sum
from
	orders;
    
-- RANKING - row_number(), rank(), dense_rank()

/*         
row_number() - (doesn't care about value)
rank() - (care about value) (start counting - after calculating all records 
price  |  row_number()  |  rank()  |  dense_rank() 
 90    |     1          |    1     |    1
 90    |     2          |    1     |    1
 100   |     3          |    3     |    2
 */

 select 
	price,
    row_number() over(order by price) as 'row_number',
    rank() over(order by price) as 'rank',
    dense_rank() over(order by price) as 'dense_rank'
from
	orders;
    
    
 -- Partition by - 
 select * from orders;
  select 
	price, date,
    row_number() over(partition by date order by price) as 'row_number',
    rank() over(partition by date order by price) as 'rank',
    dense_rank() over(partition by date order by price) as 'dense_rank'
from
	orders;
    
-- it is giving 1 1 because all date or cust_id have unique records
-- ex like we are having category column having records like book, clothing, stationary - then it will partition it by category like
-- all books counted then for cloathing it starts counting with 1.
