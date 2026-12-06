
--Find the total revenue 
select round(SUM(price * quantity),2)Total_Revenue
from sales.order_details AS od
left join sales.pizzas as p
on od.pizza_id = p.pizza_id

--Find the total revenue for each month, cumulative revenue over time and percentage-to-total contribution
select 
	Date,
	Total_Revenue,
	SUM(Total_Revenue) over(order by Date asc rows between unbounded preceding and current row) AS Cumulative_Revenue,
	ROUND(cast(Total_Revenue / SUM(Total_Revenue) over() as float) * 100,2) AS Percentage_To_Total_Contribution
from(
	select 
		DATETRUNC(MONTH,date)Date,
		round(SUM(price * quantity),2) AS Total_Revenue
	from sales.orders as o
	left join sales.order_details as od
	on o.order_id = od.order_id
	left join sales.pizzas as p
	on od.pizza_id = p.pizza_id
	group by DATETRUNC(MONTH,date))t1
order by Date asc

--Find the best performing month based on the revenue
select top 1
	DATETRUNC(MONTH,date)Date,
	round(SUM(price * quantity),2) AS Total_Revenue
from sales.orders as o
left join sales.order_details as od
on o.order_id = od.order_id
left join sales.pizzas as p
on od.pizza_id = p.pizza_id
group by DATETRUNC(MONTH,date)
order by Total_Revenue desc

--Find the worst performing month based on the revenue
select top 1
	DATETRUNC(MONTH,o.date)Date,
	round(SUM(p.price * od.quantity),2) AS Total_Revenue
from sales.orders as o
left join sales.order_details as od
on o.order_id = od.order_id
left join sales.pizzas as p
on od.pizza_id = p.pizza_id
group by DATETRUNC(MONTH,date)
order by Total_Revenue asc

--Find the average daily revenue
select 
	round(AVG(Daily_Revenue),2) AS Average_Daily_Revenue
from(
	select	
		o.date,
		SUM(p.price * od.quantity) AS Daily_Revenue
	from sales.orders as o
	left join sales.order_details as od
	on o.order_id = od.order_id
	left join sales.pizzas as p
	on od.pizza_id = p.pizza_id
	group by o.date)t1

--Find the average pizzas sold per per day 
select 
	round(AVG(cast(Total_Pizza_Sold as decimal(10,2))),2) AS Average_Daily_Pizzas_Sold
from(
	select 
		date,
		sum(od.quantity) Total_Pizza_Sold
	from sales.orders AS o
	left join sales.order_details AS od
	on o.order_id = od.order_id
	group by o.date)t1

--Find the average pizzas sold per month
select 
	round(AVG(cast(Total_Pizza_Sold as decimal(10,2))),2) AS Average_Monthly_Pizzas_Sold
from(
	select 
		DATETRUNC(MONTH,o.date)Month_Date,
		sum(od.quantity) Total_Pizza_Sold
	from sales.orders AS o
	left join sales.order_details AS od
	on o.order_id = od.order_id
	group by DATETRUNC(MONTH,o.date))t1

--Rank 5 most sold pizzas
select top 5
	ROW_NUMBER() over(order by SUM(od.quantity)Desc)Pizza_Rank,
	pt.name AS Pizza_Name,
	p.size,
	ingredients AS Pizza_Ingredients,
	round(p.price,2) AS Pizza_Price,
	SUM(od.quantity)Total_Quantity
from sales.order_details AS od
left join sales.pizzas AS p
on od.pizza_id = p.pizza_id
left join sales.pizza_types as pt
on p.pizza_type_id = pt.pizza_type_id
group by pt.name,pt.ingredients,p.size,p.price
order by Total_Quantity desc

--Rank 5 least sold pizzas
select top 5 with ties
	DENSE_RANK() over(order by SUM(isnull(od.quantity,0))ASC)Pizza_Rank,
	pt.name AS Pizza_Name,
	p.size,
	ingredients AS Pizza_Ingredients,
	round(p.price,2) AS Pizza_Price,
	SUM(isnull(od.quantity,0))Total_Quantity
from sales.order_details AS od
right join sales.pizzas AS p
on od.pizza_id = p.pizza_id
left join sales.pizza_types as pt
on p.pizza_type_id = pt.pizza_type_id
group by pt.name,pt.ingredients,p.size,p.price
order by Total_Quantity asc

--Rank pizza categories form most to least preferred
select 
	ROW_NUMBER() over(order by SUM(od.quantity)Desc) AS Category_Rank,
	pt.category AS Pizza_Category,
	SUM(od.quantity) AS Total_Quantity
from sales.order_details as od
left join sales.pizzas as p
on od.pizza_id = p.pizza_id
left join sales.pizza_types as pt
on p.pizza_type_id = pt.pizza_type_id
group by pt.category
order by Total_Quantity desc

-- Find the time that pizzas are ordered most frequently
select top 1
    DATEPART(HOUR, time) AS Hour,
    COUNT(distinct order_id) AS Total_Orders
from sales.orders
group by DATEPART(HOUR, time)
order by Total_Orders desc

--Analyze how revenue from each pizza category changes from month to month and find the percentage contribution to that month's revenue
select 
	Date,
	category AS Category,
	Monthly_Revenue,
	round(Monthly_Revenue / sum(Monthly_Revenue) over(partition by Date) * 100,2) AS Monthly_Percentage_Contribution
from(
	select
		DATETRUNC(MONTH,o.date) AS Date,
		pt.category,
		round(sum(od.quantity * p.price),2) AS Monthly_Revenue
	from sales.orders as o
	left join sales.order_details as od
	on o.order_id = od.order_id
	left join sales.pizzas as p
	on od.pizza_id = p.pizza_id
	left join sales.pizza_types as pt
	on p.pizza_type_id = pt.pizza_type_id
	group by DATETRUNC(MONTH,o.date),pt.category)t1
order by Date asc, Monthly_Revenue desc


