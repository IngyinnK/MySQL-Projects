use northwind;

select *
from customers;

select customername, city
from customers;

select distinct(city)
from customers;

select *
from products
where price > 50;

select *
from customers
where country in ("USA","UK");

select *
from orders
order by orderdate desc;

select *
from products
where price between 20 and 50
order by price desc;

select *
from customers
where country = "USA" and City in ("Portland", "Kirkland")
order by customername asc;

select *
from customers
where country = "UK" or City = "London"
order by customername desc;

select *
from products
where categoryid in (1,2)
order by productname asc;