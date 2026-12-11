
-- MODULE 5: CUSTOMER ORDER TRACKING SYSTEM

-- STEP 1: CREATE DATABASE
CREATE DATABASE CustomerOrderDB;
GO

USE CustomerOrderDB;
GO


-- STEP 2: CREATE CUSTOMERS TABLE
CREATE TABLE Customers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);


-- STEP 3: CREATE ORDERS TABLE
CREATE TABLE Orders
(
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10,2),

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);


-- STEP 4: INSERT CUSTOMER DATA
INSERT INTO Customers
(CustomerID, CustomerName, City)
VALUES
(1, 'Arjun', 'Salem'),
(2, 'Priya', 'Erode'),
(3, 'Karthik', 'Salem'),
(4, 'Divya', 'Rasipuram');


-- STEP 5: INSERT ORDER DATA
INSERT INTO Orders
(OrderID, CustomerID, OrderDate, Amount)
VALUES
(101, 1, '2026-11-10', 2500.00),
(102, 1, '2026-11-15', 1200.00),
(103, 2, '2026-11-18', 4500.00),
(104, 4, '2026-12-01', 800.00);


-- STEP 6: VERIFY TABLE DATA
SELECT * FROM Customers;

SELECT * FROM Orders;


-- STEP 7: TASK 1 - ACTIVE ORDERS
-- INNER JOIN

SELECT
    o.OrderID,
    c.CustomerName,
    c.City,
    o.Amount
FROM Orders o
INNER JOIN Customers c
ON o.CustomerID = c.CustomerID;


-- STEP 8: TASK 2 - INACTIVE CUSTOMERS
-- LEFT JOIN

SELECT
    c.CustomerID,
    c.CustomerName,
    c.City
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;


-- STEP 9: TASK 3 - CUSTOMER SPENDING SUMMARY
-- LEFT JOIN + GROUP BY

SELECT
    c.CustomerName,
    COUNT(o.OrderID) AS TotalOrders,
    COALESCE(SUM(o.Amount), 0) AS TotalAmountSpent
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID
GROUP BY
    c.CustomerID,
    c.CustomerName;
