/* ========================== Online Analytical Processing (OLAP) ====================================*/

CREATE DATABASE IF NOT EXISTS superstore_olap_db;
USE superstore_olap_db;

-- ====================================
-- DIM CUSTOMERS
-- ====================================
CREATE TABLE dim_customers(
customer_sk INT AUTO_INCREMENT PRIMARY KEY,
customer_id VARCHAR(100) UNIQUE NOT NULL,
customer_name VARCHAR(100) NOT NULL,
segment VARCHAR(50)
);

-- ====================================
-- DIM PRODUCTS
-- ====================================
CREATE TABLE dim_products(
product_sk INT AUTO_INCREMENT PRIMARY KEY,
product_id VARCHAR(100) UNIQUE NOT NULL,
product_name VARCHAR(250) NOT NULL,
sub_category VARCHAR(100) NOT NULL,
category VARCHAR(100) NOT NULL
);

-- ====================================
-- DIM GEOLOCATION
-- ====================================
CREATE TABLE dim_geolocations(
geo_sk INT PRIMARY KEY,
postal_code VARCHAR(50),
city VARCHAR(100),
state VARCHAR(100),
country VARCHAR(100),
region VARCHAR(100),
market VARCHAR(100),
UNIQUE(postal_code, city, state, country,region, market)
);

-- =====================================
-- DIM DATES
-- =====================================
SET SESSION cte_max_recursion_depth = 10000;


CREATE TABLE dim_dates AS
WITH RECURSIVE cte AS (
    SELECT CAST('2010-01-01' AS DATE) AS cal_date
    UNION ALL
    SELECT DATE_ADD(cal_date, INTERVAL 1 DAY)
    FROM cte
    WHERE cal_date < '2025-12-31'
)
SELECT
    CAST(DATE_FORMAT(cal_date, '%Y%m%d') AS UNSIGNED) AS date_sk, 
    cal_date,
    YEAR(cal_date) AS cal_year,
    DAYOFYEAR(cal_date) AS cal_year_day,
    QUARTER(cal_date) AS cal_quarter,
    MONTH(cal_date) AS cal_month,
    MONTHNAME(cal_date) AS cal_month_name,
    DAY(cal_date) AS cal_month_day,
    WEEK(cal_date) AS cal_week,
    WEEKDAY(cal_date) AS cal_week_day,
    DAYNAME(cal_date) AS cal_day_name
FROM cte;

ALTER TABLE dim_dates
ADD PRIMARY KEY (date_sk);

-- ========================================
-- DIM ORDERS
-- ========================================
CREATE TABLE dim_orders(
order_sk INT AUTO_INCREMENT PRIMARY KEY,
order_id VARCHAR(100) UNIQUE NOT NULL,
order_priority VARCHAR(100),
ship_mode VARCHAR(100),
UNIQUE(order_id,order_priority,ship_mode)
);

-- =========================================
-- FACT TABLE
-- =========================================
CREATE TABLE fact_orders(
fact_sk INT AUTO_INCREMENT PRIMARY KEY,
order_sk INT NOT NULL,
customer_sk INT NOT NULL,
product_sk INT NOT NULL,
geo_sk INT NOT NULL,
order_date_sk INT UNSIGNED NOT NULL,
ship_date_sk INT UNSIGNED NOT NULL,
sales DECIMAL(10,2) NOT NULL,
quantity INT NOT NULL,
discount DECIMAL(10,2) NOT NULL,
profit DECIMAL(10,2) NOT NULL,
shipping_cost DECIMAL(10,2) NOT NULL,
UNIQUE(order_sk, product_sk),
CONSTRAINT fk_fact_orders_order FOREIGN KEY(order_sk) REFERENCES dim_orders(order_sk),
CONSTRAINT fk_fact_orders_customer FOREIGN KEY(customer_sk) REFERENCES dim_customers(customer_sk),
CONSTRAINT fk_fact_orders_product FOREIGN KEY(product_sk) REFERENCES dim_products(product_sk),
CONSTRAINT fk_fact_orders_geo FOREIGN KEY(geo_sk) REFERENCES dim_geolocations(geo_sk),
CONSTRAINT fk_fact_orders_order_date FOREIGN KEY(order_date_sk) REFERENCES dim_dates(date_sk),
CONSTRAINT fk_fact_orders_ship_date FOREIGN KEY(ship_date_sk) REFERENCES dim_dates(date_sk)
);

