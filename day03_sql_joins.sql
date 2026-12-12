-- JOINS
CREATE DATABASE DATA_ENGINEER;
USE DATA_ENGINEER;

create table orders
(
   o_id INT,
   cust_id INT,
   price INT
);

INSERT INTO ORDERS
VALUES
(1,101,1000),
(2,201,2000),
(3,301,4000)
;

select * from orders;


CREATE TABLE CUSTOMERS
(
	id INT,
    name VARCHAR(100),
    email VARCHAR(100)
);

INSERT INTO customers
VALUES
(101,'kitty','aa'),
(201,'minho','bb'),
(301,'yuri','cc')
;

select * from customers;




-- INNER JOIN 
select * 
from orders o
INNER JOIN 
customers c
on o.cust_id = c.id;

update orders set cust_id = 501 where o_id = 3;
insert into orders values (3, 401, 8000);
insert into customers values (601,'lara','ee');
commit;
update customers set id = 501 where name = 'yuri';

-- LEFT JOIN 
	select * 
	from orders o
	LEFT JOIN 
	customers c
	on o.cust_id = c.id;
    
-- RIGHT JOIN
	select * 
	from orders o
	RIGHT JOIN 
	customers c
	on o.cust_id = c.id;
    
    
-- FULL JOIN (IN MYSQL FULL JOIN IS NOT SUPPORTED)
	select * 
	from orders o
	FULL JOIN 
	customers c
	on o.cust_id = c.id;
    
-- UNION 
select * 
	from orders o
	LEFT JOIN 
	customers c
	on o.cust_id = c.id
	UNION 
	select * 
	from orders o
	RIGHT JOIN 
	customers c
	on o.cust_id = c.id;