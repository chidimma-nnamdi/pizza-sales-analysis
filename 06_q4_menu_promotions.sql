-- Question 4: Are there any pizzas we should take off the menu, or any promotions we could leverage?
-- Tables used: order_details, pizzas, pizza_types

USE pizza_sales;

-- Part 1: Worst sellers (bottom 5 pizzas by number sold)
SELECT
    pt.name AS pizza_name,
    SUM(od.quantity) AS total_sold
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY total_sold ASC
LIMIT 5;

-- Part 2: Weakest weekdays (fewest orders first)
SELECT
    DAYNAME(date) AS weekday,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY DAYNAME(date)
ORDER BY total_orders ASC;

-- Part 3: Weakest months for revenue (lowest first)
SELECT
    MONTHNAME(o.date) AS month_name,
    SUM(od.quantity * p.price) AS monthly_revenue
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id
JOIN orders o ON od.order_id = o.order_id
GROUP BY MONTHNAME(o.date)
ORDER BY monthly_revenue ASC
LIMIT 3;