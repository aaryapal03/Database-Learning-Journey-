
-- E-Commerce Database Management System (MySQL)

-- 1. CREATE DATABASE
CREATE DATABASE Ecommerce;
USE Ecommerce;


-- 2. CREATE TABLES AND INSERT RECORDS

-- a. Customer
CREATE TABLE Customer (
    Customer_id   INT PRIMARY KEY,
    Customer_name VARCHAR(50),
    Email_id      VARCHAR(100),
    Phone         VARCHAR(15),
    Address       VARCHAR(100)
);

INSERT INTO Customer VALUES
(1, 'aarya', 'aarya03@gmail.com', '12345', 'karjat'),
(2, 'rohan', 'rohan54@gmail.com', '45321', 'Asroti'),
(3, 'bala',  'bala@gmail.com',    '32415', 'panvel');

SELECT * FROM Customer;

-- b. Category
CREATE TABLE Category (
    Category_id   INT PRIMARY KEY,
    Category_name VARCHAR(50)
);

INSERT INTO Category VALUES
(11, 'Electronics'),
(12, 'Clothing'),
(13, 'Groceries'),
(14, 'Books');

SELECT * FROM Category;

-- c. Product
CREATE TABLE Product (
    Product_id   INT PRIMARY KEY,
    Product_name VARCHAR(100),
    Price        INT,
    Category_id  INT,
    FOREIGN KEY (Category_id) REFERENCES Category(Category_id)
);

INSERT INTO Product VALUES
(21, 'laptop',    90000, 11),
(22, 'jeans',     2000,  12),
(23, 'soyabeans', 500,   13);

SELECT * FROM Product;

-- d. Orders
CREATE TABLE Orders (
    Order_id     INT PRIMARY KEY,
    Customer_id  INT,
    Order_date   DATE,
    Total_amount INT,
    FOREIGN KEY (Customer_id) REFERENCES Customer(Customer_id)
);

INSERT INTO Orders VALUES
(31, 1, '2026-09-21', 22000),
(32, 2, '2026-08-17', 55000),
(33, 3, '2026-07-25', 35000);

SELECT * FROM Orders;

-- e. Order_item
CREATE TABLE Order_item (
    Item_id    INT PRIMARY KEY,
    Order_id   INT,
    Product_id INT,
    Quantity   INT,
    FOREIGN KEY (Order_id)   REFERENCES Orders(Order_id),
    FOREIGN KEY (Product_id) REFERENCES Product(Product_id)
);

INSERT INTO Order_item VALUES
(41, 31, 21, 2),
(42, 32, 22, 5),
(43, 33, 23, 1);

SELECT * FROM Order_item;

-- f. Payment
CREATE TABLE Payment (
    Payment_id     INT PRIMARY KEY,
    Order_id       INT,
    Payment_mode   VARCHAR(50),
    Payment_status VARCHAR(100),
    FOREIGN KEY (Order_id) REFERENCES Orders(Order_id)
);

INSERT INTO Payment VALUES
(51, 31, 'UPI',              'Paid'),
(52, 32, 'Cash on delivery', 'Pending'),
(53, 33, 'Debit card',       'Failed');

SELECT * FROM Payment;


-- 3. UPDATE
UPDATE Customer SET Email_id = 'bala03@gmail.com' WHERE Customer_id = 3;
SELECT * FROM Customer;

UPDATE Payment SET Payment_status = 'Paid' WHERE Payment_id = 52;
SELECT * FROM Payment;


-- 4. DELETE
DELETE FROM Payment WHERE Payment_id = 53;
SELECT * FROM Payment;


-- 5. INNER JOIN
SELECT Customer.Customer_id, Customer.Customer_name, Customer.Address,
       Orders.Order_date, Orders.Total_amount
FROM Customer
INNER JOIN Orders ON Customer.Customer_id = Orders.Customer_id;

SELECT Product.Product_id, Product.Product_name, Product.Price,
       Order_item.Quantity
FROM Product
INNER JOIN Order_item ON Product.Product_id = Order_item.Product_id;


-- 6. LEFT JOIN
SELECT Customer.Customer_id, Customer.Customer_name, Customer.Address,
       Orders.Order_date, Orders.Total_amount
FROM Customer
LEFT JOIN Orders ON Customer.Customer_id = Orders.Customer_id;

SELECT Product.Product_Name, Category.Category_Name
FROM Product
LEFT JOIN Category
ON Product.Category_ID = Category.Category_ID;


-- 7. AGGREGATE FUNCTIONS
SELECT SUM(Total_amount) AS Total_Sales FROM Orders;

SELECT AVG(Price) AS Average_Price FROM Product;

SELECT Category_ID, COUNT(Product_ID) AS Total_Products
FROM Product
GROUP BY Category_ID;

SELECT Customer_ID, SUM(Total_Amount) AS Total_Spent
FROM Orders
GROUP BY Customer_ID;


-- 8. SUBQUERY
SELECT Payment_id, Payment_status FROM Payment
WHERE Payment_status = (SELECT Payment_status FROM Payment WHERE Payment_id = 51);

SELECT Customer_id, Total_amount FROM Orders
WHERE Total_amount > (SELECT Total_amount FROM Orders WHERE Customer_id = 1);

SELECT Product_id, Product_name, Price FROM Product
WHERE Category_id IN (SELECT Category_id FROM Product WHERE Category_id = 11);


-- TRANSACTION MANAGEMENT (COMMIT, ROLLBACK, SAVEPOINT)
START TRANSACTION;

UPDATE Payment SET Payment_mode = 'Debit card' WHERE Payment_id = 52;

SAVEPOINT sp2;

UPDATE Payment SET Payment_mode = 'Cash on delivery' WHERE Payment_id = 52;
UPDATE Payment SET Payment_mode = 'UPI' WHERE Payment_id = 52;

ROLLBACK TO sp2;

COMMIT;

SELECT * FROM Payment;
