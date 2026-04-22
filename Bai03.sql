CREATE DATABASE SHOPPING;
USE SHOPPING;

CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATETIME,
    TotalAmount DECIMAL(15, 4) NOT NULL CHECK (TotalAmount >= 0),
    CustomerID INT NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES CUSTOMERS(CustomerID)
);

-- NOT NULL cho CustomerID để đơn hàng bắt buộc phải có chủ
-- FOREIGN KEY để đảm bảo khách hàng đó phải tồn tại thật trong bảng CUSTOMERS
-- CHECK để tiền không bị âm