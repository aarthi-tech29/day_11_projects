-- Create database
CREATE DATABASE empPerf_db;
USE empPerf_db;
SHOW DATABASES;

-- Create employees table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(50),
    performance_score DECIMAL(5,2)
);
SELECT * FROM employees;

-- Insert employees
INSERT INTO employees (employee_id, employee_name, department, performance_score) VALUES
(101, 'Arjun', 'IT', 78.5),
(102, 'Priya', 'HR', 82.0),
(103, 'Karthik', 'IT', 69.0),
(104, 'Divya', 'Finance', 90.0),
(105, 'Sneha', 'Marketing', 85.5),
(106, 'Ramesh', 'Sales', 72.0),
(107, 'Harini', 'IT', 88.0),
(108, 'Dinesh', 'HR', 65.0),
(109, 'Anjali', 'Sales', 80.0),
(110, 'Rajesh', 'Finance', 95.0);
SELECT * FROM employees;

-- Find all employees whose performance score is above the company-wide average
SELECT employee_name, department, performance_score
FROM employees
WHERE performance_score > (SELECT AVG(performance_score) FROM employees);

