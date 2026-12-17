
--Total number of rows
SELECT COUNT(*) AS TotalRows
FROM dbo.sales_data_sample;

--Check column data types
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'sales_data_sample'
ORDER BY ORDINAL_POSITION;

--Validate the dates
SELECT
    ORDERDATE,
    MONTH_ID,
    YEAR_ID,
    MONTH(ORDERDATE) AS ExtractedMonth,
    YEAR(ORDERDATE) AS ExtractedYear,
    CASE
        WHEN MONTH(ORDERDATE) = MONTH_ID
         AND YEAR(ORDERDATE) = YEAR_ID
        THEN 'Match'
        ELSE 'Mismatch'
    END AS DateValidation
FROM dbo.sales_data_sample
WHERE MONTH(ORDERDATE) <> MONTH_ID
   OR YEAR(ORDERDATE) <> YEAR_ID;

--SQL Sales Analysis
USE [Sales Analysis];
GO

SELECT
    COUNT(*) AS TotalOrderLines,
    COUNT(DISTINCT ORDERNUMBER) AS UniqueOrders,
    SUM(QUANTITYORDERED) AS UnitsSold,
    CAST(SUM(SALES) AS DECIMAL(18, 2)) AS TotalRecordedSales,
    COUNT(DISTINCT CUSTOMERNAME) AS UniqueCustomers
FROM dbo.sales_data_sample;

--Check missing values
SELECT
    COUNT(*) AS TotalRows,
    SUM(CASE WHEN ADDRESSLINE2 IS NULL
              OR LTRIM(RTRIM(ADDRESSLINE2)) = ''
             THEN 1 ELSE 0 END) AS MissingAddressLine2,
    SUM(CASE WHEN STATE IS NULL
              OR LTRIM(RTRIM(STATE)) = ''
             THEN 1 ELSE 0 END) AS MissingState,
    SUM(CASE WHEN TERRITORY IS NULL
              OR LTRIM(RTRIM(TERRITORY)) = ''
             THEN 1 ELSE 0 END) AS MissingTerritory,
    SUM(CASE WHEN POSTALCODE IS NULL
              OR LTRIM(RTRIM(POSTALCODE)) = ''
             THEN 1 ELSE 0 END) AS MissingPostalCode
FROM dbo.sales_data_sample;

--Validate numeric values
SELECT
    COUNT(*) AS TotalRows,

    SUM(CASE
        WHEN QUANTITYORDERED <= 0
        THEN 1 ELSE 0
    END) AS InvalidQuantityRows,

    SUM(CASE
        WHEN PRICEEACH <= 0
        THEN 1 ELSE 0
    END) AS InvalidPriceRows,

    SUM(CASE
        WHEN SALES <= 0
        THEN 1 ELSE 0
    END) AS InvalidSalesRows,

    SUM(CASE
        WHEN SALES IS NULL
          OR QUANTITYORDERED IS NULL
          OR PRICEEACH IS NULL
        THEN 1 ELSE 0
    END) AS MissingNumericRows

FROM dbo.sales_data_sample;

--Check duplicate records
SELECT
    ORDERNUMBER,
    ORDERLINENUMBER,
    COUNT(*) AS DuplicateCount
FROM dbo.sales_data_sample
GROUP BY
    ORDERNUMBER,
    ORDERLINENUMBER
HAVING COUNT(*) > 1;

--Check Sales Calculation
SELECT TOP 20
    ORDERNUMBER,
    ORDERLINENUMBER,
    QUANTITYORDERED,
    PRICEEACH,
    SALES,
    ROUND(
        QUANTITYORDERED * PRICEEACH, 2
    ) AS CalculatedSales,
    ROUND(
        SALES - (QUANTITYORDERED * PRICEEACH), 2
    ) AS Difference
FROM dbo.sales_data_sample
WHERE ABS(
    SALES - (QUANTITYORDERED * PRICEEACH)
) > 0.02
ORDER BY ABS(
    SALES - (QUANTITYORDERED * PRICEEACH)
) DESC;

--Validate sales calculation
SELECT TOP 20
    ORDERNUMBER,
    ORDERLINENUMBER,
    QUANTITYORDERED,
    PRICEEACH,
    SALES,
    ROUND(QUANTITYORDERED * PRICEEACH, 2)
        AS CalculatedSales,
    ROUND(
        SALES - (QUANTITYORDERED * PRICEEACH), 2
    ) AS Difference
