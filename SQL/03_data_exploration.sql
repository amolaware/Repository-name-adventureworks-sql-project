
-- 1. Row Count

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_products
FROM products;

SELECT COUNT(*) AS total_sales
FROM sales;

-- 2. Null Analysis
SELECT * FROM customers WHERE
customer_id IS NULL
OR prefix IS NULL
OR first_name IS NULL
OR last_name IS NULL
OR birth_date IS NULL
OR marital_status IS NULL
OR gender IS NULL
OR email_address IS NULL
OR annual_income IS NULL
OR total_children IS NULL
OR education IS NULL
OR occupation IS NULL
OR homeowner IS NULL;


-- 3. Duplicate Values

SELECT
    customer_id,
    COUNT(*) AS record_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- 4. Data Range
SELECT 
MIN(order_date) AS first_order,
MAX(order_date) AS last_order
FROM sales;

