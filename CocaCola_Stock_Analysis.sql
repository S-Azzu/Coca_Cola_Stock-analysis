

CREATE DATABASE IF NOT EXISTS coca_cola_stock;
USE coca_cola_stock;

-- Table structure
CREATE TABLE IF NOT EXISTS stock_data (
    Date DATE,
    Year INT,
    Month VARCHAR(20),
    Open FLOAT,
    High FLOAT,
    Low FLOAT,
    Close FLOAT,
    Adj_Close FLOAT,
    Daily_Change FLOAT,
    Percent_Change FLOAT,
    Average_Price FLOAT,
    Volume BIGINT
);

-- Import cleaned CSV file before running queries

-- 1. Display first few records
SELECT * FROM stock_data LIMIT 10;

-- 2. Total number of records
SELECT COUNT(*) AS total_records FROM stock_data;

-- 3. Highest and lowest closing price
SELECT 
    MAX(Close) AS Highest_Close,
    MIN(Close) AS Lowest_Close
FROM stock_data;

-- 4. Average trading volume by year
SELECT 
    Year, 
    ROUND(AVG(Volume), 0) AS Avg_Volume
FROM stock_data
GROUP BY Year
ORDER BY Year;

-- 5. Monthly average close price
SELECT 
    Year, 
    Month,
    ROUND(AVG(Close), 2) AS Avg_Close
FROM stock_data
GROUP BY Year, Month
ORDER BY Year, STR_TO_DATE(Month, '%M');

-- 6. Yearly highest & lowest prices
SELECT 
    Year,
    MAX(High) AS Yearly_High,
    MIN(Low) AS Yearly_Low
FROM stock_data
GROUP BY Year
ORDER BY Year;

-- 7. Top 5 trading volume days
SELECT 
    Date, 
    Volume, 
    Close
FROM stock_data
ORDER BY Volume DESC
LIMIT 5;

-- 8. Average daily return by year
SELECT 
    Year,
    ROUND(AVG(Percent_Change), 2) AS Avg_Daily_Return
FROM stock_data
GROUP BY Year
ORDER BY Year;

-- 9. Monthly volatility (based on % change)
SELECT 
    Year,
    Month,
    ROUND(STDDEV(Percent_Change), 2) AS Monthly_Volatility
FROM stock_data
GROUP BY Year, Month
ORDER BY Year, STR_TO_DATE(Month, '%M');

-- 10. Year with highest average closing price
SELECT 
    Year, 
    ROUND(AVG(Close), 2) AS Avg_Close
FROM stock_data
GROUP BY Year
ORDER BY Avg_Close DESC
LIMIT 1;

-- 11. Bullish vs Bearish day counts
SELECT 
    COUNT(CASE WHEN Percent_Change > 0 THEN 1 END) AS Bullish_Days,
    COUNT(CASE WHEN Percent_Change < 0 THEN 1 END) AS Bearish_Days
FROM stock_data;