FROM dbo.sales_data_sample
WHERE ABS(
    SALES - (QUANTITYORDERED * PRICEEACH)
) > 0.02
ORDER BY ABS(
    SALES - (QUANTITYORDERED * PRICEEACH)
) DESC;

--Check whether discrepancy is widespread
SELECT
    COUNT(*) AS TotalRows,
    SUM(CASE
        WHEN ABS(
            SALES - (QUANTITYORDERED * PRICEEACH)
        ) > 0.02
        THEN 1 ELSE 0
    END) AS RowsWithDifference,
    SUM(SALES) AS TotalRecordedSales,
    SUM(QUANTITYORDERED * PRICEEACH)
        AS TotalCalculatedSales
FROM dbo.sales_data_sample;

--Comparing all line for order 10322
SELECT
    ORDERNUMBER,
    ORDERLINENUMBER,
    QUANTITYORDERED,
    PRICEEACH,
    SALES,
    PRODUCTCODE,
    PRODUCTLINE
FROM dbo.sales_data_sample
WHERE ORDERNUMBER = 10322
ORDER BY ORDERLINENUMBER;

--SQL Sales Analysis
--Calculate overall business KPIs
SELECT
    COUNT(*) AS TotalOrderLines,
    COUNT(DISTINCT ORDERNUMBER) AS UniqueOrders,
    SUM(QUANTITYORDERED) AS UnitsSold,
    CAST(SUM(SALES) AS DECIMAL(18, 2)) AS TotalRecordedSales,
    COUNT(DISTINCT CUSTOMERNAME) AS UniqueCustomers
FROM dbo.sales_data_sample;

--1.Analyze Monthly Sales Trend

SELECT
    YEAR(ORDERDATE) AS SalesYear,
    MONTH(ORDERDATE) AS SalesMonth,
    DATENAME(MONTH, ORDERDATE) AS MonthName,
    COUNT(DISTINCT ORDERNUMBER) AS TotalOrders,
    SUM(QUANTITYORDERED) AS UnitsSold,
    CAST(SUM(SALES) AS DECIMAL(18, 2)) AS TotalSales
FROM dbo.sales_data_sample
GROUP BY
    YEAR(ORDERDATE),
    MONTH(ORDERDATE),
    DATENAME(MONTH, ORDERDATE)
ORDER BY
    SalesYear,
    SalesMonth;

--2.Find Highest Sales Month

SELECT TOP 1
    YEAR(ORDERDATE) AS SalesYear,
    MONTH(ORDERDATE) AS SalesMonth,
    DATENAME(MONTH, ORDERDATE) AS MonthName,
    COUNT(DISTINCT ORDERNUMBER) AS TotalOrders,
    SUM(QUANTITYORDERED) AS UnitsSold,
    CAST(SUM(SALES) AS DECIMAL(18, 2)) AS TotalSales
FROM dbo.sales_data_sample
GROUP BY
    YEAR(ORDERDATE),
    MONTH(ORDERDATE),
    DATENAME(MONTH, ORDERDATE)
ORDER BY
    SUM(SALES) DESC;

--3. Find Highest Sales Year

SELECT
    YEAR(ORDERDATE) AS SalesYear,
    COUNT(DISTINCT ORDERNUMBER) AS TotalOrders,
    SUM(QUANTITYORDERED) AS UnitsSold,
    CAST(SUM(SALES) AS DECIMAL(18, 2)) AS TotalSales
FROM dbo.sales_data_sample
GROUP BY YEAR(ORDERDATE)
ORDER BY TotalSales DESC;

--4. Product Line Performance

SELECT
    PRODUCTLINE AS ProductLine,
    COUNT(DISTINCT ORDERNUMBER) AS TotalOrders,
    SUM(QUANTITYORDERED) AS UnitsSold,
    CAST(SUM(SALES) AS DECIMAL(18, 2)) AS TotalSales,
    CAST(
        100.0 * SUM(SALES) /
        SUM(SUM(SALES)) OVER ()
        AS DECIMAL(5, 2)
    ) AS SalesPercentage
