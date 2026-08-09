USE northwind;

-- (TASK 1)
-- a) Selecting customers from specific countries - A WHERE clause using IN on a column.
select * from customers
where country in ('USA', 'UK', 'Germany');

-- b) Exclude customers from US and UK - A separate WHERE clause using NOT IN on the same column.
select * from customers
where country not in ('USA', 'UK');

-- c) Orders place during year 2023 - A BETWEEN query filtering a date (or numeric) column across a range. 
select * from orders
where orderdate between '2023-01-01' and '2023-12-31';

-- d) Sort by customer id ascending and freight descending - An ORDER BY query sorting by at least two columns, one ascending and one descending.
select orderid, customerid, freight from orders
order by customerid asc, freight desc;

-- e) Customer with no orders
select * 
from customers c
where not exists ( 
select 1 
from orders o
where o.customerid = c.customerid
);

-- f) Like query
select * from customers
where companyname like 'A%';

-- (TASK 3) Aggregate Functions - Total orders
select customerid, 
count(orderid) as totalorders,
avg(freight) as averagedreight
from orders
group by customerid
having count(orderid)>200;

-- (TASK 4) Inner Join and Left Join
-- Inner Join
select o.orderid, o.orderdate, c.companyname, c.country
from orders o
inner join customers c
on c.customerid = o.customerid;

-- Left Join
select c.customerid, c.companyname, o.orderid, o.orderdate
from customers c
left join orders o
on c.customerid = o.customerid;

-- (TASK 5) Validate referential integrity before analysis
-- a) a COUNT(DISTINCT ...) query (optionally combined with a join) as a starting sanity check
select count(distinct customerid) from orders;

-- b) a grouped child-count query (GROUP BY the parent key, COUNT(*) per group) to check whether any parent has more than one matching child row
select customerid, count(*) as totalorders
from orders
group by customerid;

-- c) an explicit orphan check — a query finding child rows whose foreign key has no matching parent 
-- (or parent rows with no matching child, whichever direction is meaningful for your schema).
select *
from orders o
left join customers c
on o.customerid = c.customerid
where c.customerid is null;

