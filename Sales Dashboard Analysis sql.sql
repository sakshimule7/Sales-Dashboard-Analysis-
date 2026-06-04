create database sales;
use sales;

SHOW TABLES;

SELECT * FROM superstore
LIMIT 10;

#Total Sales
SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore;

#Total Profit
select round(sum(profit),2) as total_profit
from superstore;

#Total Orders
SELECT COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM superstore;

#Total Sales by Region
SELECT Region,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;

#Top 10 Selling Products
SELECT `Product Name`,
       ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;

#Monthly Sales Trend
SELECT DATE_FORMAT(STR_TO_DATE(`Order Date`, '%d-%m-%Y'), '%Y-%m') AS Month,
round(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY MONTH
ORDER BY Month
limit 5;

#Most Profitable Category
SELECT Category,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Category
ORDER BY Total_Profit DESC;

#Top 5 Cities by Sales
SELECT City,
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY City
ORDER BY Total_Sales DESC
LIMIT 5;

#Bottom 5 Cities by Profit
SELECT city,
ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore
GROUP BY City
ORDER BY Total_Profit ASC
LIMIT 5;

#Sales by Category and Segment
SELECT Category , Segment,
ROUND(SUM(sales),2) AS Total_Sales
FROM superstore
GROUP BY Category , Segment
ORDER BY Total_Sales
limit 5;

#Segment-wise Profit
SELECT segment,
sum(profit) as total_profit
from superstore 
group by segment
order by total_profit;

#Sales by Ship Mode
select `ship mode`,
round(sum(sales),2) as total_sales
from superstore
group by `ship mode`
order by total_sales;