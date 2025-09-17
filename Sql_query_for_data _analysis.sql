--sql RetailSales Analysis - p1
CREATE DATABASE sql_project_p2

--CREATE TABLE
CREATE TABLE retail_sales
(
transactions_id INT PRIMARY KEY,
sale_date DATE,
sale_time TIME,
customer_id	INT,
gender VARCHAR(10),
age	int,
category VARCHAR (15),	
quantiy	INT,
price_per_unit	FLOAT,
cogs FLOAT,	
total_sale FLOAT
);

SELECT * FROM retail_sales
LIMIT 10;

SELECT COUNT(*) FROM retail_sales
LIMIT 10;

SELECT * FROM retail_sales
WHERE transactions_id IS NULL;

SELECT * FROM retail_sales
WHERE 
		sale_time IS NULL
		OR
		customer_id	 IS NULL
		OR
		gender  IS NULL
		OR
		age IS NULL
		OR
		category IS NULL
		OR
		quantiy	IS NULL
		OR
		price_per_unit IS NULL
		OR
		cogs IS NULL
		OR
		total_sale IS NULL;

DELETE FROM retail_sales
WHERE 
		sale_time IS NULL
		OR
		customer_id	 IS NULL
		OR
		gender  IS NULL
		OR
		age IS NULL
		OR
		category IS NULL
		OR
		quantiy	IS NULL
		OR
		price_per_unit IS NULL
		OR
		cogs IS NULL
		OR
		total_sale IS NULL;

--DATA EXPLORATION
--How many sales we have ?

SELECT Count(*) as Total From retail_sales;

--How many customers we have ?
SELECT COUNT (customer_id) From retail_sales;

--How many unique customers we have?

SELECT COUNT(DISTINCT customer_id) as total_sales FROM retail_sales;

--How many unique Category we have?
SELECT COUNT(DISTINCT category) as total_sales FROM retail_sales;

--Show distinct category name
SELECT DISTINCT category as total_sales FROM retail_sales;

--DATA ANALYSIS AND BUSINESS KEY PROBLEM


select * FROM retail_sales;
--Q1.) Write asql query to retrive all colunms for sales made on '2022-11-05'

SELECT * From retail_sales
WHERE sale_date = '2022-11-05';

--Q.2) Write a SQL query to retrive all transaction where the category is clothing 
--and the quantity sold is more than 10 in the month of nov 2022

SELECT 
    * FROM retail_sales
WHERE category = 'Clothing'
     AND
	 To_CHAR(sale_date, 'YYYY-MM') ='2022-11'
     AND 
	 quantiy >=4;

	 
select * FROM retail_sales;

--Q3.) Write a sql query to calculate total  sales (total sale) for each category.
SELECT 
      category,
	  SUM(total_sale) as net_sale,
	  COUNT(*) as total_order
FROM retail_sales
GROUP BY 1;

--Q4.) Write a sql query to find the average age of customers who purchased items from 'Beauty' category

SELECT ROUND(AVG(age),2) as avg_age FROM retail_sales
WHERE category ='Beauty';

--Q5.) Write a sql query to find all transaction where the total sale is greater than 1000

SELECT * FROM retail_sales 
WHERE total_sale > 1000;

--Q6.) Write a sql query to find the total number of transaction (transaction_id) made by each gender
-----  in each category
SELECT 
  category,
  gender,
  COUNT(*) as total_trans
  FROM retail_sales
  GROUP BY 
       category,
	   gender
 ORDER BY 1;

--Q7.) Write a sql query to calculate average sale for each month.Find out best selling month in each year


SELECT year,month,total_sale FROM
(SELECT
      EXTRACT(YEAR FROM sale_date) as year,
	  EXTRACT (MONTH FROM sale_date)as month,
	  AVG(total_sale) as total_sale,
	  RANK() OVER (PARTITION BY EXTRACT(YEAR FROM sale_date)ORDER BY AVG(total_sale) DESC) as rank
FROM retail_sales
GROUP BY 1,2) as t1
WHERE rank = 1;

--Q8.) Write a sql query to find the top 5 customers based on the highest total sales

SELECT customer_id,
       SUM(total_sale)as total_sale
	   FROM retail_sales
GROUP BY 1
order by 2 DESC
LIMIT 5

--Q9.) Write a sql query to find the number of unique customers who purchaesd items from each category

SELECT COUNT(DISTINCT customer_id) as unique_id,
       category
	   FROM retail_sales
	   GROUP BY 2
       
--Q10.) Write a sql query to create each shift and number of orders ( Example morning <=12,afternoon etween 12 and 17,evening > 17)
WITH hourly_sale
AS
(SELECT *, 
	CASE
	WHEN EXTRACT(HOUR From sale_time) < 12 THEN 'Morning'
	WHEN Extract(HOUR From sale_time)  BETWEEN 12 and 17 THEN 'Afternoon'
	ELSE 'Evening'
	END as shift
FROM retail_sales 
)

SELECT
       shift,
      COUNT(*) as total_order
      FROM hourly_sale
      GROUP BY shift