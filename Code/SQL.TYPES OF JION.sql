
CREATE DATABASE JoinDB;

USE JoinDB;

CREATE TABLE Customers
(
    CustomerId INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

CREATE TABLE Orders
(
    OrderId INT PRIMARY KEY,
    CustomerId INT,
    ProductName VARCHAR(50),
    Amount INT
);

INSERT INTO Customers
VALUES
(1, 'Arun', 'Chennai'),
(2, 'Bala', 'Coimbatore'),
(3, 'Kumar', 'Madurai'),
(4, 'Priya', 'Salem'),
(5, 'Divya', 'Erode');

INSERT INTO Orders
VALUES
(101, 1, 'Laptop', 50000),
(102, 2, 'Mobile', 20000),
(103, 1, 'Keyboard', 1500),
(104, 3, 'Mouse', 800),
(105, 6, 'Monitor', 12000);

SELECT * FROM Customers;

SELECT * FROM Orders;


SELECT
Customers.CustomerId,
Customers.CustomerName,
Orders.OrderId,
Orders.ProductName,
Orders.Amount
FROM Customers
INNER JOIN Orders
ON Customers.CustomerId = Orders.CustomerId;


SELECT
Customers.CustomerId,
Customers.CustomerName,
Orders.OrderId,
Orders.ProductName,
Orders.Amount
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerId = Orders.CustomerId;


SELECT
Customers.CustomerId,
Customers.CustomerName,
Orders.OrderId,
Orders.ProductName,
Orders.Amount
FROM Customers
RIGHT JOIN Orders
ON Customers.CustomerId = Orders.CustomerId;


SELECT
Customers.CustomerId,
Customers.CustomerName,
Orders.OrderId,
Orders.ProductName,
Orders.Amount
FROM Customers
FULL OUTER JOIN Orders
ON Customers.CustomerId = Orders.CustomerId;


SELECT
Customers.CustomerName,
Orders.ProductName
FROM Customers
CROSS JOIN Orders;


CREATE TABLE Employees
(
    EmployeeId INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    ManagerId INT
);

INSERT INTO Employees
VALUES
(1, 'Arun', NULL),
(2, 'Bala', 1),
(3, 'Kumar', 1),
(4, 'Priya', 2),
(5, 'Divya', 2);

SELECT
E.EmployeeName AS Employee,
M.EmployeeName AS Manager
FROM Employees E
LEFT JOIN Employees M
ON E.ManagerId = M.EmployeeId;
