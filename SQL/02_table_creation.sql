-- =========================================
-- 1. Customers
-- Source: AdventureWorks_Customers.csv
-- =========================================
CREATE TABLE IF NOT EXISTS customers (
    customer_id INTEGER PRIMARY KEY,
    prefix VARCHAR(20),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    birth_date DATE,
    marital_status VARCHAR(10),
    gender VARCHAR(10),
    email_address VARCHAR(100),
    annual_income VARCHAR(20),
    total_children INTEGER,
    education VARCHAR(50),
    occupation VARCHAR(50),
    homeowner VARCHAR(10)
);

-- =========================================
-- 2. Calendar
-- Source: AdventureWorks_Calendar.csv
-- =========================================
CREATE TABLE IF NOT EXISTS calendar (
    date DATE PRIMARY KEY
);

-- =========================================
-- 3. Product_Categories
-- Source: AdventureWorks_Product_Categories.csv
-- =========================================
CREATE TABLE IF NOT EXISTS product_categories (
    product_category_key INTEGER PRIMARY KEY,
    category_name VARCHAR(100)
);

-- =========================================
-- 4. Product_Subcategories
-- Source: AdventureWorks_Product_SUbcategories.csv
-- =========================================
CREATE TABLE IF NOT EXISTS product_subcategories (
    product_subcategory_key INTEGER PRIMARY KEY,
    subcategory_name VARCHAR(100),
    product_category_key INTEGER
);

-- =========================================
-- 5. Products
-- Source: AdventureWorks_Products.csv
-- =========================================
CREATE TABLE IF NOT EXISTS products (
    product_key INTEGER PRIMARY KEY,
    product_subcategory_key INTEGER,
    product_sku VARCHAR(100),
    product_name VARCHAR(100),
    model_name VARCHAR(100),
    product_description VARCHAR(255),
    product_color VARCHAR(50),
    product_size VARCHAR(10),
    product_style VARCHAR(20),
    product_cost NUMERIC(10,4),
    product_price NUMERIC(10,4)
);

-- =========================================
-- 6. Territories
-- Source: AdventureWorks_Territories.csv
-- =========================================
CREATE TABLE IF NOT EXISTS territories (
    sales_territory_key INTEGER PRIMARY KEY,
    region VARCHAR(100),
    country VARCHAR(100),
    continent VARCHAR(100)
);

-- =========================================
-- 7. Returns
-- Source: AdventureWorks_Returns.csv
-- =========================================
CREATE TABLE IF NOT EXISTS returns (
    return_date DATE,
    territory_key INTEGER,
    product_key INTEGER,
    return_quantity INTEGER
);

-- =========================================
-- 7. Sales
-- Source: AdventureWorks_sales.csv
-- =========================================
CREATE TABLE IF NOT EXISTS sales (
    order_date DATE,
    stock_date DATE,
    order_number VARCHAR(20) NOT NULL,
    product_key INTEGER NOT NULL,
    customer_key INTEGER,
    territory_key INTEGER,
    order_line_item INTEGER,
    order_quantity INTEGER,
    PRIMARY KEY (order_number, product_key)
);