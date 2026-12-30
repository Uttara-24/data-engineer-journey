-- VIEWS
select 
	subquery.*
from
 (select 
	*,
    row_number() over(partition by id order by id ) as dedup
from
	customers) subquery
where dedup = 1;

-- if you want to run this query 100 times then it will so much work
 
-- so to reduce time and effort we use views
-- views cannot hold data, it is just a query, which can be used to run somewhere in future

create view dedup_view as
select 
	subquery.*
from
 (select 
	*,
    row_number() over(partition by id order by id ) as dedup
from
	customers) subquery
where dedup = 1; 

-- the result of the query will be stored into that view
select * from dedup_view;


-- Stored procedures
/* predefined set of sql statements taht are stored in the database and can be executed (called) 
   whenever needed.
   think of it as a function in programming - you write the logic once and reuse it multiple times.
   
   -- you will think view is also doing the same think but no view is just holding the query it cannnot run ddl, dml commands cannot take parametes
   but stored procedure can do it
*/
DELIMITER //
create procedure first_procedure(in p_id int,in p_name char(100),in email char(100))
begin -- now write your stored query what you need to store
	insert into customers
    values(p_id, p_name, p_email);
end //
DELIMITER ; -- bu default delimiter is ; to change it for procedure we used //

select * from customers;
-- how call procedure with arguments
call data_engineer.first_procedure(10,'juliana','ff'); -- giving error as p_email is not a field

-- so first drop the procedure
drop procedure first_procedure;
-- recreate it with valid fields
DELIMITER //
create procedure first_procedure(in p_id int,in p_name char(100),in p_email char(100))
begin -- now write your stored query what you need to store
	insert into customers
    values(p_id, p_name, p_email);
end //
DELIMITER ;
call data_engineer.first_procedure(10,'juliana','ff');

-- Functions 
-- functions are basically transformation in sql
-- convert cateogory column into uppercase -- upper(category)
/*
predefined or user defined routines that perform operations on data and return a single value. 
they are very useful for manipulating data, performing calculations & simplifying queries.
*/
delimiter //
create function square_it(x int)
returns int
deterministic
begin 
	return x * x;
end//
delimiter ;	

-- charcteristics of functions - 
-- deterministic, not deterministic, contain sql, read sql, modifies sql data 

select price, square_it(price)
from orders;