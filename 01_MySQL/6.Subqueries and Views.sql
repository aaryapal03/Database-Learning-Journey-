
CREATE DATABASE company_db;
USE company_db;

-- Create Employee Table
CREATE TABLE employees(emp_id INT PRIMARY KEY,emp_name VARCHAR(50),department VARCHAR(50),salary INT);

-- Insert Records
INSERT INTO employees VALUES(101,'Aarya','IT',60000), (102,'Rahul','HR',45000),(103,'Sneha','Finance',70000), (104,'Amit','IT',55000), (105,'Priya','Marketing',50000), (106,'Rohan','Finance',80000);


-- Simple Subquery   #Employees having maximum salary
SELECT * FROM employees WHERE salary=(SELECT MAX(salary) FROM employees);


-- Subquery with WHERE   #Employees earning more than average salary
SELECT * FROM employees WHERE salary>(SELECT AVG(salary) FROM employees);


-- Subquery with IN   #Employees working in IT or Finance
SELECT * FROM employees WHERE department IN(SELECT department FROM employees WHERE department IN('IT','Finance'));


-- Correlated Subquery   #Employees earning more than department average
SELECT * FROM employees e
WHERE salary>(
SELECT AVG(salary)
FROM employees
WHERE department=e.department
);


-- CREATE VIEW
CREATE VIEW employee_view AS
SELECT emp_id,emp_name,department,salary
FROM employees
WHERE salary>=60000;

-- Display View
SELECT * FROM employee_view;


-- UPDATE VIEW
UPDATE employee_view
SET salary=65000
WHERE emp_id=101;

SELECT * FROM employee_view;


-- DROP VIEW
DROP VIEW employee_view;

-- Display Original Table
SELECT * FROM employees;
