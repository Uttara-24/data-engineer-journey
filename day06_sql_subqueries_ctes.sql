-- Subqueries
-- queries written inside another query
-- query within query 
-- used when you need to get a result from 1 query and use it inside another.
-- we use subquery to perform multi step transformation 

-- 4000.0000
select avg(price) from orders;

select * from orders where price > 4000.0000;

-- 1)
select * from orders where price > (select avg(price) from orders);

-- 2)
select 
	 * 
from 
(
 select * from orders where price > (select avg(price) from orders)
) as subquery_table -- in memory table created after execution of inner query
where
	cust_id = 401;
    
    


-- CTEs (Common Table Expressions)
-- alternative to subqueries
-- you can only treate CTEs as table
-- put it in from clause 

with cte_table as
(select * from orders where price > (select avg(price) from orders)
)
,
cte_table_2 as
(
	select * from cte_table
    where cust_id in (401,501)
)
select * from cte_table_2 where
	cust_id = 401;




