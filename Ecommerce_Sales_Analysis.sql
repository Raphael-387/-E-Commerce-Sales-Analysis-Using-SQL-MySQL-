/*
PROJECT: E-Commerce Sales Analysis Using SQL (MySQL)
PURPOSE: Data cleaning, exploration, and business analysis.

BEFORE RUNNING:
1. Import Ecommerce_2000.csv into MySQL Workbench.
2. Name the imported table: ecommerce_2000
3. Select the database containing that table, then run this script.
4. This script creates/recreates ecommerce_clean. If you already have
   important work in ecommerce_clean, back it up before running Section 2.

NOTE:
- OrderDate is stored as text in M/D/YYYY format (for example, 5/22/2022).
- STR_TO_DATE(..., '%c/%e/%Y') converts that text to a MySQL date.
- FinalAmount is used as the sales revenue measure in this analysis.
*/

-- =========================================================
-- 1. INITIAL DATA EXPLORATION
-- =========================================================

-- Preview the source data
SELECT *
FROM ecommerce_2000
LIMIT 10;

-- Check the number of source records
SELECT COUNT(*) AS Source_Row_Count
FROM ecommerce_2000;

-- Check the source table structure
DESCRIBE ecommerce_2000;

-- Check the number of unique orders and customers
SELECT
    COUNT(DISTINCT OrderID) AS Unique_Orders,
    COUNT(DISTINCT CustomerID) AS Unique_Customers
FROM ecommerce_2000;


-- =========================================================
-- 2. DATA CLEANING: REMOVE EXACT DUPLICATE ROWS
-- =========================================================

-- Recreate the cleaned table using distinct rows
DROP TABLE IF EXISTS ecommerce_clean;

CREATE TABLE ecommerce_clean AS
SELECT DISTINCT *
FROM ecommerce_2000;

-- Compare source and cleaned row counts
SELECT
    (SELECT COUNT(*) FROM ecommerce_2000) AS Source_Rows,
    (SELECT COUNT(*) FROM ecommerce_clean) AS Cleaned_Rows,
    (SELECT COUNT(*) FROM ecommerce_2000)
      - (SELECT COUNT(*) FROM ecommerce_clean) AS Exact_Duplicate_Rows_Removed;

-- Inspect the cleaned table
SELECT *
FROM ecommerce_clean
LIMIT 10;

DESCRIBE ecommerce_clean;


-- =========================================================
-- 3. DATA QUALITY CHECKS
-- =========================================================

-- Check missing values in important analysis columns
SELECT
    SUM(CASE WHEN OrderID IS NULL OR TRIM(OrderID) = '' THEN 1 ELSE 0 END)
        AS Missing_OrderID,
    SUM(CASE WHEN CustomerID IS NULL OR TRIM(CustomerID) = '' THEN 1 ELSE 0 END)
        AS Missing_CustomerID,
    SUM(CASE WHEN OrderDate IS NULL OR TRIM(OrderDate) = '' THEN 1 ELSE 0 END)
        AS Missing_OrderDate,
    SUM(CASE WHEN ProductCategory IS NULL OR TRIM(ProductCategory) = '' THEN 1 ELSE 0 END)
        AS Missing_ProductCategory,
    SUM(CASE WHEN FinalAmount IS NULL THEN 1 ELSE 0 END)
        AS Missing_FinalAmount,
    SUM(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END)
        AS Missing_Quantity
FROM ecommerce_clean;

-- Check whether any order dates fail conversion
SELECT
    OrderDate
FROM ecommerce_clean
WHERE OrderDate IS NOT NULL
  AND TRIM(OrderDate) <> ''
  AND STR_TO_DATE(TRIM(OrderDate), '%c/%e/%Y') IS NULL;

-- Check the date range
SELECT
    MIN(STR_TO_DATE(TRIM(OrderDate), '%c/%e/%Y')) AS First_Order_Date,
    MAX(STR_TO_DATE(TRIM(OrderDate), '%c/%e/%Y')) AS Last_Order_Date
FROM ecommerce_clean;


-- =========================================================
-- 4. OVERALL BUSINESS PERFORMANCE
-- =========================================================

SELECT
    COUNT(DISTINCT OrderID) AS Total_Orders,
    COUNT(DISTINCT CustomerID) AS Unique_Customers,
    SUM(Quantity) AS Total_Units_Sold,
    ROUND(SUM(TotalAmount), 2) AS Total_Amount_Before_Adjustments,
    ROUND(SUM(FinalAmount), 2) AS Total_Revenue,
    ROUND(AVG(FinalAmount), 2) AS Average_Order_Value
