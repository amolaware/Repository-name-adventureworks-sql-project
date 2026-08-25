-- 1. Total Sales Quantity
SELECT SUM(order_quantity) AS
total_quantity_sold FROM sales;

-- 2. What is the total number of sales orders?
SELECT COUNT(order_number) AS total_sales_orders
FROM sales;

-- 3. How many unique customers made purchases?
SELECT COUNT(distinct customer_key) AS unique_customers FROM sales;

-- 4. How many unique products were sold?
SELECT COUNT(DISTINCT product_key) AS unique_products FROM sales;

-- 5. What is the average quantity per order?
SELECT AVG(order_quantity) AS avg_quantity_per_order FROM
(
    SELECT
        order_number,
        SUM(order_quantity) AS order_total_quantity
    FROM sales
    GROUP BY order_number
)t;

-- 6. What is the total number of returned products?
SELECT SUM(return_quantity) AS total_returns_products FROM returns;