--Explore Database and table information

use PizzaSalesAnalytics

select *
from INFORMATION_SCHEMA.columns

select *
from INFORMATION_SCHEMA.COLUMNS
where TABLE_NAME = 'order_details'

select *
from INFORMATION_SCHEMA.COLUMNS
where TABLE_NAME = 'orders'

select *
from INFORMATION_SCHEMA.COLUMNS
where TABLE_NAME = 'pizzas'

select *
from INFORMATION_SCHEMA.COLUMNS
where TABLE_NAME = 'pizza_types'

---------------------------------------------------------------------------------------------------------------------------

--Check for duplicates (Orders Table)
select count(*)Total_Rows
from sales.orders
group by order_id
having count(*) > 1

--Check for duplicates (Order_Details Table)
select COUNT(*)Total_Rows
from sales.order_details
group by order_details_id
having COUNT(*) > 1

--Check for duplicates (Pizzas Table)
select COUNT(*)Total_Rows
from sales.pizzas
group by pizza_id
having COUNT(*) > 1

--Check for duplicates (Pizza_Types Table)
select COUNT(*)Total_Rows
from sales.pizza_types
group by pizza_type_id
having COUNT(*) > 1

--Checked if foreign keys are valid and no information is not recorded

--Check for orders without details
select *
from sales.orders AS o
left join sales.order_details AS od
on o.order_id = od.order_id
where od.order_id is null

--Check for details without registered orders
select *
from sales.orders AS o
right join sales.order_details AS od
on o.order_id = od.order_id
where o.order_id is null

--Check for pizzas without further details
select *
from sales.pizzas as p
left join sales.pizza_types as pt
on p.pizza_type_id = pt.pizza_type_id
where pt.pizza_type_id is null

--Check for details without registered pizzas
select *
from sales.pizzas as p
right join sales.pizza_types as pt
on p.pizza_type_id = pt.pizza_type_id
where p.pizza_type_id is null

--Check for orders_detail records that reference pizzas that do not exist
select *
from sales.order_details as od
left join sales.pizzas as p
on od.pizza_id = p.pizza_id
where p.pizza_id is null

--------------------------------------------------------------------------------------------------------------------------

--Check for NULLs and Blank Spaces

--Orders Table
select 'order_id' AS Column_Name, COUNT(*) AS Nr_Of_Missing_Data from sales.orders where order_id is null
UNION ALL
select 'date', COUNT(*) from sales.orders where date is null
UNION ALL
select 'time', COUNT(*) from sales.orders where time is null

--Order_Details Table
select 'order_details_id' AS Column_Name, COUNT(*) AS Nr_Of_Mising_Data from sales.order_details where order_details_id is null
UNION ALL
select 'order_id', COUNT(*) from sales.order_details where order_id is null
UNION ALL
select 'pizza_id', COUNT(*) from sales.order_details where pizza_id is null or TRIM(pizza_id) = ''
UNION ALL
select 'quantity', COUNT(*) from sales.order_details where quantity is null

--Pizzas Table
select 'pizza_id' AS Column_Name, COUNT(*) as Nr_Of_Missing_Data from sales.pizzas where pizza_id is null or TRIM(pizza_id) = ''
UNION ALL
select 'pizza_type_id', COUNT(*) from sales.pizzas where pizza_type_id is null or TRIM(pizza_type_id) = ''
UNION ALL
select 'size', COUNT(*) from sales.pizzas where size is null or TRIM(size) = ''
UNION ALL
select 'price', COUNT(*) from sales.pizzas where price is null

--Pizza_Types Table
select 'pizza_type_id' AS Column_Name, COUNT(*) as Nr_Of_Missing_Data from sales.pizza_types where pizza_type_id is null or TRIM(pizza_type_id) = ''
UNION ALL
select 'name', COUNT(*) from sales.pizza_types where name is null or TRIM(name) = ''
UNION ALL
select 'category', COUNT(*) from sales.pizza_types where category is null or TRIM(category) = ''
UNION ALL
select 'ingredients', COUNT(*) from sales.pizza_types where ingredients is null or TRIM(ingredients) = ''

----------------------------------------------------------------------------------------------------------------------------------------------------------

--Check for bad data
select *
from sales.order_details
where quantity < 1

select *
from sales.pizzas
where price < 0.1

--Check whether the dimensions need corrections before creating cleaned views
select distinct size
from sales.pizzas

select distinct category
from sales.pizza_types

