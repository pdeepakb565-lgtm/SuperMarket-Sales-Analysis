
USE Sales_Analytics;
GO

-- Check total records
SELECT COUNT(*) AS Total_Transactions
FROM dbo.[SuperMarket Analysis];

-- Display first 10 records
SELECT TOP 10 *
FROM dbo.[SuperMarket Analysis];


-- QUERY 2: Overall Sales Performance

SELECT
    COUNT(*) AS Total_Transactions,
    SUM(Quantity) AS Total_Quantity_Sold,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    ROUND(AVG(Sales), 2) AS Average_Sales,
    ROUND(AVG(Rating), 2) AS Average_Customer_Rating
FROM dbo.[SuperMarket Analysis];


-- QUERY 3: Product Line Performance

SELECT
    Product_line,
    COUNT(*) AS Total_Transactions,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(Sales), 2) AS Total_Revenue
FROM dbo.[SuperMarket Analysis]
GROUP BY Product_line
ORDER BY Total_Revenue DESC;


-- QUERY 4: Branch Performance

SELECT
    Branch,
    COUNT(*) AS Total_Transactions,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    ROUND(AVG(Sales), 2) AS Average_Sales
FROM dbo.[SuperMarket Analysis]
GROUP BY Branch
ORDER BY Total_Revenue DESC;


-- QUERY 5: City Performance

SELECT
    City,
    COUNT(*) AS Total_Transactions,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(Sales), 2) AS Total_Revenue
FROM dbo.[SuperMarket Analysis]
GROUP BY City
ORDER BY Total_Revenue DESC;


-- QUERY 6: Customer Type Analysis

SELECT
    Customer_type,
    COUNT(*) AS Total_Transactions,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    ROUND(AVG(Sales), 2) AS Average_Sales
FROM dbo.[SuperMarket Analysis]
GROUP BY Customer_type
ORDER BY Total_Revenue DESC;


-- QUERY 7: Gender-wise Sales Analysis

SELECT
    Gender,
    COUNT(*) AS Total_Transactions,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    ROUND(AVG(Sales), 2) AS Average_Sales
FROM dbo.[SuperMarket Analysis]
GROUP BY Gender
ORDER BY Total_Revenue DESC;


-- QUERY 8: Payment Method Analysis

SELECT
    Payment,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    ROUND(AVG(Sales), 2) AS Average_Sales
FROM dbo.[SuperMarket Analysis]
GROUP BY Payment
ORDER BY Total_Revenue DESC;


-- QUERY 9: Monthly Sales Trend

SELECT
    MONTH(Date) AS Sales_Month,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(Sales), 2) AS Monthly_Revenue
FROM dbo.[SuperMarket Analysis]
GROUP BY MONTH(Date)
ORDER BY Sales_Month;


-- QUERY 10: Daily Sales Performance

SELECT
    DATENAME(WEEKDAY, Date) AS Sales_Day,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(Sales), 2) AS Total_Revenue
FROM dbo.[SuperMarket Analysis]
GROUP BY DATENAME(WEEKDAY, Date),
         DATEPART(WEEKDAY, Date)
ORDER BY DATEPART(WEEKDAY, Date);

