
-- find the products costing more than average product price

select productid, productname,category,price
from products
where price>(select avg(price) from products);

-- find the customers who placed the order first
select customerid,customername
from customers
where customerid=(select customerid from orders
where orderdate=(select min(orderdate) from orders));

-- find the most expensive product
select productid,productname,category,price
from products
where price=(select max(price) from products);

-- find customers who ordered the laptop

select customerid,customername,city
from customers
where customerid in (select customerid 
					from orders
					where productid in (
										select productid
                                        from products 
                                        where productname='laptop'));
                                        
-- find products cheaper than the phone
select productid,productname,price
from products 
where price <(select price
			  from products
			  where productname='phone');
              
-- find customers who purchased Electronics products

select customerid,customername
from customers
where customerid in (select customerid
					 from orders
                     where productid in (select productid
										 from products
                                         where category='electronics'));
                                         
-- find customers with more than one order
select customerid,customername
from customers
where customerid in (select customerid
					 from orders
                     group by customerid
                     having count(orderid)>1);
-- find the customers who are having gold membership who have placed orders
select customerid,customername,membership
from customers
where membership='gold' and customerid in (select customerid
					 from orders);

