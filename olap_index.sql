-- ========================== OLAP INDEXES ================================

CREATE INDEX idx_fact_orders_order ON fact_orders(order_sk);
CREATE INDEX idx_fact_orders_customer ON fact_orders(customer_sk);
CREATE INDEX idx_fact_orders_product ON fact_orders(product_sk);
CREATE INDEX idx_fact_orders_geo ON fact_orders(geo_sk);
CREATE INDEX idx_fact_orders_order_date ON fact_orders(order_date_sk);
CREATE INDEX idx_fact_orders_ship_date ON fact_orders(ship_date_sk);