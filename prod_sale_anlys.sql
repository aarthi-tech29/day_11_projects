-- Create database
CREATE DATABASE prodsale_db;
USE prodsale_db;
SHOW DATABASES;

-- Create products table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    unit_price DECIMAL(10,2)
);
SELECT * FROM products;

-- Insert products
INSERT INTO products (product_id, product_name, category, unit_price) VALUES
(1, 'Laptop', 'Electronics', 50000),
(2, 'Mouse', 'Electronics', 500),
(3, 'Chair', 'Furniture', 2000),
(4, 'Desk', 'Furniture', 5000),
(5, 'Notebook', 'Stationery', 50),
(6, 'Pen', 'Stationery', 10);
SELECT * FROM products;

-- Create sales table
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    quantity INT,
    sale_date DATE
);

SELECT * FROM sales;

-- Insert sales data
INSERT INTO sales (sale_id, product_id, quantity, sale_date) VALUES
(101, 1, 5, '2025-01-10'),
(102, 2, 10, '2025-01-12'),
(103, 3, 3, '2025-01-15'),
(104, 4, 2, '2025-01-20'),
(105, 5, 20, '2025-01-25'),
(106, 6, 50, '2025-01-30');
SELECT * FROM sales;

-- Find the total sales revenue for each product category
SELECT p.category AS Category, SUM(p.unit_price * s.quantity) AS Total_Sales_Revenue
FROM products p
JOIN sales s 
ON p.product_id = s.product_id
GROUP BY p.category;

-- Including product name
SELECT p.product_name AS Product_Name, p.category AS Category, SUM(s.quantity * p.unit_price) AS Total_Revenue
FROM products p
JOIN sales s 
ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name, p.category;



