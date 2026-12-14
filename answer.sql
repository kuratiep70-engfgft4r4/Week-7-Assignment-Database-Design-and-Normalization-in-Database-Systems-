-- ==========================================================
-- PLP Database Systems - Week 7 Assignment
-- Database Design and Normalization
-- File: answer.sql
-- ==========================================================

-- ==========================================================
-- Question 1: Achieving First Normal Form (1NF)
-- ==========================================================
-- Explanation:
-- The original ProductDetail table violates First Normal Form (1NF) because
-- the Products column contains multiple comma-separated values in a single cell.
-- To achieve 1NF, each row must store a single atomic product per order,
-- using (OrderID, Product) as the composite primary key.

CREATE TABLE ProductDetail_1NF (
    OrderID INT NOT NULL,
    CustomerName VARCHAR(100) NOT NULL,
    Product VARCHAR(100) NOT NULL,
    PRIMARY KEY (OrderID, Product)
);

INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product) VALUES
    (101, 'John Doe', 'Laptop'),
    (101, 'John Doe', 'Mouse'),
    (102, 'Jane Smith', 'Tablet'),
    (102, 'Jane Smith', 'Keyboard'),
    (102, 'Jane Smith', 'Mouse'),
    (103, 'Emily Clark', 'Phone');


-- ==========================================================
-- Question 2: Achieving Second Normal Form (2NF)
-- ==========================================================
-- Explanation:
-- In the OrderDetails table, the composite primary key is (OrderID, Product).
-- Partial Dependency Identified: CustomerName depends only on OrderID
-- (part of the composite primary key), rather than on the full key (OrderID, Product).
-- To achieve 2NF, we split the table into two normalized relations:
--   1. Orders (OrderID PK, CustomerName)
--   2. OrderItems (OrderID, Product PK, Quantity, with Foreign Key to Orders)

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL
);

CREATE TABLE OrderItems (
    OrderID INT NOT NULL,
    Product VARCHAR(100) NOT NULL,
    Quantity INT NOT NULL,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

INSERT INTO Orders (OrderID, CustomerName) VALUES
    (101, 'John Doe'),
    (102, 'Jane Smith'),
    (103, 'Emily Clark');

INSERT INTO OrderItems (OrderID, Product, Quantity) VALUES
    (101, 'Laptop', 2),
    (101, 'Mouse', 1),
    (102, 'Tablet', 3),
    (102, 'Keyboard', 1),
    (102, 'Mouse', 2),
    (103, 'Phone', 1);
