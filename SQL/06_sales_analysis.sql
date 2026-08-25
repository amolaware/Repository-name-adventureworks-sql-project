-- 1. Total sales quantity by year?
SELECT
    EXTRACT(YEAR FROM order_date) AS sales_year,
    SUM(order_quantity) AS total_sales_quantity
FROM sales
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY sales_year;

-- 2. Which year had the highest total sales quantity?

SELECT
    EXTRACT(YEAR FROM order_date) AS sales_year,
    SUM(order_quantity) AS total_sales_quantity
FROM sales
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY total_sales_quantity DESC
LIMIT 1;

-- 3. Total sales quantity by month

SELECT
    EXTRACT(YEAR FROM order_date) AS sales_year,
    EXTRACT(MONTH FROM order_date) AS sales_month,
    SUM(order_quantity) AS total_sales_quantity
FROM sales
GROUP BY
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY
    sales_year,
    sales_month;

-- 4. Highest sales month

SELECT
    EXTRACT(MONTH FROM order_date) AS sales_month,
    SUM(order_quantity) AS total_sales_quantity
FROM sales
GROUP BY EXTRACT(MONTH FROM order_date)
ORDER BY total_sales_quantity DESC
LIMIT 1;

-- 5. Sales quantity by territory

SELECT
    t.region,
    SUM(s.order_quantity) AS total_sales_quantity
FROM sales s
JOIN territories t
    ON s.territory_key = t.sales_territory_key
GROUP BY t.region
ORDER BY total_sales_quantity DESC;

-- 6. Top 10 products by sales quantity

SELECT
    p.product_key,
    p.product_name,
    SUM(s.order_quantity) AS total_sales_quantity
FROM sales s
JOIN products p
    ON s.product_key = p.product_key
GROUP BY
    p.product_key,
    p.product_name
ORDER BY total_sales_quantity DESC
LIMIT 10;

-- 7. Top 10 customers by sales quantity

SELECT
    s.customer_key,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    SUM(s.order_quantity) AS total_sales_quantity
FROM sales s
JOIN customers c
    ON s.customer_key = c.customer_id
GROUP BY
    s.customer_key,
    c.first_name,
    c.last_name
ORDER BY total_sales_quantity DESC
LIMIT 10;

-- 8. Sales quantity by product category

SELECT
    pc.category_name,
    SUM(s.order_quantity) AS total_sales_quantity
FROM sales s
JOIN products p
    ON s.product_key = p.product_key
JOIN product_subcategories psc
    ON p.product_subcategory_key = psc.product_subcategory_key
JOIN product_categories pc
    ON psc.product_category_key = pc.product_category_key
GROUP BY pc.category_name
ORDER BY total_sales_quantity DESC;


-- 9. Sales quantity by product subcategory

SELECT
    psc.subcategory_name,
    SUM(s.order_quantity) AS total_sales_quantity
FROM sales s
JOIN products p
    ON s.product_key = p.product_key
JOIN product_subcategories psc
    ON p.product_subcategory_key = psc.product_subcategory_key
GROUP BY psc.subcategory_name
ORDER BY total_sales_quantity DESC;
