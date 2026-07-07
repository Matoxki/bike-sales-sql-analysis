SELECT *
FROM Sales_data;


-- DATA CLEANING AND PREPARATION
-- To ensure the analysis is accurate and ready for decision-making, I performed the following data hygiene steps
--  	Missing Values: The dataset was remarkably complete. There were zero missing values across all 113,036 rows.
-- 		Data Type Formatting: Converted the Date column into standardized datetime objects to allow for accurate time-series trending.

-- Convert the Date column from a string to a proper MySQL DATE type, We can use this but it involves altering the entire table. Not every organiztion allows Write permission.
ALTER TABLE sales_data
MODIFY COLUMN Date DATE;


-- Create a clean View to act as our "Single Source of Truth" This will be our final table 
CREATE VIEW Cleaned_Sales AS
SELECT DISTINCT -- Deduplication: I identified 1,000 exact duplicate records, which were excluded from this view (via SELECT DISTINCT) to prevent artificially inflating revenue and profit figures.
    CAST(Date AS DATE) AS Order_Date, -- Ensures proper date formatting
    Day,
    Month,
    Year,
    Customer_Age,
    Age_Group,
    Customer_Gender,
    Country,
    State,
    Product_Category,
    Sub_Category,
    Product,
    Order_Quantity,
    Unit_Cost,
    Unit_Price,
    Profit,
    Cost,
    Revenue
FROM 
    sales_data;
  
  
-- GENERATING INSIGHTS 
-- Identifies which high-level category drives the top line
-- While accessories and clothing generate consistent transaction volume, Bikes are the undeniable primary driver of both total revenue and overall profit.
    SELECT 
    Product_Category, 
    SUM(Revenue) AS Total_Revenue
FROM 
    Cleaned_Sales
GROUP BY 
    Product_Category
ORDER BY 
    Total_Revenue DESC;
    
-- Highlights geographic strongholds and underperforming markets
-- The United States is the overwhelming leader in sales, generating over $27.7 million in total revenue, followed by Australia ($21.1 million) and the United Kingdom ($10.5 million)
SELECT 
    Country, 
    SUM(Profit) AS Total_Profit
FROM 
    Cleaned_Sales
GROUP BY 
    Country
ORDER BY 
    Total_Profit DESC;
    
-- Top 10 Highest Performing Products
-- As the chart illustrates, your product performance is heavily anchored by the Mountain-200 bicycle line. 
-- Specifically, the Mountain-200 Black, 38 is the single most profitable item, generating over $1.3 million in total profit.
    SELECT 
    Product, 
    SUM(Profit) AS Total_Profit
FROM 
    Cleaned_Sales
GROUP BY 
    Product
ORDER BY 
    Total_Profit DESC
LIMIT 10;
    

-- IDENTIFYING TRENDS 
-- Monthly Revenue Trends Over Years
-- This exposes seasonality, growth trajectories, and category spikes over time
    SELECT 
    Year, 
    Month, 
    Product_Category, 
    SUM(Revenue) AS Total_Revenue
FROM 
    Cleaned_Sales
GROUP BY 
    Year, 
    Month, 
    Product_Category
ORDER BY 
    Year ASC, 
    -- Custom sort to keep months in chronological rather than alphabetical order
    CASE Month 
        WHEN 'January' THEN 1 WHEN 'February' THEN 2 WHEN 'March' THEN 3 
        WHEN 'April' THEN 4 WHEN 'May' THEN 5 WHEN 'June' THEN 6 
        WHEN 'July' THEN 7 WHEN 'August' THEN 8 WHEN 'September' THEN 9 
        WHEN 'October' THEN 10 WHEN 'November' THEN 11 WHEN 'December' THEN 12 
    END ASC;
    
SELECT *
FROM Cleaned_Sales;

/*
STRATEGIC RECOMMENDATIONS
Double Down on High-End Mountain Bikes: The Mountain-200 series (across different colors and sizes) absolutely dominates the top profit slots. 
Marketing spend and inventory priority should heavily favor this specific product line.
Accessory Cross-Selling (The Helmet Strategy): The Sport-100 Helmet, Red is the only non-bike product in the top 5 most profitable items. 
Because helmets yield such high aggregate profit, you should implement strict bundling strategies (e.g., offering a slight discount on the helmet when a customer purchases a Mountain-200 bike) to drive up the average order value.
Investigate the European Market Gap: The US and Australia are performing exceptionally well. European countries (Germany, France, UK) represent a massive, relatively untapped ceiling for growth. 
Conduct localized market research to determine if the gap is due to supply chain constraints, pricing, or local brand awareness.
/*

/*
Another standout trend is the performance of the Sport-100 Helmets. 
Despite being accessories with much lower individual unit prices compared to high-end bikes, the Red, Black, and Blue helmets all made the top 10 list. 
They consistently pull in between $1.04 million and $1.19 million each in pure profit, proving their immense value through high sales volume.
*/


-- ============================================================
-- SELF-STUDY SKILL TEST: FURTHER INSIGHT QUESTIONS
-- ============================================================

-- WHAT WE WILL DERIVE FROM THIS DATA USING SQL QUERIES 