FROM dbo.sales_data_sample
GROUP BY PRODUCTLINE
ORDER BY SUM(SALES) DESC;

--5. Country Sales Analysis

SELECT TOP 10
    COUNTRY AS Country,
    COUNT(DISTINCT ORDERNUMBER) AS TotalOrders,
    COUNT(DISTINCT CUSTOMERNAME) AS UniqueCustomers,
    SUM(QUANTITYORDERED) AS UnitsSold,
    CAST(SUM(SALES) AS DECIMAL(18, 2)) AS TotalSales
FROM dbo.sales_data_sample
GROUP BY COUNTRY
ORDER BY SUM(SALES) DESC;

--6. Top 10 Customers

SELECT TOP 10
    CUSTOMERNAME AS CustomerName,
    COUNTRY AS Country,
    COUNT(DISTINCT ORDERNUMBER) AS TotalOrders,
    SUM(QUANTITYORDERED) AS UnitsPurchased,
    CAST(SUM(SALES) AS DECIMAL(18, 2)) AS TotalSales
FROM dbo.sales_data_sample
GROUP BY
    CUSTOMERNAME,
    COUNTRY
ORDER BY SUM(SALES) DESC;

--7. Analyze Order Status

SELECT
    STATUS AS OrderStatus,
    COUNT(DISTINCT ORDERNUMBER) AS TotalOrders,
    SUM(QUANTITYORDERED) AS UnitsOrdered,
    CAST(SUM(SALES) AS DECIMAL(18, 2)) AS TotalSales
FROM dbo.sales_data_sample
GROUP BY STATUS
ORDER BY TotalOrders DESC;

--8. Deal-size analysis

SELECT
    DEALSIZE AS DealSize,
    COUNT(DISTINCT ORDERNUMBER) AS TotalOrders,
    SUM(QUANTITYORDERED) AS UnitsSold,
    CAST(SUM(SALES) AS DECIMAL(18, 2)) AS TotalSales,
    CAST(
        100.0 * SUM(SALES) / SUM(SUM(SALES)) OVER ()
        AS DECIMAL(5, 2)
    ) AS SalesPercentage
FROM dbo.sales_data_sample
GROUP BY DEALSIZE
ORDER BY SUM(SALES) DESC;

--9. Best and Worst Performing Orders

SELECT
    PRODUCTCODE AS ProductCode,
    PRODUCTLINE AS ProductLine,
    COUNT(DISTINCT ORDERNUMBER) AS TotalOrders,
    SUM(QUANTITYORDERED) AS UnitsSold,
    CAST(SUM(SALES) AS DECIMAL(18, 2)) AS TotalSales
FROM dbo.sales_data_sample
GROUP BY
    PRODUCTCODE,
    PRODUCTLINE
ORDER BY SUM(SALES) DESC;


--10.(a) Top 10 products by recorded sales

SELECT TOP 10
    PRODUCTCODE AS ProductCode,
    PRODUCTLINE AS ProductLine,
    SUM(QUANTITYORDERED) AS UnitsSold,
    CAST(SUM(SALES) AS DECIMAL(18, 2)) AS TotalSales
FROM dbo.sales_data_sample
GROUP BY
    PRODUCTCODE,
    PRODUCTLINE
ORDER BY SUM(SALES) DESC;



--10.(b) Bottom 10 products by recorded sales

SELECT TOP 10
    PRODUCTCODE AS ProductCode,
    PRODUCTLINE AS ProductLine,
    SUM(QUANTITYORDERED) AS UnitsSold,
    CAST(SUM(SALES) AS DECIMAL(18, 2)) AS TotalSales
FROM dbo.sales_data_sample
GROUP BY
    PRODUCTCODE,
    PRODUCTLINE
ORDER BY SUM(SALES) ASC;

--Date coverage for Annual Sales

SELECT
    MIN(ORDERDATE) AS FirstOrderDate,
    MAX(ORDERDATE) AS LastOrderDate,
    COUNT(DISTINCT YEAR(ORDERDATE)) AS NumberOfYears
FROM dbo.sales_data_sample;

SELECT COUNT(DISTINCT ORDERNUMBER) AS Total_Orders FROM sales_data_sample
