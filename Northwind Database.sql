-- activate database
use northwind; 

-- select what to bring
-- from where to find

-- Bring all customers info
select *
from customers;

-- All products
select *
from products;

-- * means grab everything
SELECT *
fRom products;

select customername, city, country
from customers;

SELECT ProductID, ProductName
FROM Products;


SELECT productid, ProductName
from Products;

SELECT Country FROM Customers;

-- Name of different countries
SELECT DISTINCT Country
FROM Customers;

-- number of countries
select count(distinct country)
from customers;

-- Note: Count function returns number of rows.alter

select firstname, lastname, birthdate
from employees;

select customername, address, city
from customers;

select distinct city
from suppliers;

select count(distinct city)
from customers;

select *
from customers 
where country = "UK";

select *
from customers 
where country = 'UK';

SELECT * FROM Products
WHERE ProductID =1;

select *
from customers
where city = "London";

select productname, price
from products
where price>50;

select productname, price
from products
where price <= 5;

SELECT * FROM Orders
WHERE OrderDate > '1996-07-30';

select productname, price
from products
where price !=10;

select productname, price
from products
where price <>10;

select *
from customers
where city = "London";

select count(country)
from customers 
where country = "USA";

select *
from customers
where CustomerId >=15;

SELECT * FROM Customers
WHERE Country = 'Germany' AND City = 'Berlin';

SELECT * FROM Suppliers
WHERE Country = 'Japan' AND City = 'Tokyo';

SELECT * FROM Customers
WHERE City = 'Berlin' OR City = 'Stuttgart';

SELECT * FROM Customers
WHERE Country = 'Germany' OR Country = 'Spain';

-- Return customers from UK but not from London
select*
from customers
where country = "UK" and city != "London";

select*
from customers
where country = "UK" and not city = "London";

select *
from customers
where customername like 'a%';

select *
from customers
where customername like '%a';

select *
from customers
where customername like '%or%';

select *
from customers
where customername like '%food%';

select *
from customers
where customername like '_r%';

SELECT * FROM Customers
WHERE ContactName LIKE 'a%o';

SELECT * FROM Customers
WHERE CustomerName LIKE 'a__%';

select * from suppliers
where country Like '%land%';

select * from employees
where firstname like '_n%';

select *
from customers
where country= "UK" or country = "Germany" or country = "France";

select * 
from customers
where country in ("UK", "Germany", "France");

select * 
from customers
where country in (select country from suppliers);
-- This query return customers who are in the same country as suppliers.
-- SELECT country FROM suppliers name of country of suppliers.alter

select *
from products
where price >=5 and price <=10;

select *
from products
where price between 5 and 10;

select *
from products
where price not between 10 and 20;

select *
from products
where price between 10 and 20
and categoryid not in (1,2,3);

SELECT * FROM Products
WHERE ProductName BETWEEN 'Carnarvon Tigers' AND 'Mozzarella di Giovanni';

SELECT * FROM Products
WHERE ProductName BETWEEN 'Carnarvon Tigers' AND 'Mozzarella di Giovanni'
ORDER BY ProductName;

select *
from products
order by price;

select *
from customers
order by country desc;

select *
from products
order by price asc;

select country, customername
from customers
order by country, customername;

select country, customername
from customers
order by country, customername
limit 10;

SELECT * FROM Customers
LIMIT 3;

SELECT * FROM Customers
LIMIT 5,10;

SELECT * FROM Products
ORDER BY PRICE
LIMIT 5;

SELECT * FROM Customers
WHERE Country='Germany'
LIMIT 3;

select min(price)
from products;

select max(price)
from products;

select max(city)
from suppliers;

-- how many product categories are there?
select count(*)
from categories;

select avg(price)
from products;

select sum(quantity)
from order_details;

-- To find the customer with the latest OrderDate in the Orders table
select customerid, orderdate
from orders 
order by orderdate desc
limit 1;

-- To find the product with the highest price from the Products table
select productname, price
from products
order by price desc
limit 1;

-- To calculate the average quantity of products ordered in the OrderDetails table
select avg(quantity)
from order_details;

-- To calculate the total quantity of products ordered in the OrderDetails table
select sum(quantity)
from order_details;

-- Rename sum(quantity) to total_quantity
select sum(quantity) as total_quantity
from order_details;

SELECT CustomerID AS ID, CustomerName AS Customer
FROM Customers;

SELECT CustomerID AS Customer, ContactName AS Contact
FROM Customers;
 