-- Create database
CREATE DATABASE empdept_db;
USE empdept_db;
SHOW DATABASES;

-- Create departments table
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

SELECT * FROM departments;
-- Insert departments
INSERT INTO departments (department_id, department_name) VALUES
(1, 'Operations'),
(2, 'Research'),
(3, 'Customer Support'),
(4, 'Legal'),
(5, 'Logistics');

SELECT * FROM departments;

-- Create employees table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT,
    salary DECIMAL(10,2)
);

SELECT * FROM employees;

-- Insert new sample data
INSERT INTO employees (employee_id, employee_name, department_id, salary) VALUES
(201, 'Aarav', 2, 48000),
(202, 'Meera', 1, 52000),
(203, 'Vikram', 3, 45000),
(204, 'Nisha', 2, 60000),
(205, 'Rohan', 4, 70000),
(206, 'Tanvi', 5, 58000),
(207, 'Kiran', 2, 49000),
(208, 'Anya', 3, 43000),
(209, 'Aditya', 1, 55000);
SELECT * FROM employees;

-- Inner Join - Find the name of each employee and their corresponding department name
SELECT e.employee_name, d.department_name
FROM employees e
INNER JOIN departments d 
ON e.department_id = d.department_id;

--  Left Join - Find all departments, and list the employees in them. Include departments that may not have any employees yet.
INSERT INTO departments (department_id, department_name) 
VALUES(6, 'Quality Assurance');

SELECT d.department_name, e.employee_name
FROM departments d
LEFT JOIN employees e 
ON d.department_id = e.department_id;

-- Join with Aggregation - Find the average salary for each department

SELECT d.department_name, ROUND(AVG(e.salary),2) AS avg_salary
FROM employees e
JOIN departments d 
ON e.department_id = d.department_id
GROUP BY d.department_name;




