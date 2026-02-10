/* 🟢 Basic JOIN Practice
1. List all cities with their country names.*/

select c.name, co.name from city c
inner join country co 
on c.CountryCode=co.code where c.name like 'd%'
limit 10;

-- 2. Show city name, district, and country name for all cities in Asia.
select c.name,c.district, co.name
from city c
inner join country co
on c.CountryCode=co.Code
where co.Continent='asia' limit 15;


-- 3. List all countries and their official languages.
select c.name, cl.language from country c 
inner join countrylanguage cl 
on c.code=cl.CountryCode
where cl.IsOfficial='T' limit 15;

-- 4 Display city names and their population along with the country population.
select c.name as city,c.population as 'city population',co.population as 'coountry population ' from city c
inner join country co 
on c.CountryCode=co.Code
limit 15;

-- 5. Find all cities in countries where English is an official language.
select c.name from city c 
inner join country co 
on c.CountryCode=co.Code
inner join countrylanguage cl
on cl.CountryCode=co.Code
where cl.Language='english';

/*🟡 Intermediate JOIN Practice
6. List country name and number of cities in each country.*/
select co.name, count(c.id) as 'total cities'
from country co
inner join city c
on co.Code=c.CountryCode
group by co.name;


-- 7. Show countries with more than 50 cities in the database.
select co.name, count(c.id) as 'total cities'
from country co
inner join city c
on co.Code= c.CountryCode
group by co.name
having count(c.id)>50;


-- 8. Find the total population of cities for each country.
select co.name, sum(c.population) 'total population'
from country co 
inner join city c 
on co.Code=c.CountryCode
group by co.name;

-- 9. List languages spoken in each country along with the country’s continent
select co.name, co.continent, cl.language from country co
inner join countrylanguage cl on
co.Code=cl.CountryCode;


-- 10. Show all cities in countries located in Europe with population > 1 million.
select c.name, c.population from city c 
inner join country co 
on c.CountryCode=co.Code
where co.continent='europe' and c.Population>1000000;


-- 11. Find countries where the capital city population is greater than 5 million. 
-- this is an example of a circular relationship
select * from country limit 3;
select co.name, c.name, c.population from country co
inner join city c on
co.capital = c.id
where c.Population>5000000;

-- 12. Display country name, language, and percentage spoken where percentage > 50%.
select co.name, cl.language, cl.Percentage
from country co
inner join countrylanguage cl 
on cl.CountryCode=co.Code
where cl.Percentage>50
limit 20;


-- 13. Find the top 5 most populated cities with their country and continent.
select c.name as city, co.name as country, co.continent, c.population
from city c 
inner join country co 
on c.CountryCode=co.Code 
order by c.population desc limit 5;


-- 14. List countries where the majority language is NOT official.
select co.name, cl.language, cl.percentage 
from country co 
inner join countrylanguage cl
on cl.CountryCode=co.Code
where cl.Percentage=(
select max(cl1.percentage)
from countrylanguage cl1
where cl.CountryCode=cl1.CountryCode)
and cl.IsOfficial='F';


-- 15. Show countries that have more than 3 official languages.
select co.name, count(cl.IsOfficial) as 'total official languages'
 from country co
inner join countrylanguage cl
on cl.CountryCode=co.Code
where cl.IsOfficial='T'        
group by co.name
having count(cl.IsOfficial)>3;


-- 16 Find the continent with the highest total city population.
select co.continent, sum(c.population) as 'total city population'
from country co 
inner join city c
on co.code=c.countrycode
group by co.Continent
order by sum(c.Population) desc limit 1;


-- 17. List countries where the capital city is also the largest city by population in that country.
select co.capital as 'city code', c.name, c.Population,co.name from country co
inner join city c 
on c.id=co.Capital
where c.Population=(
select max(c2.Population)
from city c2
where c2.CountryCode=co.Code
);


-- 18. Show the average city population per country.
select co.name, avg(c.Population) as 'average city population'
from country co 
inner join city c 
on co.Code=c.CountryCode
group by co.Code;


-- 19. Find countries where more than 50% of the population speaks a single language.
select co.name, cl.language, cl.Percentage
from country co 
inner join countrylanguage cl 
on cl.CountryCode=co.Code
where cl.Percentage>50;


	-- 20. List countries that have cities in more than 3 different districts.
	select co.name, count(distinct c.district) as "districts in country"
	from country co 
	inner join city c 
	on co.code=c.CountryCode
	group by co.Code
	having count(distinct c.District)>3;

