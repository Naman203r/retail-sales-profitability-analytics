/* ========================== Online Transaction Processing (OLTP) ====================================*/

-- =========================
-- CUSTOMERS
-- =========================
USE superstore_staging_area;


INSERT INTO superstore_oltp_db.customers
(customer_id, customer_name, segment)
SELECT DISTINCT 
	customer_id,
    customer_name,
    segment
FROM staging_superstore_clean s
WHERE NOT EXISTS(
	SELECT 1 
	FROM superstore_oltp_db.customers c 
	WHERE c.customer_id = s.customer_id
);

-- =========================
-- CATEGORIES
-- =========================

INSERT INTO superstore_oltp_db.categories(category) 
SELECT DISTINCT 
	category 
FROM staging_superstore_clean s
WHERE NOT EXISTS(
	SELECT 1 
	FROM superstore_oltp_db.categories c 
	WHERE c.category = s.category
);


-- =========================
-- SUB_CATEGORIES
-- =========================

INSERT INTO superstore_oltp_db.sub_categories(sub_category, category_sk)
SELECT DISTINCT
    s.sub_category,
    c.category_sk
FROM staging_superstore_clean s
INNER JOIN superstore_oltp_db.categories c
    ON s.category = c.category
WHERE NOT EXISTS (
    SELECT 1
    FROM superstore_oltp_db.sub_categories sc
    WHERE sc.sub_category = s.sub_category
      AND sc.category_sk = c.category_sk
);


-- =========================
-- PRODUCTS
-- =========================
INSERT INTO superstore_oltp_db.products(product_id, product_name, sub_category_sk)
SELECT DISTINCT
    s.product_id,
    s.product_name,
    sc.sub_category_sk
FROM staging_superstore_clean s
JOIN superstore_oltp_db.sub_categories sc
    ON s.sub_category = sc.sub_category
WHERE NOT EXISTS (
    SELECT 1
    FROM superstore_oltp_db.products p 
    WHERE p.product_id = s.product_id
);


-- =========================
-- GEOLOCATIONS
-- =========================
INSERT INTO superstore_oltp_db.geolocations(postal_code, city, state, country) 
SELECT DISTINCT
    s.postal_code, 
    s.city, 
    s.state, 
    s.country 
FROM staging_superstore_clean s
WHERE NOT EXISTS (
    SELECT 1 
    FROM superstore_oltp_db.geolocations g 
    WHERE g.postal_code = s.postal_code
      AND g.city = s.city
      AND g.state = s.state
      AND g.country = s.country
);

-- ========================
-- ORDERS
-- ========================
INSERT INTO superstore_oltp_db.orders 
(order_id, customer_id, order_date, ship_date, ship_mode, geo_sk, order_priority)

SELECT DISTINCT
    t.order_id,
    t.customer_id,
    t.order_date,
    t.ship_date,
    t.ship_mode,
    t.geo_sk,
    t.order_priority
FROM (
    SELECT 
        s.order_id,
        s.customer_id,
        s.order_date,
        s.ship_date,
        s.ship_mode,
        g.geo_sk,
        s.order_priority,
        ROW_NUMBER() OVER (PARTITION BY s.order_id ORDER BY s.order_date) AS rn
    FROM staging_superstore_clean s
    JOIN superstore_oltp_db.geolocations g
        ON s.postal_code = g.postal_code
        AND s.city = g.city
        AND s.state = g.state
        AND s.country = g.country
) t
WHERE t.rn = 1
AND NOT EXISTS (
    SELECT 1
    FROM superstore_oltp_db.orders o
    WHERE o.order_id = t.order_id
);

-- ==========================
-- ORDER ITEMS
-- ==========================

INSERT INTO superstore_oltp_db.order_items (
    order_id,
    product_id,
    sales,
    quantity,
    discount,
    profit,
    shipping_cost
)
SELECT DISTINCT
    s.order_id,
    s.product_id,
    s.sales,
    s.quantity,
    s.discount,
    s.profit,
    s.shipping_cost
FROM staging_superstore_clean s
WHERE NOT EXISTS (
    SELECT 1
    FROM superstore_oltp_db.order_items oi
    WHERE oi.order_id = s.order_id
      AND oi.product_id = s.product_id
);

-- VALIDATION CHECK
SELECT order_id, product_id, COUNT(*) AS cnt
FROM staging_superstore_clean
GROUP BY order_id, product_id
HAVING COUNT(*) > 1;
