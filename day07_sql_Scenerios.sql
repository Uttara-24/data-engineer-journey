-- REAL TIME SCENERIOS

select * from orders;
-- SCENE 1) ---->  Find the nth value
select 
	*
from 
(select 
	*,
    dense_rank() over(order by price) as ranking
from 
	orders
)
where
	o_id = 3; -- will give error as every deived table must have its own alias

-- resolution

select 
	subquery.*
from 
(select 
	*,
    dense_rank() over(order by price) as ranking
from 
	orders
) subquery
where
	o_id = 3;

-- to find nth value divided into category
/*
 dense_rank() over(partition by category order by price) as ranking
 
 rest code same
 */
 
 -- SCENE 2) ---> Removing Duplicates - dedup or deduplication
 select * from customers;
 
 insert into customers values(601,'lara','ee');
 select 
	subquery.*
from
 (select 
	*,
    row_number() over(partition by id order by id ) as dedup
from
	customers) subquery
where dedup = 1;

-- SCENE 3) ---> LAG & LEAD - preceding value and following value
create table weather
(id int, temp float);

insert into weather values(1, 10), (2, 20), (3, 9), (4, 15), (5, 20), (6, 15), (7,12);

select * from weather;
-- LAG - previous
-- LEAD - FUTURE

select 
	*,
    LAG(temp,1,0) over(order by id asc) as prev_day_temp,
    LEAD(temp,1,0) over(order by id asc) as future_day_temp
from
	weather; -- if we don't use 0 in lag(temp,1,0) and lead by default it will display null
    
    