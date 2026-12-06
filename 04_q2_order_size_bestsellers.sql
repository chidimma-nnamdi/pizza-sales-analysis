-- Question 2: How many pizzas are typically in an order? Do we have any bestsellers?
-- Tables used: order_details, pizzas, pizza_types

USE pizza_sales;

-- Part 1: Typical number of pizzas per order
SELECT
    ROUND(SUM(quantity) / COUNT(DISTINCT order_id), 1) AS avg_pizzas_per_order
FROM order_details;

-- Part 2: Bestsellers (top 5 pizzas by number sold)
SELECT
    pt.name AS pizza_name,
    SUM(od.quantity) AS total_sold
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY total_sold DESC
LIMIT 5;