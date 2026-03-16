use northwind;

-- Write a SQL query to find the supplier of each product.
select suppliername, productname
from suppliers as s
inner join products as p
on s.supplierid = p.supplierid;

-- Write a SQL query to find the category of each product.
select  categoryname, productname
from categories as c
inner join products as p
on c.categoryid = p.categoryid;

-- Write a SQL query to retrieve all products belonging to the Meat/Poultry category. 
select *
from categories
where categoryname = 'Meat/Poultry';

-- Write a SQL query to retrieve the Order ID, Order Date, Customer Name, and Employee Name for all orders. 
select orderid, orderdate, customername, firstname, lastname
from orders as o
inner join customers as c
on o.customerid = c.customerid
inner join employees as e
on o.employeeid = e.employeeid;

-- Write a SQL query to retrieve the Product Name, Category Name, and Supplier Name for all products. 
select productname, categoryname, suppliername
from products as p
inner join categories as c
on p.categoryid = c.categoryid
inner join suppliers as s
on p.supplierid = s.supplierid;

-- Write a SQL query to create a report for all the orders of 1996 and their customers. 
select *
from orders as o
inner join customers as c
on o.customerid = c.customerid
Where orderdate >= '1996-01-01' 
and orderdate < '1997-01-01';

-- Write a SQL query to retrieve all categories along with the number of products in each category. 
select categoryname, count(productname) as totalproducts
from categories as c
inner join products as p
on c.categoryid = p.categoryid
group by categoryname;

-- Write a SQL query to retrieve all products with their prices and the quantity ordered for each product. 
select productname, price, sum(quantity) as totalquantity
from products as p
inner join order_details as o
on p.productid = o.productid
group by productname, price;