FROM ecommerce_clean;


-- =========================================================
-- 5. REVENUE AND ORDERS BY PRODUCT CATEGORY
-- =========================================================

SELECT
    ProductCategory,
    COUNT(DISTINCT OrderID) AS Total_Orders,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(FinalAmount), 2) AS Total_Revenue
FROM ecommerce_clean
GROUP BY ProductCategory
ORDER BY Total_Revenue DESC;


-- =========================================================
-- 6. PRODUCT SUBCATEGORY PERFORMANCE
-- =========================================================

SELECT
    ProductSubCategory,
    COUNT(DISTINCT OrderID) AS Total_Orders,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(FinalAmount), 2) AS Total_Revenue
FROM ecommerce_clean
GROUP BY ProductSubCategory
ORDER BY Total_Revenue DESC;


-- =========================================================
-- 7. MONTHLY ORDER AND REVENUE ANALYSIS
-- =========================================================

-- Monthly orders, highest order volume first
SELECT
    DATE_FORMAT(
        MIN(STR_TO_DATE(TRIM(OrderDate), '%c/%e/%Y')),
        '%M %Y'
    ) AS Month_Name,
    COUNT(DISTINCT OrderID) AS Total_Orders
FROM ecommerce_clean
WHERE STR_TO_DATE(TRIM(OrderDate), '%c/%e/%Y') IS NOT NULL
GROUP BY
    YEAR(STR_TO_DATE(TRIM(OrderDate), '%c/%e/%Y')),
    MONTH(STR_TO_DATE(TRIM(OrderDate), '%c/%e/%Y'))
ORDER BY Total_Orders DESC;

-- Monthly revenue, highest revenue first
SELECT
    DATE_FORMAT(
        MIN(STR_TO_DATE(TRIM(OrderDate), '%c/%e/%Y')),
        '%M %Y'
    ) AS Month_Name,
    COUNT(DISTINCT OrderID) AS Total_Orders,
    ROUND(SUM(FinalAmount), 2) AS Total_Revenue
FROM ecommerce_clean
WHERE STR_TO_DATE(TRIM(OrderDate), '%c/%e/%Y') IS NOT NULL
GROUP BY
    YEAR(STR_TO_DATE(TRIM(OrderDate), '%c/%e/%Y')),
    MONTH(STR_TO_DATE(TRIM(OrderDate), '%c/%e/%Y'))
ORDER BY Total_Revenue DESC;


-- =========================================================
-- 8. CUSTOMER PERFORMANCE
-- =========================================================

-- Highest-spending customers
SELECT
    CustomerID,
    COUNT(DISTINCT OrderID) AS Total_Orders,
    ROUND(SUM(FinalAmount), 2) AS Total_Spent
FROM ecommerce_clean
GROUP BY CustomerID
ORDER BY Total_Spent DESC
LIMIT 10;

-- Average revenue per unique customer
SELECT
    ROUND(
        SUM(FinalAmount) / NULLIF(COUNT(DISTINCT CustomerID), 0),
        2
    ) AS Average_Revenue_Per_Customer
FROM ecommerce_clean;


-- =========================================================
-- 9. ORDER PATTERNS BY DAY OF WEEK
-- =========================================================

SELECT
    OrderDayOfWeek,
    COUNT(DISTINCT OrderID) AS Total_Orders,
    ROUND(SUM(FinalAmount), 2) AS Total_Revenue
FROM ecommerce_clean
GROUP BY OrderDayOfWeek
ORDER BY Total_Orders DESC;


-- =========================================================
-- 10. ADDITIONAL REVENUE CHECK
-- =========================================================

-- Compare TotalAmount and FinalAmount to understand the adjustment
SELECT
    ROUND(SUM(TotalAmount), 2) AS Total_Amount,
    ROUND(SUM(FinalAmount), 2) AS Final_Revenue,
    ROUND(SUM(TotalAmount) - SUM(FinalAmount), 2) AS Difference
FROM ecommerce_clean;

/*
END OF PROJECT SQL SCRIPT

INTERPRETATION REMINDERS:
- COUNT(DISTINCT OrderID) counts unique orders.
- SUM(FinalAmount) calculates revenue using the final amount field.
- Monthly queries group by both year and month so January in different
  years is not combined.
- CustomerID is used for customer-level analysis.
- Exact duplicate removal does not automatically resolve all possible
  data-quality issues, such as inconsistent customer names or invalid values.
*/
