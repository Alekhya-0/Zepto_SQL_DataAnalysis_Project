drop table if exists zepto;

create table zepto(
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availableQuantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
);


--sample--
select * from zepto
limit 10;
--unique products--
select distinct category from zepto;
--total rows--
select count(*) from zepto;


--outofstock--
select outofstock,count(*)
from zepto
group by outofstock;

--product names present mul times--
select name,count(*) as "number of sku's" from zepto
group by name
having count(sku_id)>1
order by count(sku_id)desc;

--product names once once--
select name,count(*) as "number of sku's" from zepto
group by name
having count(sku_id)<1;


--products with price 0--
select name ,mrp  
from zepto
where mrp=0 or discountedSellingPrice=0;

select * from zepto 
where name='Cherry Blossom Liquid Shoe Polish Neutral ';

--deleting the row with zero mro--
delete  from zepto where name='Cherry Blossom Liquid Shoe Polish Neutral ';

--converting the paisa into rupees--
update zepto
set mrp=mrp/100.0,
discountedSellingPrice=discountedSellingPrice/100.0;


--Q1.Find the top 10 best -value products based on the discounted percentage
select distinct name,mrp,discountpercent from zepto order by  discountpercent desc limit 10;

--Q2.What are the products with high mrp but outofstock--
select distinct name,mrp
from zepto
where  outofstock='true' and mrp>300
order by mrp  desc;

--calculate the total revenue for each category--
select category, sum(discountedsellingprice*availableQuantity) as totalrevenue
from zepto
group by category
order by totalrevenue ; 

--find all the products where mrp is greater then rs:500 and discount is less than 10%--
select name ,mrp, discountpercent 
from zepto
where mrp>500.00 and discountpercent<10.00
order by mrp desc,discountpercent desc;

--Identify the top 5 category offering  the highest average discount percentage

select category,round(avg(discountpercent),2)
from zepto
group by category
order by avg(discountpercent)  desc limit 5;

--Find the price per  gram for products above 100g and sort by best_value.--
select distinct  name,weightingms as grams, discountedsellingprice,ROUND(discountedsellingprice/weightingms,2) as price_per_gram
from zepto
where weightingms>=100
order by price_per_gram;


--group the products into categories like low ,medium,bulk.
select distinct name,weightingms,
case when weightingms<100 then 'low'
     when weightingms<5000 then 'medium'
	 else 'bulk'
	 end as weight_category
from zepto;

--what is the total inventory weight per category
select category,
sum(weightingms*availablequantity) as total_weight 
from zepto
group by category
order by total_weight;