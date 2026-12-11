--Create Pizza Sales Table

CREATE TABLE pizza_sales_data(
pizza_id INT PRIMARY KEY,
order_id INT,
pizza_name_id VARCHAR(150),
quantity INT,
order_date DATE,
order_time TIME,
unit_price NUMERIC(10,2),
total_price NUMERIC(10,2),
pizza_size VARCHAR(30),
pizza_category VARCHAR(150),
pizza_ingredients TEXT,
pizza_name TEXT
);

--Copy Data From CSV file
COPY 
pizza_sales_data(pizza_id, order_id, pizza_name_id, quantity,order_date, order_time, unit_price, total_price,
pizza_size, pizza_category, pizza_ingredients, pizza_name)
FROM'Z:\PowerBI Projects\Pizza Sales Analysis\Project_Data\pizza_sales_data.csv'
CSV HEADER;

--Select All Data
SELECT * FROM pizza_sales_data;

---KPI PART---

--Total Revenue
SELECT SUM(total_price) As
	Total_Revenue
FROM pizza_sales_data;

--Total Orders
SELECT COUNT(DISTINCT order_id) As
	Total_Orders
FROM pizza_sales_data;

--Average Order Value
SELECT ROUND(SUM(total_price)/COUNT(DISTINCT order_id),2) AS
	Avg_Order_Value
FROM pizza_sales_data;

--Total Pizzas Sold
SELECT SUM(quantity) As
	Total_Pizzas_Sold
FROM pizza_sales_data;

--Average Pizzas Per Order(Cast Change Data Type)
SELECT 
CAST(
	CAST(SUM(quantity) AS DECIMAL(10,2))/CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) 
AS DECIMAL(10,2)) As Avg_PizzaPer_Order
FROM pizza_sales_data;

---ANALYSIS PART---

--Monthly Trend for Total Revenue
SELECT  
	TO_CHAR(order_date, 'MONTH') AS Month,
	SUM(total_price) AS Total_Revenue
	FROM pizza_sales_data
GROUP BY TO_CHAR(order_date, 'MONTH');

--Daily Order Trend
SELECT  
	TO_CHAR(order_date, 'DAY') AS Day,
	COUNT(DISTINCT order_id) AS Total_Revenue
	FROM pizza_sales_data
GROUP BY TO_CHAR(order_date, 'DAY');

--Percent Of Sales By Pizza Category
SELECT pizza_category,
	SUM(total_price) AS Total_Revenue,
	ROUND(SUM(total_price)*100/
	(SELECT SUM(total_price) FROM pizza_sales_data),2) AS PCT
FROM pizza_sales_data
group by pizza_category;

--Percent Of Sales By Month
SELECT TO_CHAR(order_date, 'MONTH') AS Month,
	SUM(total_price) AS Total_Revenue,
	ROUND(SUM(total_price)*100/
	(SELECT SUM(total_price) FROM pizza_sales_data),2) AS PCT
FROM pizza_sales_data
group by TO_CHAR(order_date, 'MONTH');

--Percent Of Sales Pizza Size
SELECT  pizza_size,
		SUM(total_price) AS Total_Sales,
		ROUND(SUM(total_price)*100/
		(SELECT SUM(total_price)FROM pizza_sales_data),2) AS PCT
		FROM pizza_sales_data
GROUP BY pizza_size;

--Total Pizzas Sold by  Pizza Size and Category
SELECT   pizza_category, pizza_size,
		COUNT(quantity) AS Sales_Unit
		FROM pizza_sales_data
GROUP BY pizza_category,pizza_size
ORDER BY pizza_category ASC;

--Revenue By Pizza Name
SELECT   pizza_name,
		SUM(total_price) AS Total_Revenue
		FROM pizza_sales_data
GROUP BY pizza_name ORDER BY pizza_name ASC;

--Top 5 Pizza By Revenue
SELECT   pizza_name,
		SUM(total_price) AS Total_Revenue
		FROM pizza_sales_data
GROUP BY pizza_name 
ORDER BY Total_Revenue DESC
LIMIT 5;

--Bottom 5 Pizza By Revenue
SELECT   pizza_name,
		SUM(total_price) AS Total_Revenue
		FROM pizza_sales_data
GROUP BY pizza_name ORDER BY Total_Revenue ASC
LIMIT 5;

--Top 5 Pizza by order
SELECT   pizza_name,
		COUNT(DISTINCT order_id) AS Total_Order
		FROM pizza_sales_data
GROUP BY pizza_name ORDER BY Total_Order DESC
LIMIT 5;

--Worst 5 Pizza by order
SELECT   pizza_name,
		COUNT(DISTINCT order_id) AS Total_Order
		FROM pizza_sales_data
GROUP BY pizza_name ORDER BY Total_Order ASC
LIMIT 5;

--Top 5 Pizza by Quantity Sold
SELECT   pizza_name,
		SUM(quantity) AS Quantity_Sold
		FROM pizza_sales_data
GROUP BY pizza_name ORDER BY Quantity_Sold DESC
LIMIT 5;

--Bottom 5 Pizza by Quantity Sold
SELECT   pizza_name,
		SUM(quantity) AS Quantity_Sold
		FROM pizza_sales_data
GROUP BY pizza_name ORDER BY Quantity_Sold ASC
LIMIT 5;