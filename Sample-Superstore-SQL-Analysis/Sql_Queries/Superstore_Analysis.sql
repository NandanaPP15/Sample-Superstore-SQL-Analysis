CREATE DATABASE SQL_PROJECT;
USE SQL_PROJECT;
SHOW TABLES;
DESC sample_superstore;


-- 1. Check the first 10 records
SELECT *
FROM sample_superstore
LIMIT 10;


-- 2. Total number of records
SELECT COUNT(*) AS Total_Records
FROM sample_superstore;


-- 3. Check the number of unique regions
SELECT COUNT(DISTINCT Region) AS Total_Regions
FROM sample_superstore;


-- 4. Check the unique categories
SELECT DISTINCT Category
FROM sample_superstore;


-- 5. Check missing values
SELECT
    SUM(CASE WHEN Ship IS NULL THEN 1 ELSE 0 END) AS Missing_Ship,
    SUM(CASE WHEN Segment IS NULL THEN 1 ELSE 0 END) AS Missing_Segment,
    SUM(CASE WHEN Country IS NULL THEN 1 ELSE 0 END) AS Missing_Country,
    SUM(CASE WHEN City IS NULL THEN 1 ELSE 0 END) AS Missing_City,
    SUM(CASE WHEN State IS NULL THEN 1 ELSE 0 END) AS Missing_State,
    SUM(CASE WHEN Postal IS NULL THEN 1 ELSE 0 END) AS Missing_Postal,
    SUM(CASE WHEN Region IS NULL THEN 1 ELSE 0 END) AS Missing_Region,
    SUM(CASE WHEN Category IS NULL THEN 1 ELSE 0 END) AS Missing_Category,
    SUM(CASE WHEN `Sub` IS NULL THEN 1 ELSE 0 END) AS Missing_Sub,
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS Missing_Sales,
    SUM(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END) AS Missing_Quantity,
    SUM(CASE WHEN Discount IS NULL THEN 1 ELSE 0 END) AS Missing_Discount,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS Missing_Profit
FROM sample_superstore;


-- 1: OVERALL BUSINESS PERFORMANCE
SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    AVG(Discount) AS Average_Discount
FROM sample_superstore;


-- 2: CUSTOMER SEGMENT ANALYSIS
SELECT Segment,COUNT(*) AS Total_Records
FROM sample_superstore
GROUP BY Segment
ORDER BY Total_Records DESC;

-- 3: REGIONAL RECORD ANALYSIS
SELECT Region,COUNT(*) AS Total_Records
FROM sample_superstore
GROUP BY Region
ORDER BY Total_Records DESC;



-- 4: REGIONAL SALES ANALYSIS
SELECT Region,ROUND(SUM(Sales), 2) AS Total_Sales
FROM sample_superstore
GROUP BY Region
ORDER BY Total_Sales DESC;


-- 5: REGIONAL PROFIT ANALYSIS
SELECT Region,ROUND(SUM(Profit), 2) AS Total_Profit
FROM sample_superstore
GROUP BY Region
ORDER BY Total_Profit DESC;


-- 6: SALES BY CUSTOMER SEGMENT
SELECT Segment,ROUND(SUM(Sales), 2) AS Total_Sales
FROM sample_superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- 7: PROFIT BY CUSTOMER SEGMENT
SELECT Segment,ROUND(SUM(Profit), 2) AS Total_Profit
FROM sample_superstore
GROUP BY Segment
ORDER BY Total_Profit DESC;




-- 8: CATEGORY-WISE SALES
SELECT Category,ROUND(SUM(Sales), 2) AS Total_Sales
FROM sample_superstore
GROUP BY Category
ORDER BY Total_Sales DESC;


-- 9: SUB-CATEGORY PROFIT ANALYSIS
SELECT`Sub`,ROUND(SUM(Profit), 2) AS Total_Profit
FROM sample_superstore
GROUP BY `Sub`
ORDER BY Total_Profit DESC;




-- 10: SHIPPING MODE PERFORMANCE
SELECT Ship,ROUND(SUM(Sales), 2) AS Total_Sales,
ROUND(SUM(Profit), 2) AS Total_Profit
FROM sample_superstore
GROUP BY Ship
ORDER BY Total_Sales DESC;


