CREATE DATABASE retail_analytics;

USE retail_analytics;

CREATE TABLE superstore (
    `Row ID` INT PRIMARY KEY,
    `Order ID` VARCHAR(30),
    `Order Date` DATE,
    `Ship Date` DATE,
    `Ship Mode` VARCHAR(30),
    `Customer ID` VARCHAR(30),
    `Customer Name` VARCHAR(100),
    `Segment` VARCHAR(30),
    `Country` VARCHAR(50),
    `City` VARCHAR(100),
    `State` VARCHAR(100),
    `Postal Code` INT,
    `Region` VARCHAR(30),
    `Product ID` VARCHAR(30),
    `Category` VARCHAR(50),
    `Sub-Category` VARCHAR(50),
    `Product Name` VARCHAR(255),
    `Sales` DECIMAL(12,2),
    `Quantity` INT,
    `Discount` DECIMAL(5,2),
    `Profit` DECIMAL(12,2)
);

SELECT * FROM `sample - superstore`;

RENAME TABLE `sample - superstore` TO superstore_new;

SELECT * FROM superstore_new;

DESCRIBE superstore_new;

SELECT
    COUNT(*) AS total_rows,
    SUM(`Row ID` IS NULL) AS null_row_id,
    SUM(`Order ID` IS NULL) AS null_order_id,
    SUM(`Order Date` IS NULL) AS null_order_date,
    SUM(`Ship Date` IS NULL) AS null_ship_date,
    SUM(`Ship Mode` IS NULL) AS null_ship_mode,
    SUM(`Customer ID` IS NULL) AS null_customer_id,
    SUM(`Customer Name` IS NULL) AS null_customer_name,
    SUM(Segment IS NULL) AS null_segment,
    SUM(Country IS NULL) AS null_country,
    SUM(City IS NULL) AS null_city,
    SUM(State IS NULL) AS null_state,
    SUM(`Postal Code` IS NULL) AS null_postal_code,
    SUM(Region IS NULL) AS null_region,
    SUM(`Product ID` IS NULL) AS null_product_id,
    SUM(Category IS NULL) AS null_category,
    SUM(`Sub-Category` IS NULL) AS null_subcategory,
    SUM(`Product Name` IS NULL) AS null_product_name,
    SUM(Sales IS NULL) AS null_sales,
    SUM(Quantity IS NULL) AS null_quantity,
    SUM(Discount IS NULL) AS null_discount,
    SUM(Profit IS NULL) AS null_profit
FROM superstore_new;

SELECT
    `Row ID`,
    COUNT(*) AS duplicate_count
FROM superstore_new
GROUP BY `Row ID`
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS duplicate_records
FROM (
    SELECT *
    FROM superstore_new
    GROUP BY
        `Row ID`, `Order ID`, `Order Date`, `Ship Date`,
        `Ship Mode`, `Customer ID`, `Customer Name`,
        Segment, Country, City, State, `Postal Code`,
        Region, `Product ID`, Category, `Sub-Category`,
        `Product Name`, Sales, Quantity, Discount, Profit
    HAVING COUNT(*) > 1
) AS duplicates;

SELECT
    `Order Date`,
    `Ship Date`
FROM superstore_new
LIMIT 10;

SELECT
    MIN(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) AS first_order_date,
    MAX(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) AS last_order_date,
    MIN(STR_TO_DATE(`Ship Date`, '%m/%d/%Y')) AS first_ship_date,
    MAX(STR_TO_DATE(`Ship Date`, '%m/%d/%Y')) AS last_ship_date
FROM superstore_new;

SELECT
    SUM(STR_TO_DATE(`Order Date`, '%m/%d/%Y') IS NULL) AS invalid_order_dates,
    SUM(STR_TO_DATE(`Ship Date`, '%m/%d/%Y') IS NULL) AS invalid_ship_dates
FROM superstore_new;

ALTER TABLE superstore_new
MODIFY COLUMN `Order Date` DATE,
MODIFY COLUMN `Ship Date` DATE;

ALTER TABLE superstore_new
ADD COLUMN order_date_new DATE,
ADD COLUMN ship_date_new DATE;

UPDATE superstore_new
SET
    order_date_new = STR_TO_DATE(`Order Date`, '%m/%d/%Y'),
    ship_date_new = STR_TO_DATE(`Ship Date`, '%m/%d/%Y');
    
    SELECT
    `Order Date`,
    order_date_new,
    `Ship Date`,
    ship_date_new
FROM superstore_new
LIMIT 10;

SELECT
    SUM(order_date_new IS NULL) AS invalid_order_dates,
    SUM(ship_date_new IS NULL) AS invalid_ship_dates
