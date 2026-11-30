
CREATE DATABASE company_db;
USE company_db;


-- CONSTRAINTS
CREATE TABLE employees(emp_id INT AUTO_INCREMENT PRIMARY KEY,
emp_name VARCHAR(50) NOT NULL,
email VARCHAR(100) UNIQUE,
age INT CHECK(age>=18),
department VARCHAR(50) DEFAULT 'Not Assigned',
salary DECIMAL(10,2),
PRIMARY KEY(emp_id));

INSERT INTO employees(emp_name,email,age,department,salary) VALUES
('Aarya','aarya@gmail.com',20,'IT',60000),
('Rahul','rahul@gmail.com',22,'HR',45000),
('Sneha','sneha@gmail.com',21,'Finance',70000);

SELECT * FROM employees;


-- FOREIGN KEY
CREATE TABLE departments(dept_id INT PRIMARY KEY,dept_name VARCHAR(50));
INSERT INTO departments VALUES(1,'IT'),(2,'HR'),(3,'Finance');

CREATE TABLE staff(staff_id INT PRIMARY KEY,staff_name VARCHAR(50),dept_id INT,FOREIGN KEY(dept_id) REFERENCES departments(dept_id));
INSERT INTO staff VALUES(101,'Aarya',1),(102,'Rahul',2),(103,'Sneha',3);

SELECT * FROM staff;
