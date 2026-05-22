/*
Retail Sales & Profitability Analytics Project
===============================================
Business Problem
=================

A retail company operating across multiple regions in the United States is experiencing declining profitability despite steady growth in sales.

Management has identified several concerns:

Some products generate high sales but very low profit
Heavy discounts may be reducing overall profitability
Shipping costs and delivery delays are increasing
Certain regions and customer segments are underperforming
The company lacks a centralized analytics system for decision-making

The company wants a complete data analytics solution to identify the root causes of these problems and improve business performance.
*/

/* Business Questions
   ===================
*/

-- Sales Analysis

-- Which regions generate the highest sales?

USE superstore_olap_db;

SELECT 
	dg.region,
    SUM(fo.sales) AS total_sales
FROM fact_orders fo
JOIN dim_geolocations dg
	ON fo.geo_sk = dg.geo_sk
GROUP BY 
	dg.region
ORDER BY 
	total_sales DESC;

-- Which states contribute the most revenue?
SELECT 
	dg.state,
    SUM(fo.sales) AS total_revenue 
FROM fact_orders fo 
JOIN dim_geolocations dg
	ON fo.geo_sk = dg.geo_sk
GROUP BY 
	dg.state
ORDER BY 
	total_revenue DESC;

-- What are the monthly and yearly sales trends?

SELECT 
    YEAR(dd.cal_date) AS year,
    MONTHNAME(dd.cal_date) AS month,
    SUM(fo.sales) AS total_sales
FROM fact_orders fo
JOIN dim_dates dd
    ON fo.order_date_sk = dd.date_sk
GROUP BY 
    YEAR(dd.cal_date),
    MONTH(dd.cal_date),
    MONTHNAME(dd.cal_date)
ORDER BY 
    YEAR(dd.cal_date),
    MONTH(dd.cal_date);
    
-- Which product categories perform best?

SELECT 
	dp.category,
    SUM(fo.sales) AS total_sales ,
    SUM(fo.profit) AS total_profit,
    ROUND((SUM(fo.profit)/SUM(fo.sales))*100,2) AS profit_margin
FROM fact_orders fo
JOIN dim_products dp
	ON fo.product_sk = dp.product_sk
GROUP BY 
	dp.category
ORDER BY 
	total_profit DESC;
    
-- Which products generate the highest sales?

SELECT 
	dp.product_name,
    SUM(fo.sales) AS total_sales
FROM fact_orders fo
JOIN dim_products dp
	ON fo.product_sk = dp.product_sk
GROUP BY 
	dp.product_name
ORDER BY 
	total_sales DESC;

-- Categories wise sales contribution in %

SELECT 
	dp.category, 
    SUM(fo.sales) AS total_sales,
	ROUND((SUM(fo.sales)/(SELECT SUM(sales) FROM fact_orders))*100,2) AS sales_contribution_percent
FROM fact_orders fo
JOIN dim_products dp
	ON fo.product_sk = dp.product_sk
GROUP BY 
	dp.category;

-- Year-over-Year Sales growth 

WITH yearly_sales AS (
    SELECT 
        YEAR(dd.cal_date) AS year,
        SUM(fo.sales) AS yearly_sales
    FROM fact_orders fo
    JOIN dim_dates dd
        ON fo.order_date_sk = dd.date_sk
    GROUP BY YEAR(dd.cal_date)
)

SELECT 
    year,
    yearly_sales,
    
    LAG(yearly_sales) OVER(ORDER BY year) AS previous_year_sales,

    ROUND(
        (
            yearly_sales -
            LAG(yearly_sales) OVER(ORDER BY year)
        )
        /
        LAG(yearly_sales) OVER(ORDER BY year)
        * 100
    ,2) AS yoy_growth_percent

FROM yearly_sales;
   
-- Profitability Analysis

-- Which products are generating losses?

SELECT 
	dp.product_name,
    SUM(fo.profit) AS total_profit
FROM fact_orders fo 
JOIN dim_products dp
	ON fo.product_sk = dp.product_sk
GROUP BY 
	dp.product_name
HAVING SUM(fo.profit) < 0
ORDER BY total_profit;

-- Which sub-categories have the lowest profit?

SELECT 
	dp.sub_category,
    SUM(fo.profit) AS total_profit
FROM fact_orders fo 
JOIN dim_products dp
	ON fo.product_sk = dp.product_sk
GROUP BY 
	dp.sub_category
ORDER BY 
	total_profit;

-- Which regions have the lowest profit margins?

SELECT 
	dg.region, 
    SUM(fo.sales) AS total_sales,
	SUM(fo.profit) AS total_profit,
    ROUND((SUM(fo.profit)/SUM(fo.sales))*100,2) AS profit_margin_percent
