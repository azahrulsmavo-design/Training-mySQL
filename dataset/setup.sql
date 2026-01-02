-- WARN: This script drops existing tables.
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS DateDim; -- Rename to DateDim to avoid reserved keyword issues
DROP TABLE IF EXISTS Weather;

-- 1. Create Tables
CREATE TABLE Products (
    ProductID VARCHAR(50) PRIMARY KEY,
    Category VARCHAR(50),
    SubCategory VARCHAR(50),
    ProductName VARCHAR(100),
    UnitCost DECIMAL(10, 2)
);

CREATE TABLE Customers (
    CustomerID VARCHAR(50) PRIMARY KEY,
    CustomerName VARCHAR(100),
    Segment VARCHAR(50),
    JoinDate DATE,
    Region VARCHAR(50) -- Added region to customer for potential conflicts check
);

CREATE TABLE Orders (
    OrderID VARCHAR(50),
    OrderDate DATE,
    CustomerID VARCHAR(50),
    ProductID VARCHAR(50),
    Quantity INT,
    SalesAmount DECIMAL(10, 2),
    Region VARCHAR(50)
);

CREATE TABLE DateDim (
    DateKey INT PRIMARY KEY,
    DateValue DATE,
    Year INT,
    Month INT,
    MonthName VARCHAR(20),
    Quarter VARCHAR(5)
);

CREATE TABLE Weather (
    id INT PRIMARY KEY,
    recordDate DATE,
    temperature INT
);

-- 2. Insert Data (Products)
INSERT INTO Products VALUES
('P001','Electronics','Phones','TechPhone X',400),
('P002','Electronics','Phones','TechPhone Mini',250),
('P003','Electronics','Laptops','TechPro Laptop',800),
('P004','Furniture','Chairs','ErgoChair',150),
('P005','Furniture','Tables','Oak Desk',300),
('P006','Office Supplies','Binders','Clear Binder',5),
('P007','Office Supplies','Art','Markers Set',12),
('P008','Electronics','Accessories','Wireless Mouse',25),
('P009','Electronics','Accessories','Mechanical Keyboard',80),
('P010','Furniture','Furnishings','Desk Lamp',45);

-- 3. Insert Data (Customers)
INSERT INTO Customers (CustomerID, CustomerName, Segment, JoinDate, Region) VALUES
('C001','John Doe','Consumer','2023-01-15','North'),
('C002','Jane Smith','Corporate','2023-02-20','East'),
('C003','Alice Brown','Consumer','2023-03-10','South'),
('C004','Bob White','Home Office','2023-04-05','West'),
('C005','Charlie Green','Corporate','2023-05-12','North'),
('C006','Diana Black','Consumer','2023-06-25','East'),
('C007','Ethan Blue','Consumer','2023-07-30','South'),
('C008','Fiona Red','Corporate','2023-08-14','West'),
('C009','George Gray','Home Office','2023-09-01','North'),
('C010','Hannah Gold','Consumer','2023-10-18','East');

-- 4. Insert Data (Orders) - Including "Dirty" Data
-- Note: O1001 is duplicated. C099 is an orphan customer. P999 is an orphan product. 'east' vs 'East'.
INSERT INTO Orders VALUES
('O1001','2024-01-05','C001','P001',1,600,'North'),
('O1001','2024-01-05','C001','P001',1,600,'North'), -- Duplicate
('O1002','2024-01-10','C002','P004',4,800,'East'),
('O1003','2024-01-15','C003','P006',10,80,'east'), -- Inconsistent Case
('O1004','2024-02-01','C099','P008',2,70,'West'), -- Orphan Customer
('O1005','2024-02-05','C005','P999',2,700,'North'), -- Orphan Product
('O1006','2024-02-12','C008','P003',1,1200,'WEST'), -- Inconsistent Case
('O1007','2024-03-01','C004','P010',3,180,'South'),
('O1008','2024-03-10','C006','P007',5,100,'EAST'), -- Inconsistent Case
('O1009','2024-03-20','C007','P005',1,450,'South'),
('O1010','2024-04-02','C009','P009',2,240,'North'),
('O1011','2024-04-05','C010','P001',1,600,'East'),
('O1012','2024-04-15','C002','P008',3,105,'West');

-- 5. Insert Data (DateDim) - Condensed
INSERT INTO DateDim VALUES
(20230101, '2023-01-01', 2023, 1, 'January', 'Q1'),
(20230201, '2023-02-01', 2023, 2, 'February', 'Q1'),
(20230301, '2023-03-01', 2023, 3, 'March', 'Q1'),
(20230401, '2023-04-01', 2023, 4, 'April', 'Q2'),
(20230501, '2023-05-01', 2023, 5, 'May', 'Q2'),
(20230601, '2023-06-01', 2023, 6, 'June', 'Q2'),
(20230701, '2023-07-01', 2023, 7, 'July', 'Q3'),
(20230801, '2023-08-01', 2023, 8, 'August', 'Q3'),
(20230901, '2023-09-01', 2023, 9, 'September', 'Q3'),
(20231001, '2023-10-01', 2023, 10, 'October', 'Q4'),
(20231101, '2023-11-01', 2023, 11, 'November', 'Q4'),
(20231201, '2023-12-01', 2023, 12, 'December', 'Q4'),
(20240101, '2024-01-01', 2024, 1, 'January', 'Q1'),
(20240201, '2024-02-01', 2024, 2, 'February', 'Q1'),
(20240301, '2024-03-01', 2024, 3, 'March', 'Q1'),
(20240401, '2024-04-01', 2024, 4, 'April', 'Q2');

-- 6. Insert Data (Weather) - LeetCode 197
INSERT INTO Weather (id, recordDate, temperature) VALUES
(1, '2015-01-01', 10),
(2, '2015-01-02', 25),
(3, '2015-01-03', 20),
(4, '2015-01-04', 30);
