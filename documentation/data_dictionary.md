# Data Dictionary

## Customers

| Column | Description |
|---|---|
| customer_id | Unique identifier for the customer |
| prefix | Customer name prefix |
| first_name | Customer first name |
| last_name | Customer last name |
| birth_date | Customer date of birth |
| marital_status | Customer marital status |
| gender | Customer gender |
| email_address | Customer email address |
| annual_income | Original annual income stored as text |
| total_children | Number of children |
| education | Customer education level |
| occupation | Customer occupation |
| homeowner | Home ownership status |
| annual_income_inr | Annual income converted to INR |

## Calendar

| Column | Description |
|---|---|
| date | Calendar date |

## Product Categories

| Column | Description |
|---|---|
| product_category_key | Unique identifier for the product category |
| category_name | Product category name |

## Product Subcategories

| Column | Description |
|---|---|
| product_subcategory_key | Unique identifier for the product subcategory |
| subcategory_name | Product subcategory name |
| product_category_key | Related product category identifier |

## Products

| Column | Description |
|---|---|
| product_key | Unique identifier for the product |
| product_subcategory_key | Related product subcategory identifier |
| product_sku | Product SKU |
| product_name | Product name |
| model_name | Product model name |
| product_description | Product description |
| product_color | Product color |
| product_size | Product size |
| product_style | Product style |
| product_cost | Product cost |
| product_price | Product selling price |

## Territories

| Column | Description |
|---|---|
| sales_territory_key | Unique identifier for the sales territory |
| region | Sales region |
| country | Country |
| continent | Continent |

## Returns

| Column | Description |
|---|---|
| return_date | Date of product return |
| territory_key | Sales territory identifier |
| product_key | Returned product identifier |
| return_quantity | Quantity of products returned |

## Sales

| Column | Description |
|---|---|
| order_date | Date when the order was placed |
| stock_date | Date when the product was stocked |
| order_number | Sales order number |
| product_key | Product identifier |
| customer_key | Customer identifier |
| territory_key | Sales territory identifier |
| order_line_item | Order line item number |
| order_quantity | Quantity of products sold |