
-- Show Existing Keyspaces
DESCRIBE KEYSPACES;


-- Create Keyspace
CREATE KEYSPACE college_db
WITH REPLICATION = {
'class':'SimpleStrategy',
'replication_factor':1
};


-- Use Keyspace
USE college_db;


-- Create Table
CREATE TABLE students(
student_id INT PRIMARY KEY,
name TEXT,
age INT,
city TEXT,
course TEXT,
marks INT
);


-- Describe Table
DESCRIBE TABLE students;


-- Insert One Record
INSERT INTO students(student_id,name,age,city,course,marks)
VALUES(101,'Aarya',18,'Panvel','BCA',92);


-- Insert Multiple Records
INSERT INTO students(student_id,name,age,city,course,marks)
VALUES(102,'Rahul',19,'Mumbai','BCA',85);

INSERT INTO students(student_id,name,age,city,course,marks)
VALUES(103,'Sneha',18,'Pune','BSc',78);

INSERT INTO students(student_id,name,age,city,course,marks)
VALUES(104,'Amit',20,'Mumbai','BCA',88);


-- Display All Records
SELECT * FROM students;


-- Display Selected Columns
SELECT name,marks FROM students;


-- Display One Record
 SELECT * FROM studentsWHERE student_id=101;


-- Update Record
UPDATE students SET marks=95 WHERE student_id=101;


-- Delete Record
DELETE FROM students WHERE student_id=103;


-- Display Updated Table
SELECT * FROM students;


-- Drop Table
DROP TABLE students;


-- Drop Keyspace
DROP KEYSPACE college_db;
