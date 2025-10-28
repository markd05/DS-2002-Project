DROP DATABASE IF EXISTS adventureworks_dw;
CREATE DATABASE IF NOT EXISTS adventureworks_dw;
USE adventureworks_dw;

-- Drop existing tables if re-running ETL
DROP TABLE IF EXISTS fact_internet_sales;
DROP TABLE IF EXISTS dim_date;
DROP TABLE IF EXISTS dim_customer;
DROP TABLE IF EXISTS dim_product;
DROP TABLE IF EXISTS dim_territory;

-- Customer dimension
CREATE TABLE dim_customer (
  customer_key INT PRIMARY KEY,
  person_id INT,
  store_id INT,
  territory_id INT
);

-- Product dimension
CREATE TABLE dim_product (
  product_key INT PRIMARY KEY,
  product_name VARCHAR(200),
  subcategory VARCHAR(100),
  category VARCHAR(100),
  standard_cost DECIMAL(18,4),
  list_price DECIMAL(18,4),
  avg_rating DECIMAL(5,2)
);

-- Territory dimension
CREATE TABLE dim_territory (
  territory_key INT PRIMARY KEY,
  name VARCHAR(100),
  group_name VARCHAR(100),
  country_region_code VARCHAR(10)
);

-- Fact table
CREATE TABLE fact_internet_sales (
  sales_key BIGINT AUTO_INCREMENT PRIMARY KEY,
  order_number VARCHAR(50),
  order_line_number INT,
  date_key INT,
  customer_key INT,
  product_key INT,
  territory_key INT,
  quantity INT,
  unit_price DECIMAL(18,4),
  discount DECIMAL(18,4),
  line_subtotal DECIMAL(18,4),
  tax_alloc DECIMAL(18,4),
  freight_alloc DECIMAL(18,4),
  total_due DECIMAL(18,4)
);
