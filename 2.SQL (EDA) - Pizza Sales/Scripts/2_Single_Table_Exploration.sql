--Find the earliest order date, the latest order date and the recorded history time

select 
	Earliest_Order_Date,
	Latest_Order_Date,
	DATEDIFF(DAY,Earliest_Order_Date,Latest_Order_Date) + 1 AS Days_Of_Record
from(
	select 
		MIN(date)Earliest_Order_Date,
		MAX(date)Latest_Order_Date
	from sales.orders)t1

--Find all avaliable pizza sizes
select distinct size
from sales.pizzas

--Find all available pizza cateogries
select distinct category
from sales.pizza_types

--------------------------------------------------------------------------------------------------------------------------

--Create a report containing:
	--Total number or distint orders
	--Total qunatity of pizzas sold
	--Average price for a pizza

select 'Total_Nr_Of_Distinct_Orders' AS Metrics_Name, count(distinct order_id)AS Metrics_Numbers from sales.orders
UNION ALL
select 'Total_Nr_Of_Pizzas_Sold', SUM(quantity)	from sales.order_details
UNION ALL
select 'Average_Pizza_Price', ROUND(AVG(price),2) from sales.pizzas



 
