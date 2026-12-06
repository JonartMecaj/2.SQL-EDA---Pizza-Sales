Project Title: Pizza Sales - SQL EDA

Project Overview
This project explores pizzas, pizzas types, orders, further order details,
sales metrics, revenues and rankings to gain insight into sales performance

DBMS: Microsoft SQL Server 2022 or later (queried in SQL Server Management Studio, DATETRUNC requires 2022+)

Dataset: [Data](./Data/)
	order_details - Detailed order Information - 48,620 rows
	orders - Order Information - 21,350 rows
	pizzas - Pizza Information - 96 rows
	pizza_types - Detailed pizza Information - 32 rows
Source: 'Pizza Place Sales' dataset by Maven Analytics (2015 data)

1. Explored the database, checked datatypes for each table's columns to confirm that
each column has the proper datatype for further analysis and aggregations.
## There was no need for changes ##

2. Checked for duplicate keys in each table and found that every key was unique

3. Checked whether foreign keys were valid and everything was recorded and they seemed perfectly fine 

4. There was no missing data like NULLs or blank spaces in any of the tables

5. There was no bad data in any of the tables

6. There was no need for cleaning the data and it was perfect for further analysis

7. I did single table exploration and found these results:
	1. Earliest order date was '2015-01-01', latest order date was '2015-12-31'
	2. There were 365 days of record (358 days with orders)
	3. Available pizza sizes: [L,M,S,XL,XXL]
	4. Available pizza categories: ['Chicken','Classic','Supreme','Veggie']
	5. Total number of distinct orders: 21,350
	6. Total number of pizzas sold: 49,574
	7. Average price of a pizza in the menu: 16.44

8.I did business analysis using all the tables and found these results:
	1. Total generated revenue was 817,860.05
	2. Best performing month was '2015-07' with a total generated revenue of 72,557.9
	3. Worst performing month was '2015-10' with a total generated revenue of 64,027.6
	4. The average daily generated revenue was 2,284.53 (per day with orders, 358 days)
	5. 138.47 pizzas are sold on average each day
	6. 4,131.17 pizzas are sold on average each month
	7. Small sized 'The Big Meat Pizza' was the most sold pizza
	8. There were 5 pizzas that were not sold even once
	9. By quantity sold, people prefer classic pizzas the most and chicken pizzas the least (by revenue, classic is still first and veggie is last)
	10. The busiest hour was 12:00 with 2,520 orders
	11. Classic was the top category by revenue in 11 of the 12 months, and every category contributed between 22.7% and 27.8% of the monthly revenue

9. Recommendations:
	1. Review the 5 pizzas that never sold (big_meat_m, big_meat_l, five_cheese_s, five_cheese_m, four_cheese_s)
	2. Prepare staff and ingredients for the lunch peak around 12:00
	3. Monthly revenue is fairly stable, so promotions can focus on the slowest months (October and September)