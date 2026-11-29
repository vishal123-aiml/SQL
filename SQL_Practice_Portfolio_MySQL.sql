-- SQL Practice Portfolio
-- Database: MySQL 8+
-- Purpose: Demonstrate basic SQL hands-on practice.
-- Run this script in MySQL Workbench or another MySQL client.
-- Understand the queries before sharing this file as evidence of your skills.

CREATE DATABASE IF NOT EXISTS sql_practice_db;
USE sql_practice_db;

-- 1. Create tables
CREATE TABLE IF NOT EXISTS departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department_id INT,
    salary DECIMAL(10, 2),
    city VARCHAR(50),
    joining_date DATE,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- 2. Insert sample data
INSERT INTO departments (department_id, department_name) VALUES
(1, 'Engineering'),
(2, 'Human Resources'),
(3, 'Sales'),
(4, 'Finance')
ON DUPLICATE KEY UPDATE department_name = VALUES(department_name);

INSERT INTO employees
(employee_id, employee_name, department_id, salary, city, joining_date)
VALUES
(101, 'Aarav Sharma', 1, 55000, 'Bhopal', '2024-01-15'),
(102, 'Diya Verma', 1, 62000, 'Indore', '2023-08-10'),
(103, 'Kabir Singh', 2, 42000, 'Bhopal', '2024-03-01'),
(104, 'Meera Patel', 3, 48000, 'Mumbai', '2022-11-20'),
(105, 'Ishaan Gupta', 3, 51000, 'Indore', '2023-05-12'),
(106, 'Ananya Rao', 4, 60000, 'Pune', '2022-07-18')
ON DUPLICATE KEY UPDATE
employee_name = VALUES(employee_name),
department_id = VALUES(department_id),
salary = VALUES(salary),
city = VALUES(city),
joining_date = VALUES(joining_date);

-- 3. Basic SELECT queries
SELECT * FROM employees;

SELECT employee_name, salary
FROM employees;

-- 4. Filtering with WHERE and logical operators
SELECT *
FROM employees
WHERE salary > 50000;

SELECT *
FROM employees
WHERE city = 'Bhopal' OR city = 'Indore';

SELECT *
FROM employees
WHERE salary BETWEEN 45000 AND 60000;

-- 5. Sorting and limiting results
SELECT employee_name, salary
FROM employees
ORDER BY salary DESC
LIMIT 3;

-- 6. Aggregate functions and grouping
SELECT
    department_id,
    COUNT(*) AS employee_count,
    ROUND(AVG(salary), 2) AS average_salary
FROM employees
GROUP BY department_id;

-- 7. Filtering grouped results with HAVING
SELECT
    department_id,
    COUNT(*) AS employee_count
FROM employees
GROUP BY department_id
HAVING COUNT(*) >= 2;

-- 8. INNER JOIN: employee details with department names
SELECT
    e.employee_id,
    e.employee_name,
    d.department_name,
    e.salary
FROM employees AS e
INNER JOIN departments AS d
    ON e.department_id = d.department_id
ORDER BY d.department_name, e.employee_name;

-- 9. LEFT JOIN: include departments even if they have no employees
SELECT
    d.department_name,
    e.employee_name
FROM departments AS d
LEFT JOIN employees AS e
    ON d.department_id = e.department_id;

-- 10. Subquery: employees earning above the company average
SELECT employee_name, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

-- 11. UPDATE: safely change one employee's city
UPDATE employees
SET city = 'Bhopal'
WHERE employee_id = 105;

-- Verify the update
SELECT employee_id, employee_name, city
FROM employees
WHERE employee_id = 105;

-- 12. CASE expression: classify salary levels
SELECT
    employee_name,
    salary,
    CASE
        WHEN salary >= 60000 THEN 'High'
        WHEN salary >= 50000 THEN 'Medium'
        ELSE 'Entry'
    END AS salary_band
FROM employees;

-- 13. DISTINCT: list unique cities
SELECT DISTINCT city
FROM employees
ORDER BY city;

-- DELETE and DROP are intentionally omitted from execution to prevent
-- accidental data loss. Learn their behavior before using them.
