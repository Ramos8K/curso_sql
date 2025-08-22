8
SELECT * FROM retail_sales
LIMIT 10

SELECT 
	COUNT(*)
FROM retail_sales

-- Data Cleaning
SELECT * FROM retail_sales
WHERE transactions_id is NULL

--
SELECT * FROM retail_sales
WHERE sale_date is NULL

--
SELECT * FROM retail_sales
WHERE sale_time is NULL

--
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
	quantiy IS NULL
	OR
	cogs IS NULL
	OR 
	total_sale IS NULL;

--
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
	quantiy IS NULL
	OR
	cogs IS NULL
	OR 
	total_sale IS NULL;

-- Data Exploration

-- How many sales we have




	

