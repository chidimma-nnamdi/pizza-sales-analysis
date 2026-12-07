# Pizza Place Sales Analysis, 2015

## About this project
This is a portfolio project where I analyze a year of sales from a fictional pizza place. I used SQL (MySQL Workbench) to answer four business questions and Tableau Public to turn the results into a dashboard.

**Dashboard:** https://public.tableau.com/app/profile/chidimma.nnamdi/viz/PizzaPlaceSalesAnalysis2015/PizzaPlaceSalesAnalysis2015

![Dashboard preview](pizza_dashboard.png)

## The data
The dataset comes from Maven Analytics (Pizza Place Sales, public domain). It has four tables:

- orders: 21,350 orders, with the date and time of each one
- order_details: 48,620 order lines, showing which pizzas were in each order
- pizzas: 96 pizzas (size and price)
- pizza_types: 32 pizza types (name, category and ingredients)

The data covers 1 January to 31 December 2015.

Before analyzing it, I checked the data: row counts against the original files, missing values, duplicates, orders with no items, pizzas missing from the menu table, and odd values in price and quantity. I found no problems.

**One assumption:** the data has no customer ID, so I counted one order as one customer visit.

## Tools
MySQL Workbench, SQL, Tableau Public

## What I found

### 1. How many customers do we have each day? Are there any peak hours?
The shop gets about 60 orders a day (59.6 on average). The busiest day was 27 November with 115 orders, and the quietest was 29 December with 27. Orders peak twice a day: at lunch (12pm to 1pm) and in the early evening (5pm to 7pm). There are almost no orders before 11am or after 10pm. Friday is the busiest weekday and Sunday the quietest.

### 2. How many pizzas are typically in an order? Do we have any bestsellers?
An average order has about 2.3 pizzas. The top five sellers are very close, with 2,453 at the top (The Classic Deluxe Pizza) and 2,371 in fifth place (The Thai Chicken Pizza). There is no single runaway bestseller.

### 3. How much money did we make this year? Is there seasonality?
Total revenue for 2015 was 817,860.05 (the data does not say which currency). July was the best month (72,557.90) and October the weakest (64,027.60), which is 11.8% lower. Revenue is fairly steady through the year, so the seasonal pattern is mild.

### 4. Should any pizzas come off the menu? Are there promotions we could use?
The Brie Carre Pizza sold the least, with 490, about half of the next lowest pizza (The Mediterranean Pizza, 934). It is the clearest one to review or remove. The other low sellers are close together, so I would watch them and not cut them yet. For promotions, the quiet times are Sundays, the hours before 11am and after 10pm, and September, October and December.

## What I would recommend
- Plan staff and prep around the lunch rush (12pm to 1pm) and the early-evening rush (5pm to 7pm).
- Review The Brie Carre Pizza. It sold about half as much as the next lowest pizza.
- Try promotions in the quiet times: Sundays, the hours before 11am and after 10pm, and the weaker months (September, October and December).

## Limits of this analysis
- It covers one year of data from one (fictional) shop.
- There is no customer ID, so I counted one order as one customer visit. I can't tell how many different people ordered, or who came back.
- The data does not say which currency the prices are in.
- I looked at revenue only. Without cost data I can't say which pizzas make the most profit.

## Files in this project
- 01 to 06 .sql files: the SQL for creating the tables, checking the data and answering each question
- RESULTS folder: the result of each query, saved as CSV files for Tableau
- pizza_dashboard.png: a picture of the finished dashboard
- pizza_dashboard.twb: the Tableau workbook

## About me
I'm Chidimma, a junior data analyst based in Lagos, Nigeria. You can find me on LinkedIn: https://linkedin.com/in/nnamdi-chidimma