-- 11: TOP 10 STATES BY SALES
SELECT State,ROUND(SUM(Sales), 2) AS Total_Sales
FROM sample_superstore
GROUP BY State
ORDER BY Total_Sales DESC
LIMIT 10;


-- 12: TOP 10 CITIES BY PROFIT
SELECT City,State,ROUND(SUM(Profit), 2) AS Total_Profit
FROM sample_superstore
GROUP BY City, State
ORDER BY Total_Profit DESC
LIMIT 10;


-- 13: CATEGORY-WISE QUANTITY ANALYSIS
SELECT Category,SUM(Quantity) AS Total_Quantity
FROM sample_superstore
GROUP BY Category
ORDER BY Total_Quantity DESC;


-- 14: AVERAGE DISCOUNT BY CATEGORY
SELECT Category,ROUND(AVG(Discount), 2) AS Average_Discount
FROM sample_superstore
GROUP BY Category
ORDER BY Average_Discount DESC;


-- 15: PROFITABLE AND LOSS-MAKING RECORDS
SELECT 'Profitable' AS Profit_Status,COUNT(*) AS Total_Records
FROM sample_superstore
WHERE Profit > 0
UNION ALL
SELECT 'Loss', COUNT(*)
FROM sample_superstore
WHERE Profit < 0
UNION ALL
SELECT 'No Profit No Loss', COUNT(*)
FROM sample_superstore
WHERE Profit = 0;


-- 16: CATEGORY-WISE PROFIT MARGIN

SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin
FROM sample_superstore
GROUP BY Category
ORDER BY Profit_Margin DESC;


-- 17: SALES ABOVE THE OVERALL AVERAGE
SELECT City,State,Sales,Profit
FROM sample_superstore
WHERE Sales > (SELECT AVG(Sales)
               FROM sample_superstore)
ORDER BY Sales DESC
LIMIT 10;


-- 18: SUB-CATEGORIES WITH ABOVE-AVERAGE PROFIT
SELECT`Sub`,ROUND(AVG(Profit), 2) AS Average_Profit
FROM sample_superstore
GROUP BY `Sub`
HAVING AVG(Profit) > (SELECT AVG(Profit)
                      FROM sample_superstore)
ORDER BY Average_Profit DESC;


-- 19: REGIONAL AVERAGE SALES ANALYSIS

SELECT Region,ROUND(AVG(Sales), 2) AS Average_Regional_Sales
FROM sample_superstore
GROUP BY Region
HAVING AVG(Sales) > (SELECT AVG(Sales)
                     FROM sample_superstore)
ORDER BY Average_Regional_Sales DESC;



-- QUERY 20: TOP 5 SUB-CATEGORIES BY SALES

SELECT `Sub`,ROUND(SUM(Sales), 2) AS Total_Sales
FROM sample_superstore
GROUP BY `Sub`
ORDER BY Total_Sales DESC
LIMIT 5;


-- 21: TOP 10 STATES BY PROFIT
SELECT State,ROUND(SUM(Profit), 2) AS Total_Profit
FROM sample_superstore
GROUP BY State
ORDER BY Total_Profit DESC
LIMIT 10;


-- 22: REGION-WISE AVERAGE PROFIT
SELECT Region,ROUND(AVG(Profit), 2) AS Average_Profit
FROM sample_superstore
GROUP BY Region
ORDER BY Average_Profit DESC;


-- 23: CATEGORIES WITH SALES ABOVE 700000
SELECT Category,ROUND(SUM(Sales), 2) AS Total_Sales
FROM sample_superstore
GROUP BY Category
HAVING SUM(Sales) > 700000
ORDER BY Total_Sales DESC;

-- 24: STATES WITH AVERAGE DISCOUNT ABOVE 20%
SELECT State,ROUND(AVG(Discount) * 100, 2) AS Average_Discount_Percentage
FROM sample_superstore
GROUP BY State
HAVING AVG(Discount) > 0.20
ORDER BY Average_Discount_Percentage DESC;

-- 25: SALES BY REGION AND CATEGORY
SELECT Region,Category,ROUND(SUM(Sales), 2) AS Total_Sales
FROM sample_superstore
GROUP BY Region, Category
ORDER BY Region, Total_Sales DESC;
