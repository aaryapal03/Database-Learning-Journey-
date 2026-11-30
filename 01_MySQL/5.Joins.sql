
CREATE DATABASE company_db;
USE company_db;

-- Create Department Table
CREATE TABLE departments(department_id INT PRIMARY KEY,department_name VARCHAR(50));

-- Create Employee Table
CREATE TABLE employees(emp_id INT PRIMARY KEY,emp_name VARCHAR(50),department_id INT);

-- Insert Data into Departments
INSERT INTO departments VALUES
(1,'IT'), (2,'HR'), (3,'Finance'), (4,'Marketing');

-- Insert Data into Employees
INSERT INTO employees VALUES
(101,'Aarya',1), (102,'Rahul',2), (103,'Sneha',3), (104,'Amit',2),(105,'Priya',NULL), (106,'Rohan',5);


-- INNER JOIN (Returns only matching records from both tables.)

SELECT e.emp_id,e.emp_name,d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id=d.department_id;



-- LEFT JOIN (Returns all records from the left table and matching records from the right table.)

SELECT e.emp_id,e.emp_name,d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id=d.department_id;


-- RIGHT JOIN (Returns all records from the right table and matching records from the left table.)

SELECT e.emp_id,e.emp_name,d.department_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id=d.department_id;


-- FULL OUTER JOIN (MySQL doesn't support FULL OUTER JOIN directly. We use UNION of LEFT JOIN and RIGHT JOIN.)

SELECT e.emp_id,e.emp_name,d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id=d.department_id

UNION

SELECT e.emp_id,e.emp_name,d.department_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id=d.department_id;


-- CROSS JOIN (Returns every possible combination of both tables.)

SELECT e.emp_name,d.department_name
FROM employees e
CROSS JOIN departments d;


-- SELF JOIN (Used to join a table with itself.)

CREATE TABLE managers(emp_id INT PRIMARY KEY,emp_name VARCHAR(50),manager_id INT);

INSERT INTO managers VALUES(1,'Rohit',NULL), (2,'Aarya',1), (3,'Rahul',1), (4,'Sneha',2), (5,'Amit',2);

SELECT e.emp_name AS Employee,m.emp_name AS Manager
FROM managers e
LEFT JOIN managers m
ON e.manager_id=m.emp_id;


-- Display Tables
SELECT * FROM employees;
SELECT * FROM departments;
SELECT * FROM managers;
