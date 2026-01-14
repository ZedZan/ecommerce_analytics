# Data Model

## Users
- user_id (PK)
- first_name
- last_name
- email
- created_at

## Products
- product_id (PK)
- name
- category
- price
- created_at

## Orders
- order_id (PK)
- user_id (FK → users)
- product_id (FK → products)
- quantity
- order_date

