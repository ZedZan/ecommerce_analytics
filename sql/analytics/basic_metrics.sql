-- =========================
-- BASIC BUSINESS METRICS
-- =========================

-- 1. Total Revenue
SELECT 
    SUM(o.quantity * p.price) AS total_revenue
FROM orders o
JOIN products p ON p.product_id = o.product_id;


-- 2. Total Number of Orders
SELECT 
    COUNT(*) AS total_orders
FROM orders;


-- 3. Average Order Value (AOV)
SELECT 
    AVG(o.quantity * p.price) AS avg_order_value
FROM orders o
JOIN products p ON p.product_id = o.product_id;


-- =========================
-- USER ANALYTICS
-- =========================

-- 4. Revenue per User
SELECT
    u.user_id,
    u.first_name,
    u.last_name,
    SUM(o.quantity * p.price) AS total_spent
FROM orders o
JOIN users u ON u.user_id = o.user_id
JOIN products p ON p.product_id = o.product_id
GROUP BY u.user_id, u.first_name, u.last_name
ORDER BY total_spent DESC;


-- =========================
-- PRODUCT ANALYTICS
-- =========================

-- 5. Revenue per Product
SELECT
    p.product_id,
    p.category,
    SUM(o.quantity * p.price) AS product_revenue
FROM orders o
JOIN products p ON p.product_id = o.product_id
GROUP BY p.product_id, p.category
ORDER BY product_revenue DESC;


-- =========================
-- DATA QUALITY CHECKS
-- =========================

-- 6. Orders where payment doesn't match order total
SELECT
    o.order_id,
    SUM(o.quantity * p.price) AS order_total,
    SUM(pay.amount) AS paid_amount
FROM orders o
JOIN products p ON p.product_id = o.product_id
LEFT JOIN payments pay ON pay.order_id = o.order_id
GROUP BY o.order_id
HAVING SUM(o.quantity * p.price) <> SUM(pay.amount);