FROM fact_orders fo
JOIN dim_geolocations dg
	ON fo.geo_sk = dg.geo_sk
GROUP BY 
	dg.region

ORDER BY 
	profit_margin_percent ASC;

-- Which products have high sales but low profit?

SELECT 
	dp.product_name,
	SUM(fo.sales) AS total_sales,
	SUM(fo.profit) AS total_profit,
    ROUND((SUM(fo.profit)/SUM(fo.sales))*100,2) AS profit_margin_percent
FROM fact_orders fo
JOIN dim_products dp
	ON fo.product_sk = dp.product_sk
GROUP BY 
	dp.product_name
HAVING 
    SUM(fo.sales) > 10000
    AND SUM(fo.profit) < 1000
ORDER BY 
	total_sales DESC,
    total_profit ASC;

-- How do discounts impact profitability?

SELECT 
	dp.category,
    ROUND(AVG(fo.discount)*100,2) AS avg_discount_percent,
    SUM(fo.sales) AS total_sales,
    SUM(fo.profit) AS total_profit,
    ROUND((SUM(fo.profit)/SUM(fo.sales))*100,0) AS profit_margin_percent
FROM fact_orders fo
JOIN dim_products dp
	ON fo.product_sk = dp.product_sk
GROUP BY 
	dp.category
ORDER BY 
	avg_discount_percent DESC;

-- Top profitable cities

SELECT 
    dg.city,
    SUM(fo.profit) AS total_profit
FROM fact_orders fo
JOIN dim_geolocations dg
    ON fo.geo_sk = dg.geo_sk
GROUP BY 
	dg.city
HAVING SUM(fo.profit)>0
ORDER BY 
	total_profit DESC;

-- Discount Analysis

-- Which products receive the highest discounts?

SELECT 
	dp.product_name,
    ROUND(AVG(fo.discount)*100,2) AS avg_discount_percent
FROM fact_orders fo
JOIN dim_products dp
	ON fo.product_sk = dp.product_sk
GROUP BY 
	dp.product_name
ORDER BY 
	avg_discount_percent DESC;

-- Are higher discounts reducing profit?

SELECT 
	dp.category,
    ROUND(AVG(fo.discount)*100,2) AS avg_discount_percent,
    SUM(fo.sales) AS total_sales,
    SUM(fo.profit) AS total_profit,
    ROUND((SUM(fo.profit)/SUM(fo.sales))*100,0) AS profit_margin_percent
FROM fact_orders fo
JOIN dim_products dp
	ON fo.product_sk = dp.product_sk
GROUP BY 
	dp.category
ORDER BY avg_discount_percent DESC;


-- Which categories are heavily discounted?

SELECT 
	dp.category,
    ROUND(AVG(fo.discount)*100,2) AS avg_discount_percent
FROM fact_orders fo
JOIN dim_products dp
	ON fo.product_sk = dp.product_sk
GROUP BY 
	dp.category
ORDER BY 
	avg_discount_percent DESC;
    
-- Which loss-making products also have high discounts?

SELECT 
	dp.product_name,
	ROUND(AVG(fo.discount)*100,2) AS avg_discount_percent,
    SUM(fo.profit) AS total_profit
FROM fact_orders fo
JOIN dim_products dp
	ON fo.product_sk = dp.product_sk
GROUP BY 
	dp.product_name
HAVING 
	SUM(fo.profit) < 0
ORDER BY 
	avg_discount_percent DESC;

-- Customer Analysis

-- Who are the top customers by sales?

SELECT 
	dc.customer_name,
    SUM(fo.sales) AS total_sales 
FROM fact_orders fo
JOIN dim_customers dc
	ON fo.customer_sk = dc.customer_sk
GROUP BY 
	dc.customer_name
ORDER BY 
	total_sales DESC
LIMIT 10;

-- Which customer segment is most profitable?

SELECT 
	dc.segment,
    SUM(fo.sales) AS total_sales,
    SUM(fo.profit) AS total_profit,
    ROUND((SUM(fo.profit)/SUM(fo.sales))*100,2) AS profit_margin_percent
FROM fact_orders fo
JOIN dim_customers dc
	ON fo.customer_sk = dc.customer_sk
GROUP BY 
	dc.segment
ORDER BY total_profit DESC;


-- Which customers place frequent orders?
SELECT 
    dc.customer_id,
    dc.customer_name,
    COUNT(DISTINCT fo.order_sk) AS total_orders
FROM fact_orders fo 
JOIN dim_customers dc 
    ON fo.customer_sk = dc.customer_sk
GROUP BY 
    dc.customer_id,
    dc.customer_name
HAVING 
    COUNT(DISTINCT fo.order_sk) >= 3
ORDER BY 
    total_orders DESC;

-- What is the average order value?

