CREATE DATABASE IF NOT EXISTS datawarehouseanalytic;
USE datawarehouseanalytic;

-- Dimension: Customers
CREATE TABLE dim_customers (
    customer_key INT PRIMARY KEY,
    customer_id INT,
    customer_number VARCHAR(20),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    country VARCHAR(50),
    marital_status VARCHAR(20),
    gender VARCHAR(10),
    birthdate DATE,
    create_date DATE
);

-- Dimension: Products
CREATE TABLE dim_products (
    product_key INT PRIMARY KEY,
    product_id INT,
    product_number VARCHAR(30),
    product_name VARCHAR(100),
    color VARCHAR(20),
    list_price DECIMAL(10,2),
    sell_start_date DATE
);

-- Fact: Sales
CREATE TABLE fact_sales (
    order_number VARCHAR(20),
    product_key INT,
    customer_key INT,
    order_date DATE,
    shipping_date DATE,
    due_date DATE,
    sales_amount DECIMAL(10,2),
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (product_key) REFERENCES dim_products(product_key),
    FOREIGN KEY (customer_key) REFERENCES dim_customers(customer_key)
);
