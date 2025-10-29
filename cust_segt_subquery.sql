-- Create database
CREATE DATABASE custsegsub_db;
USE custsegsub_db;
SHOW DATABASES;

-- Create orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE
);
SELECT * FROM orders;

-- Insert orders
INSERT INTO orders (order_id, customer_id, order_date) VALUES
(1001, 1, '2025-01-10'),
(1002, 2, '2025-02-15'),
(1003, 3, '2025-03-20'),
(1004, 4, '2025-04-05'),
(1005, 5, '2025-05-12'),
(1006, 6, '2025-06-01');
SELECT * FROM orders;

-- Create ratings table
CREATE TABLE ratings (
    rating_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    rating INT
);
SELECT * FROM ratings;

-- Insert ratings data
INSERT INTO ratings (rating_id, customer_id, product_id, rating) VALUES
(1, 2, 101, 5),
(2, 4, 102, 4),
(3, 5, 103, 3);
SELECT * FROM ratings;

--  Find the customer_ids of customers who are in the orders table but not in the ratings table

SELECT customer_id
FROM orders
WHERE customer_id NOT IN (SELECT customer_id FROM ratings);

-- Left Join
SELECT o.customer_id
FROM orders o
LEFT JOIN ratings r ON o.customer_id = r.customer_id
WHERE r.customer_id IS NULL;