FROM superstore_new;

ALTER TABLE superstore_new
DROP COLUMN `Order Date`,
DROP COLUMN `Ship Date`;

ALTER TABLE superstore_new
RENAME COLUMN order_date_new TO `Order Date`,
RENAME COLUMN ship_date_new TO `Ship Date`;

DESCRIBE superstore_new;

SELECT
    `Order ID`,
    `Order Date`,
    `Ship Date`,
    DATEDIFF(`Ship Date`, `Order Date`) AS shipping_days
FROM superstore_new
LIMIT 10;

SELECT
    MIN(DATEDIFF(`Ship Date`, `Order Date`)) AS min_shipping_days,
    MAX(DATEDIFF(`Ship Date`, `Order Date`)) AS max_shipping_days,
    ROUND(AVG(DATEDIFF(`Ship Date`, `Order Date`)), 2) AS avg_shipping_days
FROM superstore_new;

SELECT COUNT(*) AS invalid_shipping_records
FROM superstore_new
WHERE `Ship Date` < `Order Date`;

SELECT
    COUNT(*) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    SUM(Quantity) AS total_quantity,
    ROUND(AVG(Sales), 2) AS avg_sales,
    ROUND(AVG(Profit), 2) AS avg_profit,
    ROUND(AVG(Discount), 2) AS avg_discount,
    MIN(Sales) AS min_sales,
    MAX(Sales) AS max_sales,
    MIN(Profit) AS min_profit,
    MAX(Profit) AS max_profit
FROM superstore_new;

SELECT
    SUM(Sales < 0) AS negative_sales,
    SUM(Quantity <= 0) AS invalid_quantity,
    SUM(Discount < 0 OR Discount > 1) AS invalid_discount
FROM superstore_new;

SELECT
    Category,
    COUNT(*) AS total_records,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(Discount) * 100, 2) AS avg_discount_percentage,
    ROUND(
        (SUM(Profit) / SUM(Sales)) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_new
GROUP BY Category
ORDER BY total_sales DESC;

SELECT
    Category,
    `Sub-Category`,
    COUNT(*) AS total_records,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(Discount) * 100, 2) AS avg_discount_percentage,
    ROUND(
        (SUM(Profit) / SUM(Sales)) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_new
GROUP BY Category, `Sub-Category`
ORDER BY total_profit DESC;

SELECT
    Region,
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS unique_customers,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(Discount) * 100, 2) AS avg_discount_percentage,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_new
GROUP BY Region
ORDER BY total_sales DESC;

SELECT
    State,
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS unique_customers,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_new
GROUP BY State
ORDER BY total_sales DESC;

SELECT
    City,
    State,
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS unique_customers,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_new
GROUP BY City, State
ORDER BY total_sales DESC;

SELECT
    City,
    State,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore_new
GROUP BY City, State
ORDER BY total_sales DESC
LIMIT 10;

SELECT
    City,
    State,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore_new
GROUP BY City, State
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC
LIMIT 10;

SELECT
    Segment,
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS unique_customers,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(Discount) * 100, 2) AS avg_discount_percentage,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_new
GROUP BY Segment
ORDER BY total_sales DESC;

SELECT
    `Customer ID`,
    `Customer Name`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_new
GROUP BY `Customer ID`, `Customer Name`
ORDER BY total_sales DESC
LIMIT 10;

SELECT
    `Customer ID`,
    `Customer Name`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore_new
GROUP BY `Customer ID`, `Customer Name`
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC
LIMIT 10;

SELECT
    `Customer ID`,
    `Customer Name`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2)
        AS profit_margin_percentage
FROM superstore_new
GROUP BY `Customer ID`, `Customer Name`
ORDER BY total_sales DESC
LIMIT 10;

SELECT
    YEAR(`Order Date`) AS order_year,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS unique_customers,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(Discount) * 100, 2) AS avg_discount_percentage,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2)
        AS profit_margin_percentage
FROM superstore_new
GROUP BY YEAR(`Order Date`)
ORDER BY order_year;

SELECT
    YEAR(`Order Date`) AS order_year,
    MONTH(`Order Date`) AS month_number,
    MONTHNAME(`Order Date`) AS month_name,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_new
GROUP BY
    YEAR(`Order Date`),
    MONTH(`Order Date`)
ORDER BY
    order_year,
    month_number;

SELECT
    YEAR(`Order Date`) AS order_year,
    MONTH(`Order Date`) AS month_number,
    MONTHNAME(`Order Date`) AS month_name,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_new
GROUP BY
    YEAR(`Order Date`),
    MONTH(`Order Date`),
    MONTHNAME(`Order Date`)
ORDER BY
    order_year,
    month_number;