SELECT 
    ROUND(
		SUM(sales)/COUNT(DISTINCT order_sk),
        2
	) AS avg_order_value
FROM fact_orders;
    
-- Shipping & Delivery Analysis

-- What is the average shipping time?
SELECT 
    ROUND(
		AVG(
			DATEDIFF(
				ship_dd.cal_date, order_dd.cal_date
                )
			),
		2) AS avg_shipping_time
FROM fact_orders fo
JOIN dim_dates order_dd
    ON fo.order_date_sk = order_dd.date_sk
JOIN dim_dates ship_dd
    ON fo.ship_date_sk = ship_dd.date_sk
WHERE 
	fo.ship_date_sk IS NOT NULL;

-- Which shipping mode takes the longest time?
SELECT 
	dor.ship_mode,
    ROUND(
		AVG(
			DATEDIFF(
				ship_dd.cal_date, order_dd.cal_date
                )
			),
		2) AS avg_shipping_time
FROM fact_orders fo
JOIN dim_orders dor
	ON fo.order_sk = dor.order_sk
JOIN dim_dates order_dd
    ON fo.order_date_sk = order_dd.date_sk
JOIN dim_dates ship_dd
    ON fo.ship_date_sk = ship_dd.date_sk
WHERE 
	fo.ship_date_sk IS NOT NULL
GROUP BY 
	dor.ship_mode
ORDER BY 
	avg_shipping_time DESC;    
    

-- Which regions experience the most delays?
SELECT 
	dg.region,
	ROUND(
		AVG(
			DATEDIFF(
				ship_dd.cal_date,order_dd.cal_date
                )
			),
		2) AS avg_shipping_delay 
FROM fact_orders fo
JOIN dim_geolocations dg
	ON fo.geo_sk = dg.geo_sk
JOIN dim_dates order_dd
	ON fo.order_date_sk = order_dd.date_sk
JOIN dim_dates ship_dd
	ON fo.ship_date_sk = ship_dd.date_sk
WHERE 
	fo.ship_date_sk IS NOT NULL
GROUP BY 
	dg.region
ORDER BY 
	avg_shipping_delay DESC;


-- Does shipping speed affect profitability?

SELECT 
	dp.category,
    ROUND(
		AVG(
			DATEDIFF(
				ship_dd.cal_date,order_dd.cal_date
                )
			),
		2) AS avg_shipping_time, 
    SUM(fo.sales) AS total_sales,
    SUM(fo.profit) AS total_profit,
    ROUND(
		(SUM(fo.profit)/SUM(fo.sales))*100,
        2) AS profit_margin_percent
FROM fact_orders fo
JOIN dim_products dp
	ON fo.product_sk = dp.product_sk
JOIN dim_dates order_dd
	ON fo.order_date_sk = order_dd.date_sk
JOIN dim_dates ship_dd
	ON fo.ship_date_sk = ship_dd.date_sk
WHERE 
	fo.ship_date_sk IS NOT NULL
GROUP BY 
	dp.category
ORDER BY 
	avg_shipping_time DESC;

-- Product Optimization Analysis

-- Which products should be promoted?

SELECT 
    dp.product_name,
    SUM(fo.sales) AS total_sales,
    SUM(fo.profit) AS total_profit,
    ROUND(
		(
			SUM(fo.profit) / SUM(fo.sales)
		) * 100,
	2) AS profit_margin
FROM fact_orders fo
JOIN dim_products dp
    ON fo.product_sk = dp.product_sk
GROUP BY 
	dp.product_name
HAVING 
	SUM(fo.profit) > 0
ORDER BY 
	total_profit DESC, 
    total_sales DESC
LIMIT 10;

-- Which products should be discontinued?

SELECT 
    dp.product_name,
    SUM(fo.sales) AS total_sales,
    SUM(fo.profit) AS total_profit,
    ROUND(
		(
			SUM(fo.profit) / SUM(fo.sales)
		) * 100,
    2) AS profit_margin
FROM fact_orders fo
JOIN dim_products dp
    ON fo.product_sk = dp.product_sk
GROUP BY 
	dp.product_name
HAVING 
	SUM(fo.profit) < 0
ORDER BY 
	total_profit ASC, 
	total_sales DESC
LIMIT 10;

-- Which products have high shipping cost but low profit?

SELECT 
	dp.product_name,
	ROUND(
		AVG(fo.shipping_cost)
        ,2
	) AS avg_shipping_cost,
	SUM(fo.profit) AS total_profit
FROM fact_orders fo
JOIN dim_products dp
	ON fo.product_sk = dp.product_sk
GROUP BY 
	dp.product_name
HAVING 
	AVG(fo.shipping_cost) > 20
    AND SUM(fo.profit) <= 0
ORDER BY 
    avg_shipping_cost DESC,
    total_profit ASC;    
