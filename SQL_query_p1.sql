-- Create Table
drop table if exists retail_sales;
CREATE TABLE retail_sales
(
    transactions_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(15),
    age INT,
    category VARCHAR(15),
    quantity INT,
    price_per_unit FLOAT,
    cogs FLOAT,
    total_sale FLOAT
);


select * from retail_sales;


-- Data Cleaning
select * from retail_sales
where transactions_id is null

select * from retail_sales
where sale_date is null

select * from retail_sales
where 
	sale_date is null
	or transactions_id is null
	or sale_time is null
	or gender is null
	or category is null
	or quantity is null
	or cogs is null
	or total_sale is null



--
delete from retail_sales
where 
	sale_date is null
	or transactions_id is null
	or sale_time is null
	or gender is null
	or category is null
	or quantity is null
	or cogs is null
	or total_sale is null



-- Data Exploration

-- How many sales we have?
SELECT 
	count(*) as total_sale 
from retail_sales


-- How many unique customers we have?
SELECT 
	count(distinct customer_id) as  count_of_customers
from retail_sales


-- How many unique category we have?
select 
	distinct category as no_of_category
from retail_sales


-- Data Analysis & Buissness key problems




-- Q1. Write a SQL query to retrieve all columns for sales made on '2022-11-05'.
select * from retail_sales
where sale_date = '2022-11-05';

-- Q2. Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 3 in the month of November 2022.
select * from retail_sales
where category ='Clothing' 
	and quantity > 3
	and to_char(sale_date, 'yyyy-mm') ='2022-11'


-- Q3. Write a SQL query to calculate the total sales (total_sale) for each category.
select
	category,
	sum(total_sale) as total_sale
from retail_sales
group by category;

-- Q4. Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
select
	Round(avg(age), 2) as avg_age
from retail_sales
where category ='Beauty';
	

-- Q5. Write a SQL query to find all transactions where total_sale is greater than 1000.
select * from retail_sales
where total_sale > 1000;

-- Q6. Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
select 
	category,
	gender,
	count(transactions_id) as number_of_transactions 
from retail_sales
group by category,gender
order by 1


-- Q7. Write a SQL query to calculate the average sale for each month. Find out the best-selling month in each year.
select
	year,
	month,
	avg_sale
from (
	select
		extract(year from sale_date) as year,
		extract(month from sale_date) as month,
		ROUND(AVG(total_sale)::NUMERIC, 2) AS avg_sale,
		rank() over(partition by extract(year from sale_date) order by avg(total_sale) desc) as rank
	from retail_sales
	group by 1,2
) as t1
where rank =1


-- Q8. Write a SQL query to find the top 5 customers based on the highest total sales.

select 
	customer_id,
	total_total_sale
from (
	select 
 		customer_id,
 		sum(total_sale) as total_total_sale,
 		row_number() over (order by sum(total_sale) desc) as rnk
	from retail_sales
	group by customer_id
) ranked_customers
where rnk <= 5;



-- Q9. Write a SQL query to find the number of unique customers who purchased items from each category.
SELECT
    category,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales
GROUP BY category
ORDER BY unique_customers DESC;



-- Q10. Write a SQL query to create each shift and calculate the number of orders. 
-- Morning: Sale time <= 12
-- Afternoon: Sale time > 12 AND <= 17
-- Evening: Sale time > 17

select 
	CASE 
		WHEN sale_time <= '12:00:00' THEN 'Morning' 
		WHEN sale_time > '12:00:00' AND sale_time <= '17:00:00' THEN 'Afternoon'
		ELSE 'Evening'
	END as shift,
	COUNT(*) AS total_orders
from retail_sales
group by shift
order by total_orders desc;

-- End of Project