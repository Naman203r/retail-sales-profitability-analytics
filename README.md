# Retail Sales & Profitability Analytics Project

## Overview

This project is an end-to-end Retail Sales & Profitability Analytics solution built using **MySQL** and **Power BI**.

The goal of the project is to help a retail company identify the root causes of declining profitability despite steady sales growth by building:

- A normalized **OLTP database**
- A dimensional **OLAP data warehouse**
- ETL pipelines for data transformation
- Business-focused SQL analytics
- Interactive Power BI dashboards

The project analyzes:

- Sales performance
- Profitability
- Discount impact
- Customer behavior
- Shipping efficiency
- Product optimization
- Regional performance

---

# Dataset Information

This project uses the popular **Global Superstore Retail Dataset**, which contains transactional retail sales data across multiple regions, product categories, customers, and shipping modes.

## Dataset Features

The dataset includes information related to:

- Orders
- Customers
- Products
- Sales
- Profit
- Discounts
- Shipping
- Geography

## Total Records

- ~51,000+ transaction records

## Important Columns

| Column Name    | Description                |
| -------------- | -------------------------- |
| Row_ID         | Unique row identifier      |
| Order_ID       | Unique order identifier    |
| Order_Date     | Date of order placement    |
| Ship_Date      | Date of shipment           |
| Ship_Mode      | Shipping method            |
| Customer_ID    | Unique customer identifier |
| Customer_Name  | Customer name              |
| Segment        | Customer segment           |
| City           | Customer city              |
| State          | Customer state             |
| Country        | Customer country           |
| Region         | Sales region               |
| Market         | Market type                |
| Product_ID     | Unique product identifier  |
| Category       | Product category           |
| Sub_Category   | Product sub-category       |
| Product_Name   | Product name               |
| Sales          | Sales amount               |
| Quantity       | Quantity sold              |
| Discount       | Discount percentage        |
| Profit         | Profit earned              |
| Shipping_Cost  | Shipping cost              |
| Order_Priority | Order priority level       |

## Dataset Categories

The dataset mainly contains three business categories:

- Furniture
- Office Supplies
- Technology

## Customer Segments

- Consumer
- Corporate
- Home Office

## Business Use Cases

The dataset is suitable for:

- Retail Analytics
- Sales Performance Analysis
- Profitability Analysis
- Customer Segmentation
- ETL & Data Warehousing
- SQL Practice
- Dashboard Development
- Business Intelligence Reporting

---

# Business Problem

A retail company operating across multiple regions is facing declining profitability despite increasing sales.

Management identified several key concerns:

- Some products generate high sales but very low profit
- Heavy discounts are reducing profitability
- Shipping costs and delivery delays are increasing
- Certain regions are underperforming

The company requires a complete analytics solution to improve operational and strategic decision-making.

---

# Project Architecture

## 1. OLTP Database (Transactional System)

Designed a normalized relational database for storing transactional retail data.

### Tables

- customers
- categories
- sub_categories
- products
- geolocations
- orders
- order_items

### Features

- Primary & Foreign Keys
- Surrogate Keys
- Constraints
- Indexing
- Data Integrity
- Normalized Schema Design

---

## 2. OLAP Data Warehouse (Star Schema)

Designed a dimensional data warehouse for analytical reporting.

### Dimension Tables

- dim_customers
- dim_products
- dim_geolocations
- dim_dates
- dim_orders

### Fact Table

- fact_orders

### Features

- Star Schema Design
- Surrogate Keys
- Optimized Analytical Queries
- Date Dimension
- Indexed Fact Table
- BI Reporting Optimization

---

# ETL Process

Implemented ETL pipelines to move data from staging → OLTP → OLAP.

## ETL Operations

- Data Cleaning
- Deduplication
- Dimension Loading
- Fact Table Loading
- Surrogate Key Mapping
- Incremental Safe Inserts
- Data Validation

## Techniques Used

- CTEs
- Window Functions
- ROW_NUMBER()
- NOT EXISTS
- CASE Statements
- Aggregate Functions
- Joins
- Subqueries

---

# Technologies Used

| Technology  | Purpose                   |
| ----------- | ------------------------- |
| MySQL       | Database Development      |
| SQL         | Data Analysis & ETL       |
| Power BI    | Dashboard & Visualization |
| DAX         | KPI Calculations          |
| Star Schema | Data Warehousing          |
| OLTP/OLAP   | Data Architecture         |

---

# Key Business Analysis

## Sales Analysis

