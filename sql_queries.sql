
-- CREATE A DATABSE
CREATE DATABASE PIZZA__DB

SELECT * FROM [dbo].[pizza_sales]

	-- PIZZA SALES SQL QUERIES
	-- A KPI'S
-- 1. Total Revenue:
-- The sum of the total price of all pizza orders.

SELECT SUM(TOTAL_PRICE) AS Total_Revenue FROM [dbo].[pizza_sales]

-- 2.Average Order Value:
-- The average amount spent per order, calculated by dividing the total revenue by the total number of orders.

SELECT SUM(total_price) / COUNT(DISTINCT Order_id) AS AVG_Order_Value FROM [dbo].[pizza_sales] 

--3.  Total Pizzas Sold:
-- The sum of the quantities of all pizzas sold.
SELECT SUM(quantity) AS Total_Pizza_Sold FROM [dbo].[pizza_sales]

--4. Total Orders:
-- The total number of orders placed.
SELECT COUNT(DISTINCT Order_id) AS Total_Orders FROM [dbo].[pizza_sales] 

--5. Average Pizzas Per Order:
-- The average number of pizzas sold per order, calculated by dividing the total number of pizzas sold by the total number of orders.
SELECT CAST(CAST(SUM(quantity) AS DECIMAL(10, 2)) / CAST(COUNT(DISTINCT Order_id) AS DECIMAL(10, 2)) AS DECIMAL(10, 2)) 
AS Avg_Pizzas_Per_Order  FROM [dbo].[pizza_sales] 

-- OR
SELECT 
    ROUND(
        CAST(SUM(quantity) AS FLOAT) / COUNT(DISTINCT order_id),
        2
    ) AS Avg_Pizzas_Per_Order
FROM 
    dbo.pizza_sales;

-- DAILY TREND FOR TOTAL ORDERS
SELECT DATENAME(DW, order_date) As Order_Day, COUNT(DISTINCT order_id) AS Total_orders
FROM [dbo].[pizza_sales]
GROUP BY DATENAME(DW, order_date)
ORDER BY Total_orders DESC

-- HOURLY TREND FOR TOTAL ORDERS
SELECT DATENAME(Month, order_date) As Month_Name, COUNT(DISTINCT order_id) AS Total_orders
FROM [dbo].[pizza_sales]
GROUP BY DATENAME(Month, order_date)
ORDER BY Total_orders DESC

---- PERCENTAGE OF SALES BY PIZZA CATEGORY
SELECT pizza_category, SUM(total_price) AS Total_Sales, SUM(total_price) * 100 / (SELECT SUM(total_price) 
FROM [dbo].[pizza_sales] WHERE MONTH(order_date) = 1)
AS PCT
FROM [dbo].[pizza_sales]
WHERE MONTH(order_date) = 1
GROUP BY pizza_category

--PERCENTAGE OF SALES BY PIZZA SIZE
SELECT pizza_size, CAST(SUM(total_price) AS DECIMAL(10,2)) AS Total_Sales, CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) 
FROM [dbo].[pizza_sales] WHERE DATEPART(QUARTER, order_date) = 1) AS DECIMAL(10,2))
AS PCT
FROM [dbo].[pizza_sales]
WHERE DATEPART(QUARTER, order_date) = 1
GROUP BY pizza_size
ORDER BY PCT DESC

--Top 5 Best Sellers by Revenue, Total Quantity, and Total Orders
SELECT TOP 5 pizza_name, SUM(total_price) AS Total_Revenue
FROM [dbo].[pizza_sales]
GROUP BY pizza_name
ORDER BY Total_Revenue DESC

--Bottom 5 Best Sellers by Revenue, Total Quantity, and Total Orders
SELECT TOP 5 pizza_name, SUM(total_price) AS Total_Revenue
FROM [dbo].[pizza_sales]
GROUP BY pizza_name
ORDER BY Total_Revenue ASC

SELECT TOP 5 pizza_name, SUM(quantity) AS Total_quantity
FROM [dbo].[pizza_sales]
GROUP BY pizza_name
ORDER BY Total_quantity DESC

SELECT TOP 5 pizza_name, SUM(quantity) AS Total_quantity
FROM [dbo].[pizza_sales]
GROUP BY pizza_name
ORDER BY Total_quantity ASC


SELECT TOP 5 pizza_name, COUNT(DISTINCT order_id) AS Total_orders
FROM [dbo].[pizza_sales]
GROUP BY pizza_name
ORDER BY Total_orders DESC

SELECT TOP 5 pizza_name, COUNT(DISTINCT order_id) AS Total_orders
FROM [dbo].[pizza_sales]
GROUP BY pizza_name
ORDER BY Total_orders ASC

---