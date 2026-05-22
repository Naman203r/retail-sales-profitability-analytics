/* ========================== Online Transaction Processing (OLTP) ====================================*/

CREATE DATABASE IF NOT EXISTS superstore_oltp_db;
USE superstore_oltp_db;

-- ==================================
-- CUSTOMERS
-- ==================================
CREATE TABLE customers(
customer_id VARCHAR(100) PRIMARY KEY,
customer_name VARCHAR(100) NOT NULL,
segment VARCHAR(50)
);

-- =================================
-- CATEGORIES
-- =================================
CREATE TABLE categories(
category_sk INT AUTO_INCREMENT PRIMARY KEY,
category VARCHAR(100) UNIQUE NOT NULL
);

-- =================================
-- SUB_CATEGORIES
-- =================================
CREATE TABLE sub_categories(
sub_category_sk INT AUTO_INCREMENT PRIMARY KEY,
sub_category VARCHAR(100) NOT NULL,
category_sk INT NOT NULL,
UNIQUE(category_sk, sub_category),
CONSTRAINT fk_sub_categories_category 
	FOREIGN KEY(category_sk) 
	REFERENCES categories(category_sk)
    ON DELETE RESTRICT
	ON UPDATE CASCADE
);

-- ================================
-- PRODUCTS
-- ================================
CREATE TABLE products(
product_id VARCHAR(100) PRIMARY KEY,
product_name VARCHAR(250) NOT NULL,
sub_category_sk INT NOT NULL,
CONSTRAINT fk_products_sub_categories 
	FOREIGN KEY(sub_category_sk) 
    REFERENCES sub_categories(sub_category_sk)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);

-- ================================
-- GEOGRAPHY
-- ================================
CREATE TABLE geolocations(
geo_sk INT AUTO_INCREMENT PRIMARY KEY,
postal_code VARCHAR(50),
city VARCHAR(100),
state VARCHAR(100),
country VARCHAR(100),
UNIQUE(postal_code,city,state,country)
);

-- ==================================
-- ORDERS
-- ==================================
CREATE TABLE orders(
order_id VARCHAR(100) PRIMARY KEY,
customer_id VARCHAR(100) NOT NULL,
order_date DATE NOT NULL,
ship_date DATE,
ship_mode VARCHAR(100),
geo_sk INT NOT NULL,
order_priority VARCHAR(100),
CONSTRAINT fk_orders_order 
	FOREIGN KEY(customer_id) 
	REFERENCES customers(customer_id)
	ON DELETE RESTRICT
	ON UPDATE CASCADE,
CONSTRAINT fk_orders_geo 
	FOREIGN KEY(geo_sk) 
    REFERENCES geolocations(geo_sk)
	ON DELETE RESTRICT
	ON UPDATE CASCADE
);

-- ====================================
-- ORDER ITEMS
-- ====================================
CREATE TABLE order_items(
transaction_id INT AUTO_INCREMENT PRIMARY KEY,
order_id VARCHAR(100) NOT NULL,
product_id VARCHAR(100) NOT NULL,
sales DECIMAL(10,2) NOT NULL,
quantity INT NOT NULL,
discount DECIMAL(10,2),
profit DECIMAL(10,2),
shipping_cost DECIMAL(10,2),
UNIQUE(order_id, product_id),
CONSTRAINT fk_order_items_order 
	FOREIGN KEY(order_id) 
	REFERENCES orders(order_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
CONSTRAINT fk_order_items_product 
	FOREIGN KEY(product_id) 
    REFERENCES products(product_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);