- Region-wise Sales Performance
- State-wise Revenue Contribution
- Monthly & Yearly Sales Trends
- Category-wise Sales Contribution
- Top Selling Products
- Year-over-Year Sales Growth

## Profitability Analysis

- Low Profit Products
- Loss-Making Products
- Profit Margin Analysis
- Regional Profitability
- High Sales but Low Profit Products

## Discount Analysis

- Discount vs Profitability
- High Discount Products
- Category-wise Discount Impact
- Losses Due to Heavy Discounts

## Customer Analysis

- Top Customers
- Profitable Customer Segments
- Frequent Customers
- Average Order Value

## Shipping & Delivery Analysis

- Average Shipping Time
- Shipping Delay Analysis
- Shipping Cost Impact
- Profitability vs Shipping Speed

## Product Optimization

- Products to Promote
- Products to Discontinue
- High Shipping Cost / Low Profit Products

---

# Power BI Dashboard

The project includes an interactive Power BI dashboard with:

## Dashboard Pages

1. Executive Summary
2. Sales Analysis
3. Profitability & Discount Analysis
4. Customer & Shipping Analysis
5. Product Optimization
6. Key Business Insights

## Dashboard Features

- KPI Cards
- Slicers & Filters
- Interactive Charts
- Region-wise Analysis
- Profitability Tracking
- Trend Analysis
- Business Insights
- Drill Through Pages
- Dynamic Filtering

---

# Key Insights

## Business Problem 1

### High Sales but Low Profitability

- Furniture category generated high sales but the lowest profit margin.
- Several products had strong sales but weak profitability.
- Some furniture products generated losses despite high sales volume.

---

## Business Problem 2

### Heavy Discounts Reducing Profitability

- Higher discounts negatively impacted overall profit margins.
- Some regions recorded negative profit margins due to excessive discounts.
- Heavy discounting in furniture products significantly reduced profitability.

---

## Business Problem 3

### Shipping Costs & Delivery Delays

- Faster delivery modes increased shipping costs significantly.
- Some categories experienced higher delivery delays.
- High shipping costs reduced net profitability for certain products.

---

## Business Problem 4

### Underperforming Regions

- Certain regions showed poor profitability due to high discounts and operational inefficiencies.
- Some states generated strong sales but weak overall profit margins.

---

# SQL Concepts Used

- Joins
- CTEs
- Window Functions
- Aggregate Functions
- Subqueries
- CASE Statements
- ROW_NUMBER()
- RANK()
- Indexing
- Constraints
- Star Schema
- Data Warehousing
- ETL Pipelines
- Analytical SQL

---

# Sample KPIs

| KPI                 | Value   |
| ------------------- | ------- |
| Total Sales         | $12.64M |
| Total Profit        | $1.47M  |
| Profit Margin       | 11.61%  |
| Average Order Value | $491.39 |
| Total Orders        | 26K     |

---

# Folder Structure

```text
Superstore/
│
├── business_queries.sql
├── ETL.ipynb
├── olap_er_diagram.drawio
├── olap_etl.sql
├── olap_index.sql
├── olap_schema.sql
├── oltp_er_diagram.drawio
├── oltp_etl.sql
├── oltp_index.sql
├── oltp_schema.sql
├── README.md
├── retail_sales_dashboard.pbix
└── SuperStore_dataset.csv
```

---

# Future Improvements

- Incremental ETL Pipelines
- Slowly Changing Dimensions (SCD)
- Query Optimization
- Table Partitioning
- Advanced DAX Measures
- Forecasting Models
- Python Integration
- Cloud Deployment (AWS/Azure)
- Real-Time Data Processing

---

# Learning Outcomes

Through this project, I gained hands-on experience in:

- Relational Database Design
- Data Warehousing
- ETL Development
- SQL Analytics
- Business Intelligence
- Dashboard Storytelling
- KPI Development
- Retail Business Analysis
- Power BI Dashboard Development

---

# Conclusion

This project demonstrates an end-to-end data analytics workflow starting from transactional database design to analytical reporting and business intelligence visualization.

The solution helps businesses:

- Improve profitability
- Optimize product strategy
- Reduce operational inefficiencies
- Monitor sales performance
- Make data-driven decisions

This project showcases practical implementation of:

- OLTP Database Design
- OLAP Data Warehousing
- ETL Pipelines
- SQL Analytics
- Power BI Reporting
- Retail Business Intelligence

---

# Author

## Naman Gupta

- Data Analyst
- SQL Developer
- Power BI Developer
