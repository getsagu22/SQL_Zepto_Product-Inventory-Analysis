drop table if exists zepto;

create table zepto(
sku_id Serial primary Key,
Category varchar(120),
name varchar(150) not null,
mrp numeric(8,2),
discountPercent numeric (5,2),
availableQuantity integer,
discountedSellingPrice numeric(8,2),
weightInGms	integer,
outOfStock	boolean,
quantity integer
);

Select count(*) from zepto;
Select * from zepto
limit 10;

--null values
select * from zepto
where name is null
or
category is null
or
mrp is null
or
discountPercent is null
or
availableQuantity is null
or
discountedSellingPrice is null
or
weightInGms is null
or
outOfStock is null
or
quantity is null;


--different product categories
Select distinct category
from zepto
order by category;

--products in stock vs out of stock (Group by Function)
select outofstock, count(sku_id)
from zepto
Group by outofstock;

--Product names present multiple times
Select name, count(sku_id) as "no of sku"
from zepto
group by name
having count(sku_id) > 1
order by count(sku_id) desc;

--Data Cleaning 
-- Products with price =0 
Select * from zepto
where mrp = 0 or discountedsellingprice = 0;

Delete from zepto
where mrp = 0;

--convert paise to rupees
update zepto
set mrp = mrp/100.0,
discountedsellingprice = discountedsellingprice/100.0;

Select mrp, discountedsellingprice from zepto


--Q1. Find the top 10 best value products based on the discounted percentage.
Select distinct(name), mrp, discountpercent
from zepto
order by discountpercent desc
limit 10;


--Q2. What are the products with high MRP but out of stocks
Select distinct(name), mrp, outofstock
from zepto
where outofstock = true and mrp>300
order by mrp desc;

--Q3. Calculate estimated Revenue for each category
Select category,
sum(discountedsellingprice * availablequantity) as Total_Revenue
from zepto
group by category
order by total_revenue;

--Q4. Find products where MRP is greater then 500 and discount is less then 10%
Select name, mrp, discountpercent
from zepto
where mrp > 500 and discountpercent <10
order by mrp desc, discountpercent desc;

--Q5. Identify the top 5 categories offering the highest avg discount percentage
Select Category, round(avg(discountpercent),2) as avg_discount
from zepto
group by category
order by avg_discount desc
limit 5;

--Q6. Find the price per gram for products above 100g & sort by best value
Select Distinct name, weightingms, discountedsellingprice,
Round(discountedsellingprice/weightingms, 2) as price_per_gram
from zepto
where weightingms >=100
order by price_per_gram;

--Q7. Group the products into categories like low, medium & bulk
select distinct name, weightingms,
case when weightingms < 1000 then 'Low'
	when weightingms < 5000 then 'Medium'
	else 'Bulk'
	end as weight_category
from zepto;

--Q8. What is the total inventory weight per category
select category,
sum(weightingms * availableQuantity) as Total_weight
from zepto
group by category
order by total_weight;

select * from zepto
order by name asc

