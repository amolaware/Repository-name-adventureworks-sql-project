-- =========================================
-- ADVANCED SQL ANALYSIS
-- =========================================

-- 1. Rank products by sales quantity

WITH product_sales AS (
    SELECT
        product_key,
        SUM(order_quantity) AS total_sales
    FROM sales
    GROUP BY product_key
)
SELECT
    p.product_name,
    ps.total_sales,
    RANK() OVER (
        ORDER BY ps.total_sales DESC
    ) AS sales_rank
FROM product_sales ps
JOIN products p
    ON ps.product_key = p.product_key
ORDER BY sales_rank;


-- 2. Rank products within each category

WITH product_sales AS (
    SELECT
        product_key,
        SUM(order_quantity) AS total_sales
    FROM sales
    GROUP BY product_key
)
SELECT
    pc.category_name,
    p.product_name,
    ps.total_sales,
    RANK() OVER (
        PARTITION BY pc.category_name
        ORDER BY ps.total_sales DESC
    ) AS category_rank
FROM product_sales ps
JOIN products p
    ON ps.product_key = p.product_key
JOIN product_subcategories psc
    ON p.product_subcategory_key = psc.product_subcategory_key
JOIN product_categories pc
    ON psc.product_category_key = pc.product_category_key
ORDER BY
    pc.category_name,
    category_rank;
