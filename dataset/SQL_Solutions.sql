-- SQL Training Solutions Key

-- MODULE 0: DATA QUALITY & PROFILING
-- 1. Find Orders with non-existent Customers (Orphans)
SELECT o.OrderID, o.CustomerID
FROM Orders o
LEFT JOIN Customers c ON o.CustomerID = c.CustomerID
WHERE c.CustomerID IS NULL;

-- 2. Check for Duplicate Orders
SELECT OrderID, COUNT(*)
FROM Orders
GROUP BY OrderID
HAVING COUNT(*) > 1;

-- 3. Standardize Region Names (Preview)
SELECT DISTINCT Region, 
       INITCAP(Region) as StandardizedRegion
FROM Orders;


-- MODULE 1: FOUNDATIONS
-- 1. List unique Product Categories
SELECT DISTINCT Category 
FROM Products;

-- 2. Orders in 2024 from 'East' (Handling dirty data with UPPER)
SELECT * 
FROM Orders
WHERE YEAR(OrderDate) = 2024 
  AND UPPER(Region) = 'EAST';


-- MODULE 2: AGGREGATION
-- 1. Total Sales Amount per Category
-- Note: Requires JOIN to get Category
SELECT p.Category, SUM(o.SalesAmount) as TotalSales
FROM Orders o
JOIN Products p ON o.ProductID = p.ProductID
GROUP BY p.Category;

-- 2. Regions with > 2 Orders
SELECT UPPER(Region) as Region, COUNT(OrderID) as OrderCount
FROM Orders
GROUP BY UPPER(Region)
HAVING COUNT(OrderID) > 2;


-- MODULE 3: ANALYSIS & JOINS
-- 1. Calculate Profit per Order
SELECT 
    o.OrderID, 
    (o.SalesAmount - (o.Quantity * p.UnitCost)) as Profit
FROM Orders o
JOIN Products p ON o.ProductID = p.ProductID;

-- 2. List all Customers and their Order Counts (including 0)
SELECT c.CustomerName, COUNT(o.OrderID) as TotalOrders
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerName;


-- MODULE 4: ADVANCED ANALYTICS
-- 1. Deduplicate Orders (Keep first occurrence)
WITH CTE_Dedup AS (
    SELECT *,
           ROW_NUMBER() OVER(PARTITION BY OrderID ORDER BY OrderDate) as rn
    FROM Orders
)
SELECT * FROM CTE_Dedup WHERE rn = 1;

-- 2. Rank Top Products by Sales in each Region
WITH ProductSales AS (
    SELECT 
        UPPER(o.Region) as Region,
        p.ProductName,
        SUM(o.SalesAmount) as TotalSales
    FROM Orders o
    JOIN Products p ON o.ProductID = p.ProductID
    GROUP BY UPPER(o.Region), p.ProductName
)
SELECT 
    Region,
    ProductName,
    TotalSales,
    RANK() OVER(PARTITION BY Region ORDER BY TotalSales DESC) as RankVal
FROM ProductSales;


-- CAPSTONE PART A: CLEAN DATA EXTRACTION
-- Extract a clean dataset for Power BI (Removing duplicates & orphans)
SELECT 
    o.OrderID,
    o.OrderDate,
    c.CustomerName,
    p.Category,
    p.SubCategory,
    INITCAP(o.Region) as Region,
    o.Quantity,
    o.SalesAmount,
    (o.SalesAmount - (o.Quantity * p.UnitCost)) as Profit
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID -- Inner Join removes customer orphans
JOIN Products p ON o.ProductID = p.ProductID -- Inner Join removes product orphans
WHERE o.OrderID IN ( -- naive dedup filter or use DISTINCT if rows are exact dupes
             SELECT OrderID FROM Orders GROUP BY OrderID HAVING COUNT(*) >= 1
)
-- Note: A better dedup approach uses the Window Function filtered view
-- but for simplicity, the Inner Joins clean the Orphans. 
-- To handle duplicates strictly, querying from a clean CTE is best:
/*
*/
WITH CleanOrders AS (
    SELECT * FROM (
        SELECT *, ROW_NUMBER() OVER(PARTITION BY OrderID ORDER BY OrderDate) as rn
        FROM Orders
    ) sub WHERE rn = 1
)
SELECT * FROM CleanOrders;


-- LEETCODE PROBLEMS
-- 197. Rising Temperature
-- Write a solution to find all dates' id with higher temperatures compared to its previous dates (yesterday).
SELECT w1.id
FROM Weather w1
JOIN Weather w2 ON w1.recordDate = DATE_ADD(w2.recordDate, INTERVAL 1 DAY)
WHERE w1.temperature > w2.temperature;

