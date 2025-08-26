-- SQL Retail Sales Analysis - P1

-- Create TABLE
DROP TABLE IF EXISTS retail_sales;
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


SELECT * FROM retail_sales
LIMIT 10;

SELECT 
	COUNT(*)
FROM retail_sales;


-- NULL VALUES --
SELECT * FROM retail_sales
WHERE 
	transactions_id IS NULL
	OR
	sale_date IS NULL
	OR
	sale_time IS NULL
	OR
	gender IS NULL
	OR 
	category IS NULL
	OR 
	quantity IS NULL
	OR 
	price_per_unit IS NULL
	OR 
	cogs IS NULL
	OR
	total_sale IS NULL;

-- DELETE NULL VALUES --
DELETE FROM retail_sales
WHERE 
	transactions_id IS NULL
	OR
	sale_date IS NULL
	OR
	sale_time IS NULL
	OR
	gender IS NULL
	OR 
	category IS NULL
	OR 
	quantity IS NULL
	OR 
	price_per_unit IS NULL
	OR 
	cogs IS NULL
	OR
	total_sale IS NULL;

-- Data Exploration -- 

-- How many sales 
SELECT COUNT(*) as total_sale FROM retail_sales

-- How many unique customers
SELECT COUNT(DISTINCT(customer_id)) AS total_customer FROM retail_sales

-- How many categories
SELECT DISTINCT(category) FROM retail_sales


-- Data Analysis --

-- sales made on '2022-11-05'
SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05'

-- all transactions where the category is 'Clothing' and the quantity sold is more than 3 in the month of Nov-2022:
SELECT
	*
FROM retail_sales
WHERE 
	category = 'Clothing' 
	AND
	TO_CHAR(sale_date, 'YYYY-MM') = '2022-11'
	AND
	quantity >= 3


-- total sales (total_sale) for each category.:

SELECT
	category,
	SUM(total_sale) as net_sale,
	COUNT(*) AS total_orders
FROM retail_sales
GROUP BY 1

-- average age of customers who purchased items from the 'Beauty' category.:
SELECT
	ROUND(AVG(age), 2) AS avg_age
FROM retail_sales
WHERE category = 'Beauty'

-- all transactions where the total_sale is greater than 1000.:
SELECT 
	*
FROM retail_sales
WHERE total_sale > 1000

-- total number of transactions (transaction_id) made by each gender in each category.:
SELECT
	category,
	gender,
	COUNT(*) AS total_transaction
FROM retail_sales
GROUP BY 1, 2
ORDER BY 1

-- average sale for each month. Find out best selling month in each year:
WITH selling_month AS (
	SELECT
		EXTRACT (YEAR FROM sale_date) as year,
		EXTRACT(MONTH FROM sale_date) as month,
		AVG(total_sale) as total_sale,
		RANK() OVER (PARTITION BY EXTRACT (YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC) as rankings
	FROM retail_sales
	GROUP BY 1,2
)

SELECT 
	year,
	month,
	total_sale AS highest_selling_month
FROM selling_month
WHERE rankings = 1


-- top 5 customers based on the highest total sales:
SELECT
	customer_id,
	SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY 1
ORDER BY SUM(total_sale) DESC
LIMIT 5

-- unique customers who purchased items from each category.:
SELECT
	category,
	COUNT(DISTINCT(customer_id)) AS unique_customers
FROM retail_sales
GROUP BY 1

-- create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17):
WITH hourly_sales_cte AS (
	SELECT *,
		CASE
			WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
			WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
			ELSE 'Evening'
		END AS shift
	FROM retail_sales
)

SELECT 
	shift,
	COUNT(*) AS total_orders
FROM hourly_sales_cte
GROUP BY 1







































































	