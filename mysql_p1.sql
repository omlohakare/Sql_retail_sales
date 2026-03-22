----------- creating database ---------------
create database sql_p1;
use sql_p1;
-------------- creating table ---------------------
create table retail_sale(
		transactions_id	int,
        sale_date	date,
        sale_time	time,
        customer_id	int,
        gender	varchar(10),
        age	int,
        category varchar(15),
        quantiy	int,
        price_per_unit float,	
        cogs	float,
        total_sale float );
        
        select*from retail_sale;
        select count(*) from retail_sale ;
select*from retail_sale where transactions_id is null
	or
        sale_date is null
        or
        sale_time	is null
        or
        customer_id	is null
        or
        gender	is null
        or
        age	is null
        or
        category is null
        or
        quantiy is null
        or
        price_per_unit is null
        or
        cogs	is null
        or
        total_sale is null;
        
-- Data Exploration --- 
-- how many sales we have?
select count(*) as total_sales from retail_sale;

-- how many unique customer we have?
select distinct customer_id from retail_sale;
select count(distinct customer_id) from retail_sale;

select distinct category from retail_sale;


-- Data analysis & Business Key Problems and Answers -------------------------------------------
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
select *from retail_sale where sale_date = '2022-11-05';


-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in
-- the month of Nov-2022
select * from retail_sale where category='Clothing' and date_format(sale_date,'%Y-%m')='2022-11' and quantiy >= 4;

-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
select category, sum(total_sale) as total_sale, count(*) as total_orders from retail_sale group by category;

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
select avg(age) as Average_age from retail_sale where category='Beauty' ;

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
select * from retail_sale where total_sale>1000;

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
select category ,gender , count(transactions_id)  as total_number from retail_sale group by category,gender  order by category;

-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
select years,months,avg_sale from (
select year(sale_date) as years, monthname(sale_date) as months ,avg(total_sale) as avg_sale ,
RANK() OVER(PARTITION BY year(sale_date) ORDER BY AVG(total_sale) DESC) as ranks
from retail_sale 
group by years, months ) as t1
where ranks=1;
-- order by years,avg_sale desc;

-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales
 select customer_id, sum(total_sale) as total_sales from retail_sale group by customer_id order by total_sales desc limit 5;
 
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
select category,count(distinct customer_id)from retail_sale group by category;

-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <= 12, Afternoon Between 12 & 17, Evening >17)
WITH hourly_sale
AS(
SELECT *,
CASE
WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
ELSE 'Evening'
END as shift
FROM retail_sale)
SELECT shift, COUNT(*) as total_orders
FROM hourly_sale
GROUP BY shift

-- End of Project----------