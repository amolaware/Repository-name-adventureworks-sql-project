# AdventureWorks Sales & Customer Analytics

## Project Overview

This project analyzes the AdventureWorks dataset using PostgreSQL
and SQL to understand sales performance, customer behavior,
product performance, territory trends, and product returns.

The project focuses on data exploration, data cleaning, KPI analysis,
sales analysis, and advanced SQL analysis.

## Business Problem

The objective of this project is to analyze AdventureWorks business
data and identify meaningful patterns in sales performance, customer
purchases, product performance, territory performance, and returns.

## Project Objectives

- Analyze overall sales performance.
- Identify top-performing products and customers.
- Analyze sales performance by territory and product category.
- Analyze product returns.
- Apply data cleaning and validation techniques.
- Use advanced SQL techniques to generate analytical insights.

## Tools & Technologies

- PostgreSQL
- SQL
- Git
- GitHub

## Dataset

The project uses the AdventureWorks dataset containing:

- Customers
- Calendar
- Products
- Product Categories
- Product Subcategories
- Territories
- Sales
- Returns

## Data Cleaning

The following data-cleaning operations were implemented:

- Replaced missing customer prefix values with `Unknown`.
- Replaced unavailable gender values represented as `NA` with `Unknown`.
- Created an `annual_income_inr` column.
- Converted dollar-formatted annual income values into INR using
  a fixed conversion rate of 83 INR per USD.

## Data Exploration

The project includes exploratory SQL queries for:

- Row-count validation.
- NULL-value checking for customer data.
- Duplicate customer ID checking.
- Sales date-range analysis.

## KPI Analysis

The project includes KPI queries for:

- Total sales quantity.
- Total sales orders.
- Unique purchasing customers.
- Unique products sold.
- Average quantity per order.
- Total returned quantity.

## Sales Analysis

The project analyzes:

- Sales quantity by year.
- Highest-performing sales year.
- Sales quantity by month.
- Highest-performing sales month.
- Sales quantity by territory.
- Top 10 products by sales quantity.
- Top 10 customers by sales quantity.
- Sales quantity by product category.
- Sales quantity by product subcategory.

## Advanced SQL Analysis

Advanced SQL techniques include:

- Common Table Expressions (CTEs).
- `RANK()` window functions.
- Ranking products by overall sales quantity.
- Ranking products within product categories.

## Database Tables

The PostgreSQL database contains the following tables:

- `customers`
- `calendar`
- `product_categories`
- `product_subcategories`
- `products`
- `territories`
- `returns`
- `sales`

## Project Structure

```text
adventureworks-sql-data-analytics/
│
├── README.md
├── LICENSE
├── .gitignore
│
├── SQL/
│   ├── 01_database_setup.sql
│   ├── 02_table_creation.sql
│   ├── 03_data_exploration.sql
│   ├── 04_data_cleaning.sql
│   ├── 05_kpi_analysis.sql
│   ├── 06_sales_analysis.sql
│   └── 07_advanced_analysis.sql
│
└── documentation/
    ├── data_dictionary.md
    └── database_schema.md