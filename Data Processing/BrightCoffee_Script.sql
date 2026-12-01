--This query is for looking at the whole table after it has been loaded before anything has been done to it
SELECT *
FROM brightlearn_institution.retail.bright_coffee; 

--This query is for changing the commas to decimals in the unit_price colunn
SELECT 
    transaction_id,
    CAST(replace(unit_price,',','.') AS DOUBLE) AS unit_price
FROM brightlearn_institution.retail.bright_coffee;

--checking the number of records (149116)
SELECT COUNT(*)
FROM brightlearn_institution.retail.bright_coffee;

--Number of units sold (214470)
SELECT
    SUM(transaction_qty) AS Total_units_sold
FROM brightlearn_institution.retail.bright_coffee;

--Date range validation
SELECT 
MIN(transaction_date) As First_Transaction_date,
MAX(transaction_date) AS Last_Transaction_date
FROM brightlearn_institution.retail.bright_coffee;

--Check for duplicates (It must be on a row-basis, and not column-basis)
SELECT *,
COUNT(*)
FROM brightlearn_institution.retail.bright_coffee
GROUP BY ALL
HAVING COUNT(*) >1;   --no duplicates found

--checking for NULLS
SELECT *
FROM brightlearn_institution.retail.bright_coffee
WHERE transaction_id IS NULL 
OR transaction_date IS NULL 
OR transaction_time IS NULL 
OR transaction_qty IS NULL 
OR store_id IS NULL 
OR store_location IS NULL 
OR product_id IS NULL 
OR unit_price IS NULL 
OR product_category IS NULL 
OR product_detail IS NULL;  --no NULL values

--Investigating zero quantities and negative quantities
SELECT COUNT(*) AS Zero_quantity_records
FROM brightlearn_institution.retail.bright_coffee
WHERE transaction_qty <= 0
OR CAST(REPLACE(unit_price, ',','.') AS DOUBLE)  <= 0;

--Total amount
SELECT 
transaction_qty * (CAST(REPLACE(unit_price,',','.')AS DOUBLE)) AS Total_Amount
FROM brightlearn_institution.retail.bright_coffee; 

--Total Revenue (698812)
SELECT
ROUND(SUM(transaction_qty * (CAST(REPLACE(unit_price,',','.')AS DOUBLE))), 2) AS Total_Revenue
FROM brightlearn_institution.retail.bright_coffee; 

--Total Revenue by Product Category
SELECT 
    product_category,
    ROUND(SUM(transaction_qty * CAST(REPLACE(unit_price,',','.') AS DOUBLE)), 2) AS Total_Revenue
FROM brightlearn_institution.retail.bright_coffee
GROUP BY ALL
ORDER BY Total_Revenue DESC;

--Total Revenue by Product Detail
SELECT
    product_detail,
    ROUND(SUM(transaction_qty * CAST(REPLACE(unit_price,',','.') AS DOUBLE)), 2) AS Total_Revenue
FROM brightlearn_institution.retail.bright_coffee
GROUP BY ALL
ORDER BY Total_Revenue DESC;

--Total Revenue by Product Type
SELECT
    product_type,
    ROUND(SUM(transaction_qty * CAST(REPLACE(unit_price,',','.') AS DOUBLE)), 2) AS Total_Revenue
FROM brightlearn_institution.retail.bright_coffee
GROUP BY ALL
ORDER BY Total_Revenue DESC;

--Total Revenue by Store Location
SELECT
    store_location,
    ROUND(SUM(transaction_qty * CAST(REPLACE(unit_price,',','.') AS DOUBLE)), 2) AS Total_Revenue
FROM brightlearn_institution.retail.bright_coffee
GROUP BY ALL
ORDER BY Total_Revenue DESC;

--Units sold by product category, product type, store location
SELECT 
    ROUND(SUM(transaction_qty * CAST(REPLACE(unit_price,',','.') AS DOUBLE)), 2) AS Total_Revenue,
    SUM(transaction_qty) AS Total_units_sold
FROM brightlearn_institution.retail.bright_coffee;

SELECT 
    transaction_id,
    transaction_date,
     YEAR(transaction_date) AS sales_year,
     MONTHNAME(transaction_date) AS month_name,
     MONTH(transaction_date) AS month_number,
     DATE_FORMAT(transaction_date, 'yyyy-MMM') AS month_id,
     DAYNAME(transaction_date) AS day_name,
     DAYOFWEEK(transaction_date) AS day_number,
    product_category,
    product_type,
    product_detail,
    store_location,
      CASE 
       WHEN transaction_time BETWEEN '06:00:00' AND '11:59:59' THEN 'Morning'
       WHEN transaction_time BETWEEN '12:00:00' AND '17:59:59' THEN 'Afternoon'
       ELSE 'Evening'
    END AS time_bucket,
    COUNT(transaction_id) AS Total_transactions,
    SUM(transaction_qty) AS Total_units_sold,
    ROUND(SUM(transaction_qty * CAST(REPLACE(unit_price,',','.') AS DOUBLE)), 2) AS Total_Revenue
FROM brightlearn_institution.retail.bright_coffee
GROUP BY ALL;

