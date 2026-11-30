
CREATE DATABASE college_db;
USE college_db;


-- FIRST NORMAL FORM (1NF)    #Each column should contain only atomic (single) values.
CREATE TABLE students_1nf(student_id INT PRIMARY KEY, student_name VARCHAR(50), course VARCHAR(50));

INSERT INTO students_1nf VALUES (101,'Aarya','Python'), (102,'Rahul','Java'), (103,'Sneha','SQL');

SELECT * FROM students_1nf;


-- SECOND NORMAL FORM (2NF)     #Table should be in 1NF and every non-key attribute should depend on the entire primary key as well no partial dependency.
CREATE TABLE students(student_id INT PRIMARY KEY,student_name VARCHAR(50));
CREATE TABLE courses(course_id INT PRIMARY KEY,course_name VARCHAR(50));

CREATE TABLE enrollments(
student_id INT,
course_id INT,
PRIMARY KEY(student_id,course_id),
FOREIGN KEY(student_id) REFERENCES students(student_id),
FOREIGN KEY(course_id) REFERENCES courses(course_id)
);


INSERT INTO students VALUES (101,'Aarya'),(102,'Rahul');
INSERT INTO courses VALUES(1,'Python'), (2,'SQL');
INSERT INTO enrollments VALUES(101,1), (101,2), (102,2);

SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;


-- THIRD NORMAL FORM (3NF)    #Table should be in 2NF and no transitive dependency.
CREATE TABLE departments(department_id INT PRIMARY KEY, department_name VARCHAR(50));
CREATE TABLE employees(emp_id INT PRIMARY KEY, emp_name VARCHAR(50), department_id INT, FOREIGN KEY(department_id) REFERENCES departments(department_id));

INSERT INTO departments VALUES(1,'IT'), (2,'HR');
INSERT INTO employees VALUES(101,'Aarya',1), (102,'Rahul',2);

SELECT * FROM departments;
SELECT * FROM employees;


-- BOYCE-CODD NORMAL FORM (BCNF)   #Every determinant should be a candidate key.
CREATE TABLE subjects(subject_id INT PRIMARY KEY, subject_name VARCHAR(50), faculty_name VARCHAR(50));

INSERT INTO subjects VALUES (1,'DBMS','Dr. Manasi'), (2,'Python','Prof. Sanjana'), (3,'Java','Dr. Singh');

SELECT * FROM subjects;


-- Display All Tables
SHOW TABLES;
