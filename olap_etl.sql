USE superstore_olap_db;

-- DIM CUSTOMERS
INSERT INTO superstore_olap_db.dim_customers
(customer_id, customer_name, segment)
SELECT DISTINCT
    c.customer_id,
    c.customer_name,
    c.segment
FROM superstore_oltp_db.customers c
WHERE NOT EXISTS (
    SELECT 1 
    FROM superstore_olap_db.dim_customers dc
    WHERE dc.customer_id = c.customer_id
);


-- DIM PRODUCTS

INSERT INTO superstore_olap_db.dim_products
(product_id, product_name, sub_category, category)
SELECT DISTINCT
    p.product_id,
    p.product_name,
    sc.sub_category,
    cat.category
FROM superstore_oltp_db.products p
JOIN superstore_oltp_db.sub_categories sc 
    ON p.sub_category_sk = sc.sub_category_sk
JOIN superstore_oltp_db.categories cat 
    ON sc.category_sk = cat.category_sk
WHERE NOT EXISTS (
    SELECT 1
    FROM superstore_olap_db.dim_products dp
    WHERE dp.product_id = p.product_id
);

-- DIM GEOLOCATIONS

INSERT INTO superstore_olap_db.dim_geolocations
(geo_sk, postal_code, city, state, country, region, market)

SELECT DISTINCT
    g.geo_sk,
    g.postal_code,
    g.city,
    g.state,
    g.country,
    s.region,
    s.market

FROM superstore_staging_area.staging_superstore_clean s

JOIN superstore_oltp_db.geolocations g
    ON g.postal_code = s.postal_code
    AND g.city = s.city
    AND g.state = s.state
    AND g.country = s.country

WHERE NOT EXISTS (
    SELECT 1
    FROM superstore_olap_db.dim_geolocations dg
    WHERE dg.geo_sk = g.geo_sk
);
    

-- DIM ORDERS
INSERT INTO superstore_olap_db.dim_orders
(order_id, order_priority, ship_mode)
SELECT DISTINCT
    o.order_id,
    o.order_priority,
    o.ship_mode
FROM superstore_oltp_db.orders o
WHERE NOT EXISTS (
    SELECT 1
    FROM superstore_olap_db.dim_orders d
    WHERE d.order_id = o.order_id
);

-- FACT 

INSERT INTO superstore_olap_db.fact_orders (
    order_sk,
    customer_sk,
    product_sk,
    geo_sk,
    order_date_sk,
    ship_date_sk,
    sales,
    quantity,
    discount,
    profit,
    shipping_cost
)

SELECT DISTINCT
    dord.order_sk,
    dc.customer_sk,
    dp.product_sk,
    dg.geo_sk,
    dd1.date_sk AS order_date_sk,
    dd2.date_sk AS ship_date_sk,
    oi.sales,
    oi.quantity,
    oi.discount,
    oi.profit,
    oi.shipping_cost

FROM superstore_oltp_db.order_items oi

JOIN superstore_oltp_db.orders o
    ON oi.order_id = o.order_id

JOIN superstore_olap_db.dim_orders dord
    ON o.order_id = dord.order_id

JOIN superstore_olap_db.dim_customers dc
    ON o.customer_id = dc.customer_id

JOIN superstore_olap_db.dim_products dp
    ON oi.product_id = dp.product_id

JOIN superstore_olap_db.dim_geolocations dg
    ON o.geo_sk = dg.geo_sk

JOIN superstore_olap_db.dim_dates dd1
    ON dd1.cal_date = o.order_date

JOIN superstore_olap_db.dim_dates dd2
    ON dd2.cal_date = o.ship_date

WHERE NOT EXISTS (
    SELECT 1
    FROM superstore_olap_db.fact_orders f
    WHERE f.order_sk = dord.order_sk
      AND f.product_sk = dp.product_sk
);