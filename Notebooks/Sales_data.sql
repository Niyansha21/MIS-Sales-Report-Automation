-- Database: SalesMIS

-- DROP DATABASE IF EXISTS "SalesMIS";

CREATE DATABASE "SalesMIS"
    WITH
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'English_United Kingdom.1252'
    LC_CTYPE = 'English_United Kingdom.1252'
    LOCALE_PROVIDER = 'libc'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1
    IS_TEMPLATE = False;

SELECT COUNT(*) FROM salesdata;   
SELECT COUNT(*) FROM employees;   

--region wise sales 
SELECT 
    "Region", 
    SUM("ActualSales") AS total_actual_sales,
    SUM("TargetSales") AS total_target_sales
FROM salesdata
GROUP BY "Region"
ORDER BY total_actual_sales DESC;

--top 5 performers
SELECT 
    "EmployeeName", 
    "Region",
    ROUND(AVG("Achievement%")::numeric, 2) AS avg_achievement
FROM salesdata
GROUP BY "EmployeeName", "Region"
ORDER BY avg_achievement DESC
LIMIT 5;

--bottom 5 performers 
SELECT 
    "EmployeeName", 
    "Region",
    ROUND(AVG("Achievement%")::numeric, 2) AS avg_achievement
FROM salesdata
GROUP BY "EmployeeName", "Region"
ORDER BY avg_achievement ASC
LIMIT 5;

--month wise sales
SELECT 
    "Month",
    SUM("ActualSales") AS total_sales,
    SUM("TargetSales") AS total_target
FROM salesdata
GROUP BY "Month"
ORDER BY "Month";

--variance
SELECT 
    "EmployeeName",
    "Month",
    "TargetSales",
    "ActualSales",
    ("ActualSales" - "TargetSales") AS variance
FROM salesdata
ORDER BY variance ASC
LIMIT 10;