-- 0. Aggregate MIN, MAX, AVG, STDEV Details on columns
-- 1. What country has the most total order quantity over the years
-- 2. What year had the most and least order quantity
-- 3. What year had the most and least revenue
-- 4. Which product had the most order quantity in 2015, and in which countries did this occur
-- 5. Which product brought the most revenue in Canada in 2014
-- 6. Which gender orders more in the United States
-- 7. Which age group has the most orders per product in Australia
-- 8. What product do Youth men in Germany purchase the most
-- 9. What product do Adult women in the United States purchase the most

SELECT DISTINCT Age_Group
FROM sales;

SELECT DISTINCT YEAR
FROM sales;


SELECT AVG(Customer_Age), MAX(Revenue), MIN(Revenue), MAX(Order_Quantity), MIN(Order_Quantity)
FROM sales;

--  1. Country with the most total order of bikes over the years

SELECT Country, SUM(Order_Quantity)
FROM sales
GROUP BY Country
ORDER BY SUM(Order_Quantity) DESC
LIMIT 1;

-- 2. What year had the most and least order quantity
-- Maximum total order sale Year is 2014 with 379585 orders
SELECT YEAR(`Date`), SUM(Order_Quantity) AS sum_order
FROM sales
GROUP BY YEAR(`Date`)
ORDER BY sum_order DESC
;

-- MInimum total order quantity year 2011 with 5260 sales
SELECT YEAR(`Date`), SUM(Order_Quantity) AS sum_order
FROM sales
GROUP BY YEAR(`Date`)
ORDER BY sum_order ASC
LIMIT 1;

-- 3. what year had the most and least revenue
-- 2015 With maximum total revenue 20023991 and 2011 with 8964888

SELECT YEAR(`Date`), SUM(Revenue)
FROM sales
GROUP BY YEAR(`Date`)
ORDER BY SUM(Revenue) DESC
;

-- 4. Which product had the most order quantity in 2015 and showing the countries where it happened
#'Patch Kit/8 Patches', 'United States', '12445'
#'Water Bottle - 30 oz.', 'United States', '12066'
#'Mountain Tire Tube', 'United States', '9062'
#'Patch Kit/8 Patches', 'Australia', '6727'
#'Water Bottle - 30 oz.', 'Australia', '6685'

SELECT Product, Country,  SUM(Order_Quantity) AS ord_qty
FROM sales
WHERE YEAR = 2015
GROUP BY Product, Country
ORDER BY ord_qty DESC
;

-- 5. Which product brings the most revenue in 2014 from canada
-- Product with the highest revenue 'Sport-100 Helmet, Blue', '70002'
SELECT Product, SUM(Revenue) AS revenue_sum
FROM sales
WHERE YEAR = 2014  AND Country = 'Canada'
GROUP BY Product
ORDER BY revenue_sum DESC
LIMIT 1;

-- 6. Which gender ORDERS more in the United States
-- Male order more with 250092 orders in total 
SELECT Customer_Gender, SUM(Order_Quantity) AS order_count
FROM sales
WHERE Country = 'United States'
GROUP BY Customer_Gender
ORDER BY order_count DESC
LIMIT 1;

-- 7. Which age group has most orders per product in Australia
-- Adults (35-64), Classic Vest, S, 32
-- Seniors (64+), Sport-100 Helmet, Black, 31
-- Youth (<25), Sport-100 Helmet, Blue, 32
-- Young Adults (25-34), Patch Kit/8 Patches, 32

SELECT 
        Age_Group, 
        Product, 
        Order_Quantity,
        -- This ranks orders from highest to lowest quantity within each age group
        ROW_NUMBER() OVER(PARTITION BY Age_Group ORDER BY Order_Quantity DESC) as rank_num
    FROM sales
    WHERE Country = 'Australia';
    
    -- We create a cte with the above 
WITH RankedSales AS (
    SELECT 
        Age_Group, 
        Product, 
        Order_Quantity,
        -- This ranks orders from highest to lowest quantity within each age group
        ROW_NUMBER() OVER(PARTITION BY Age_Group ORDER BY Order_Quantity DESC) as rank_num
    FROM sales
    WHERE Country = 'Australia'
) 
SELECT 
    Age_Group, 
    Product, 
    Order_Quantity
FROM RankedSales
WHERE rank_num = 1;


-- 8. What product do Youth men in Germany purchase the most
-- Patch Kit/8 Patches, 1404
SELECT Product, SUM(Order_Quantity)
FROM sales
WHERE Customer_Gender = 'M' AND Country = 'Germany' AND Age_Group LIKE '%Youth%'
GROUP BY Product
ORDER BY SUM(Order_Quantity) DESC
LIMIT 1;

-- 9. What product do Adult women in United States purchase the most
-- 'Water Bottle - 30 oz.', '24741'

SELECT Product, SUM(Order_Quantity)
FROM sales
WHERE Customer_Gender = 'F' AND Country = 'United States' AND Age_Group LIKE '%Adult%'
GROUP BY Product
ORDER BY SUM(Order_Quantity) DESC
LIMIT 1;
