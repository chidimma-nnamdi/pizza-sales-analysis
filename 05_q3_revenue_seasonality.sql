-- Question 3: How much money did we make this year? Can we identify seasonality in the sales?
-- Tables used: order_details, pizzas, orders
-- Revenue for each order line = quantity x price.

USE pizza_sales;

-- Part 1: Total revenue for the year
SELECT
    ROUND(SUM(od.quantity * p.price),2) AS total_revenue
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id;

-- Part 2: Revenue by month (to look for seasonality)
SELECT
    MONTH(o.date) AS month_number,
    MONTHNAME(o.date) AS month_name,
    ROUND(SUM(od.quantity * p.price), 2) AS monthly_revenue
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id
JOIN orders o ON od.order_id = o.order_id
GROUP BY MONTH(o.date), MONTHNAME(o.date)
ORDER BY month_number;

-- How far below July was October? (percentage difference in revenue)
-- Tables used: order_details, pizzas, orders

SELECT
    SUM(CASE WHEN MONTH(o.date) = 7 THEN od.quantity * p.price END) AS july_revenue,
    SUM(CASE WHEN MONTH(o.date) = 10 THEN od.quantity * p.price END) AS october_revenue,
    ROUND(
        (SUM(CASE WHEN MONTH(o.date) = 7 THEN od.quantity * p.price END)
       - SUM(CASE WHEN MONTH(o.date) = 10 THEN od.quantity * p.price END))
       / SUM(CASE WHEN MONTH(o.date) = 7 THEN od.quantity * p.price END) * 100
    , 1) AS pct_october_below_july
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id
JOIN orders o ON od.order_id = o.order_id;