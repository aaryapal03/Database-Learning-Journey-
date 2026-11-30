
CREATE DATABASE college_db;
USE college_db;

-- Create Table
CREATE TABLE students(
student_id INT PRIMARY KEY,
name VARCHAR(50) NOT NULL,
age INT CHECK(age>=18),
city VARCHAR(50),
course VARCHAR(50),
marks INT,
email VARCHAR(100) UNIQUE
);

-- Insert Records
INSERT INTO students VALUES
(101,'Aarya',18,'Panvel','BCA',92,'aarya@gmail.com'),
(102,'Rahul',19,'Mumbai','BCA',85,'rahul@gmail.com'),
(103,'Sneha',18,'Pune','BSc',78,'sneha@gmail.com'),
(104,'Amit',20,'Mumbai','BCA',88,'amit@gmail.com'),
(105,'Priya',19,'Panvel','BCom',95,'priya@gmail.com');

-- Display Data
SELECT * FROM students;

-- Specific Columns
SELECT name,marks FROM students;

-- Alias
SELECT name AS Student_Name,marks AS Total_Marks FROM students;

-- WHERE
SELECT * FROM students WHERE city='Mumbai';

-- DISTINCT
SELECT DISTINCT city FROM students;

-- ORDER BY
SELECT * FROM students ORDER BY marks DESC;

-- LIMIT
SELECT * FROM students LIMIT 3;

-- BETWEEN
SELECT * FROM students WHERE marks BETWEEN 80 AND 95;

-- IN
SELECT * FROM students WHERE city IN('Mumbai','Panvel');

-- LIKE
SELECT * FROM students WHERE name LIKE 'A%';

-- IS NULL
SELECT * FROM students WHERE city IS NULL;

-- IS NOT NULL
SELECT * FROM students WHERE city IS NOT NULL;

-- UPDATE
UPDATE students
SET marks=96
WHERE student_id=101;

-- DELETE
DELETE FROM students
WHERE student_id=103;

-- Aggregate Functions
SELECT COUNT(*) AS Total_Students FROM students;

SELECT SUM(marks) AS Total_Marks FROM students;

SELECT AVG(marks) AS Average_Marks FROM students;

SELECT MAX(marks) AS Highest_Marks FROM students;

SELECT MIN(marks) AS Lowest_Marks FROM students;

-- String Functions
SELECT UPPER(name) FROM students;

SELECT LOWER(name) FROM students;

SELECT LENGTH(name) FROM students;

SELECT CONCAT(name,' - ',course) FROM students;

SELECT SUBSTRING(name,1,3) FROM students;

-- Numeric Functions
SELECT CEIL(85.25);

SELECT FLOOR(85.99);

SELECT ROUND(85.67);

SELECT MOD(25,4);

SELECT ABS(-50);

SELECT POWER(2,5);

SELECT SQRT(81);

-- Date Functions
SELECT CURDATE();

SELECT CURTIME();

SELECT NOW();

SELECT YEAR(NOW());

SELECT MONTH(NOW());

SELECT DAY(NOW());

-- GROUP BY
SELECT city,COUNT(*) AS Total
FROM students
GROUP BY city;

-- HAVING
SELECT city,AVG(marks) AS Average
FROM students
GROUP BY city
HAVING AVG(marks)>85;

-- Create Department Table
CREATE TABLE departments(
dept_id INT PRIMARY KEY,
dept_name VARCHAR(50)
);

INSERT INTO departments VALUES
(1,'IT'),
(2,'HR'),
(3,'Finance');

-- Create Employee Table
CREATE TABLE employees(
emp_id INT PRIMARY KEY,
emp_name VARCHAR(50),
salary INT,
dept_id INT,
FOREIGN KEY(dept_id) REFERENCES departments(dept_id)
);

INSERT INTO employees VALUES
(1,'Rohan',50000,1),
(2,'Neha',60000,2),
(3,'Karan',70000,1),
(4,'Anjali',65000,3);

-- INNER JOIN
SELECT e.emp_name,d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id=d.dept_id;

-- LEFT JOIN
SELECT e.emp_name,d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id=d.dept_id;

-- RIGHT JOIN
SELECT e.emp_name,d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id=d.dept_id;

-- CROSS JOIN
SELECT e.emp_name,d.dept_name
FROM employees e
CROSS JOIN departments d;

-- SELF JOIN
SELECT A.emp_name AS Employee,
B.emp_name AS Employee2
FROM employees A
JOIN employees B
ON A.dept_id=B.dept_id
WHERE A.emp_id<>B.emp_id;

-- Subquery
SELECT *
FROM employees
WHERE salary>(
SELECT AVG(salary)
FROM employees);

-- View
CREATE VIEW employee_view AS
SELECT emp_name,salary
FROM employees
WHERE salary>55000;

SELECT * FROM employee_view;

DROP VIEW employee_view;

-- Index
CREATE INDEX idx_name
ON employees(emp_name);

SHOW INDEX FROM employees;

DROP INDEX idx_name ON employees;

-- Transaction
START TRANSACTION;

UPDATE employees
SET salary=salary+5000
WHERE emp_id=1;

SAVEPOINT sp1;

UPDATE employees
SET salary=salary+3000
WHERE emp_id=2;

ROLLBACK TO sp1;

COMMIT;

-- Mixed Practice Queries

SELECT * FROM students WHERE marks>80;

SELECT city,COUNT(*) FROM students GROUP BY city;

SELECT city,AVG(marks)
FROM students
GROUP BY city
HAVING AVG(marks)>85;

SELECT * FROM students
ORDER BY marks DESC
LIMIT 2;

SELECT e.emp_name,d.dept_name,e.salary
FROM employees e
INNER JOIN departments d
ON e.dept_id=d.dept_id
WHERE e.salary>55000;

SELECT *
FROM students
WHERE marks=(
SELECT MAX(marks)
FROM students
);

SELECT name,course
FROM students
WHERE course='BCA'
ORDER BY marks DESC;

SELECT COUNT(*)
FROM employees;

SELECT MAX(salary)
FROM employees;

SELECT MIN(salary)
FROM employees;

SELECT AVG(salary)
FROM employees;

SELECT SUM(salary)
FROM employees;
