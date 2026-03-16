use world;

select *
from city;

select *
from country;

select *
from countrylanguage;

-- 1. Count Cities in USA
select count(*) as "Number of Cities in USA"
from city
where countrycode = "USA";

select co.Name, count(id) as NumberofCity
from city ci
join country co
on ci.countrycode = co.code
where countrycode = 'USA'
group by co.Name;

-- 2. Country with Highest Life Expectancy
select name as "Country Name", LifeExpectancy as "Highest Life Expectancy"
from country
order by lifeexpectancy desc
limit 1;

-- 3. New Year Promotion: Featuring Cities with "New"
select name as CityName
from city
where name like '%New%';

-- 4. Display Columns with Limit (First 10 Rows) - The most populous cities in the world
select name as "City Name", Population
from city
order by population desc
limit 10;

-- 5. Cities with Population Larger than 2,000,000
select name as "City Name", Population
from city
where population > 2000000;

-- 6. Cities Beginning with 'Be' Prefix
select name as "City Name"
from city
where name like 'Be%';

-- 7. Cities with Population Between 500,000-1,000,000
select name as "City Name", District, Population
from city
where population between 500000 and 1000000;

-- 8. Display Cities Sorted by Name in Ascending Order
select name as "City Name"
from city
order by name asc;

-- 9. Most Populated City
select name as "City Name", Population as "Highest Population"
from city
order by population desc
limit 1;

-- 10. City Name Frequency Analysis: Supporting Geography Education
select distinct(name) as "City Name", count(name) as Occurances
from city
group by name
order by occurances desc;

-- 11. City with the Lowest Population
select name as "City with Lowest Population", Population
from city
order by population asc
limit 1;

-- 12. Country with Largest Population
select name as "Country Name", Population 
from country
order by population desc;

-- 13. Capital of Spain
select *
from city
where ID = (select capital from country where name = "spain");
select ci.name
from country as co
join city as ci
on co.code = ci.countrycode
where co.name = "spain" and ci.id = 653;

select co.name as Country, ci.name as CapitalCity
from country as co
join city as ci
on co.capital = ci.id
where co.name = 'Spain';

-- 14. Cities in Europe
select ci.name as "City Name", co.continent as Continent
from city as ci
join country as co
on ci.countrycode = co.code
where continent = 'Europe';

-- 15. Average Population by Country
select co.name as Country, avg(ci.population) as "Average Population"
from country as co
join city as ci
on co.code = ci.countrycode
group by co.name
order by avg(ci.population) desc;

-- 16. Capital Cities Population Comparison
select name as "Country with Low Population Density", Population, SurfaceArea, 
(Population / SurfaceArea) as PopulationDensity
from country
where (Population / SurfaceArea) > 0
order by PopulationDensity asc;

select co.name as Country, ci.name as "Capital City", ci.population as "City Populution"
from country as co
join city as ci
on co.capital = ci.id;

-- 17. Countries with Low Population Density
select name as Country, Population
from country
order by population asc;

-- 18. Display Columns with Limit (Rows 31-40)
select *
from city
order by population desc
limit 10 offset 30;

select name as City, Population
from city
order by population desc
limit 30, 10;

-- 19. Cities with High GDP per Capita
SELECT c.Name AS City, c.Population, co.GNP, (co.GNP / c.Population) AS "GDP per Capita" 
FROM city c 
INNER JOIN country co ON c.CountryCode = co.Code 
WHERE co.GNP IS NOT NULL 
AND c.Population IS NOT NULL 
AND c.Population > 0 
AND co.GNP / c.Population > (SELECT AVG(co.GNP / c.Population) FROM city c 
INNER JOIN country co ON c.CountryCode = co.Code 
WHERE co.GNP IS NOT NULL AND c.Population IS NOT NULL AND c.Population > 0); 




































