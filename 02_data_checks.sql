-- Pizza Sales Project: data checks
USE pizza_sales;

-- Check 1: Row counts for all four tables
SELECT 'pizza_types' AS table_name, COUNT(*) AS row_count FROM pizza_types
UNION ALL
SELECT 'pizzas', COUNT(*) FROM pizzas
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_details', COUNT(*) FROM order_details;

-- Check missing values in the key columns
SELECT
    SUM(date IS NULL) AS missing_dates,
    SUM(time IS NULL) AS missing_times
FROM orders;

-- Check Date Range
SELECT MIN(date) AS first_day, MAX(date) AS last_day FROM orders;

-- Check Orphaned Rows
SELECT COUNT(*) AS orphan_order_details
FROM order_details od
LEFT JOIN pizzas p ON od.pizza_id = p.pizza_id
WHERE p.pizza_id IS NULL;

-- Check Odd values in quantity and price
SELECT MIN(quantity) AS min_qty, MAX(quantity) AS max_qty FROM order_details;
SELECT MIN(price) AS min_price, MAX(price) AS max_price FROM pizzas;

-- Check for duplicates
SELECT order_id, COUNT(*) AS times_listed
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Check for Orders with no order lines
SELECT COUNT(*) AS orders_without_items
FROM orders o
LEFT JOIN order_details od ON o.order_id = od.order_id
WHERE od.order_id IS NULL;

-- Check for empty values in the text columns
SELECT
    SUM(name IS NULL OR TRIM(name) = '') AS blank_names,
    SUM(category IS NULL OR TRIM(category) = '') AS blank_categories,
    SUM(ingredients IS NULL OR TRIM(ingredients) = '') AS blank_ingredients
FROM pizza_types;

-- Check category and size labels
SELECT DISTINCT category FROM pizza_types;
SELECT DISTINCT size FROM pizzas;
