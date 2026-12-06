-- Question 1: How many customers do we have each day?
-- Assumption: one order = one customer visit (the data has no customer ID).
-- Table used: orders

USE pizza_sales;

SELECT
    date,
    COUNT(order_id) AS customers_per_day
FROM orders
GROUP BY date
ORDER BY date;


-- Question 1 (part 2): Are there any peak hours?
-- Table used: orders
-- HOUR(time) pulls the hour (0-23) out of each order's time.

SELECT
    HOUR(time) AS order_hour,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY HOUR(time)
ORDER BY order_hour;

-- Question 1 (part 3): Which weekday and hour combinations are busiest?
-- Table used: orders
-- DAYNAME gives the weekday name; DAYOFWEEK gives a number so days sort in order.

SELECT
    DAYOFWEEK(date) AS weekday_number,
    DAYNAME(date) AS weekday,
    HOUR(time) AS order_hour,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY DAYOFWEEK(date), DAYNAME(date), HOUR(time)
ORDER BY weekday_number, order_hour;


-- Busiest day
SELECT 
	date, 
    COUNT(order_id) AS daily_orders
FROM orders
GROUP BY date
ORDER BY daily_orders DESC
LIMIT 1;

-- Quietest day
SELECT 
	date,
    COUNT(order_id) AS daily_orders
FROM orders
GROUP BY date
ORDER BY daily_orders ASC
LIMIT 1;