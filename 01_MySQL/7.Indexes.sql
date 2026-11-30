
CREATE DATABASE company_db;
USE company_db;

-- Create Employee Table
CREATE TABLE employees(emp_id INT PRIMARY KEY, emp_name VARCHAR(50), department VARCHAR(50), email VARCHAR(100), salary INT, city VARCHAR(50));

-- Insert Records
INSERT INTO employees VALUES
(101,'Aarya','IT','aarya@gmail.com',60000,'Panvel'),
(102,'Rahul','HR','rahul@gmail.com',45000,'Mumbai'),
(103,'Sneha','Finance','sneha@gmail.com',70000,'Pune'),
(104,'Amit','IT','amit@gmail.com',55000,'Mumbai'),
(105,'Priya','Marketing','priya@gmail.com',50000,'Panvel');


-- CREATE INDEX   #Creates a normal index to improve search performance.
CREATE INDEX idx_name ON employees(emp_name);


-- CREATE UNIQUE INDEX    #Ensures duplicate values are not allowed.
CREATE UNIQUE INDEX idx_email ON employees(email);


-- CREATE COMPOSITE INDEX    #Creates an index on multiple columns.
CREATE INDEX idx_department_city ON employees(department,city);


-- SHOW INDEX    #Displays all indexes of the table.
SHOW INDEX FROM employees;


-- Using Indexed Columns
SELECT * FROM employees WHERE emp_name='Aarya';

SELECT * FROM employees WHERE email='rahul@gmail.com';

SELECT * FROM employees WHERE department='IT' AND city='Mumbai';


-- DROP INDEX  #Deletes an existing index.
DROP INDEX idx_name ON employees;

DROP INDEX idx_email ON employees;

DROP INDEX idx_department_city ON employees;


-- Display Final Table
SELECT * FROM employees;
