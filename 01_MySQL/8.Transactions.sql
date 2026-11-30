
CREATE DATABASE bank_db;
USE bank_db;

-- Create Table
CREATE TABLE accounts(account_no INT PRIMARY KEY, holder_name VARCHAR(50),balance DECIMAL(10,2));

-- Insert Records
INSERT INTO accounts VALUES (101,'Aarya',50000), (102,'Rahul',35000), (103,'Sneha',60000);

-- Display Initial Records
SELECT * FROM accounts;


-- START TRANSACTION   #Begins a new transaction.
START TRANSACTION;

UPDATE accounts SET balance=balance-5000 WHERE account_no=101;
UPDATE accounts SET balance=balance+5000 WHERE account_no=102;

SELECT * FROM accounts;


-- COMMIT    #Permanently saves all changes.
COMMIT;

SELECT * FROM accounts;


-- ROLLBACK   #Undoes all changes made after START TRANSACTION.
START TRANSACTION;

UPDATE accounts SET balance=balance-10000 WHERE account_no=102;

SELECT * FROM accounts;

ROLLBACK;

SELECT * FROM accounts;


-- SAVEPOINT   #Creates a point within a transaction.
START TRANSACTION;

UPDATE accounts SET balance=balance-3000 WHERE account_no=101;

SAVEPOINT sp1;

UPDATE accounts SET balance=balance+3000 WHERE account_no=103;

SELECT * FROM accounts;


-- ROLLBACK TO SAVEPOINT   #Returns to the specified savepoint.
ROLLBACK TO sp1;

SELECT * FROM accounts;

COMMIT;


-- Final Records
SELECT * FROM accounts;
