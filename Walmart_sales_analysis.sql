-- Convert Date to correct format
UPDATE walmart_sales
SET Date = STR_TO_DATE(Date, '%d-%m-%Y');

-- Check for NULL values
SELECT
    SUM(CASE WHEN Store IS NULL THEN 1 ELSE 0 END) AS missing_store,
    SUM(CASE WHEN Date IS NULL THEN 1 ELSE 0 END) AS missing_date,
    SUM(CASE WHEN Weekly_Sales IS NULL THEN 1 ELSE 0 END) AS missing_sales,
    SUM(CASE WHEN Temperature IS NULL THEN 1 ELSE 0 END) AS missing_temp,
    SUM(CASE WHEN Fuel_Price IS NULL THEN 1 ELSE 0 END) AS missing_fuel,
    SUM(CASE WHEN CPI IS NULL THEN 1 ELSE 0 END) AS missing_cpi,
    SUM(CASE WHEN Unemployment IS NULL THEN 1 ELSE 0 END) AS missing_unemployment
FROM walmart_sales;

-- find average sales by store
SELECT 
    Store,
    ROUND(AVG(Weekly_Sales), 2) AS avg_sales
FROM walmart_sales
GROUP BY Store
ORDER BY avg_sales DESC;

-- Impact of Holiday Weeks on Sales
SELECT 
    Holiday_Flag,
    ROUND(AVG(Weekly_Sales), 2) AS avg_sales
FROM walmart_sales
GROUP BY Holiday_Flag;

-- Correlation Proxy: Weather vs. Sales
SELECT 
    ROUND(AVG(Temperature), 2) AS avg_temp,
    ROUND(AVG(Weekly_Sales), 2) AS avg_sales
FROM walmart_sales
GROUP BY FLOOR(Temperature / 10) * 10
ORDER BY avg_temp;


-- Fuel price vs sales
SELECT 
    FLOOR(Fuel_Price) AS fuel_bucket,
    ROUND(AVG(Weekly_Sales), 2) AS avg_sales
FROM walmart_sales
GROUP BY fuel_bucket
ORDER BY fuel_bucket;

-- CPI & Unemployment Impact
SELECT 
    ROUND(AVG(CPI), 2) AS avg_cpi,
    ROUND(AVG(Unemployment), 2) AS avg_unemployment,
    ROUND(AVG(Weekly_Sales), 2) AS avg_sales
FROM walmart_sales
GROUP BY FLOOR(CPI / 10), FLOOR(Unemployment);

-- Combine Factors (Find Drivers of Revenue)
SELECT 
    Holiday_Flag,
    ROUND(AVG(Weekly_Sales), 2) AS avg_sales,
    ROUND(AVG(Temperature), 2) AS avg_temp,
    ROUND(AVG(Fuel_Price), 2) AS avg_fuel,
    ROUND(AVG(CPI), 2) AS avg_cpi,
    ROUND(AVG(Unemployment), 2) AS avg_unemployment
FROM walmart_sales
GROUP BY Holiday_Flag;