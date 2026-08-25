# Database Schema

## Table Relationships

```text
customers
    │
    │ customer_id
    │
    ▼
sales
    │
    ├── customer_key
    │
    ├── product_key ───────────────→ products
    │                                  │
    │                                  │ product_subcategory_key
    │                                  ▼
    │                            product_subcategories
    │                                  │
    │                                  │ product_category_key
    │                                  ▼
    │                            product_categories
    │
    └── territory_key ───────────→ territories


returns
    │
    ├── product_key ─────────────→ products
    │
    └── territory_key ───────────→ territories


calendar
    │
    └── date