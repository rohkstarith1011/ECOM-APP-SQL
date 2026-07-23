create database onlineecomapp;
use onlineecomapp;
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(30),
    Membership VARCHAR(20)
);


CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(30),
    Price DECIMAL(10,2)
);



CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    ProductID INT,
    Quantity INT,
    OrderDate DATE
);

INSERT INTO Customers VALUES
(1,'Amit','Bangalore','Gold'),
(2,'Priya','Mysore','Silver'),
(3,'Rahul','Hyderabad','Gold'),
(4,'Sneha','Chennai','Silver'),
(5,'Arjun','Bangalore','Platinum'),
(6,'Meera','Pune','Gold');
INSERT INTO Products VALUES
(101,'Laptop','Electronics',65000),
(102,'Phone','Electronics',35000),
(103,'Shoes','Fashion',4500),
(104,'Watch','Accessories',7000),
(105,'Tablet','Electronics',25000),
(106,'Headphones','Accessories',3000);

INSERT INTO Orders VALUES
(1001,1,101,1,'2025-01-10'),
(1002,2,103,2,'2025-01-12'),
(1003,3,102,1,'2025-01-15'),
(1004,1,104,3,'2025-01-18'),
(1005,5,101,2,'2025-01-20'),
(1006,6,105,1,'2025-01-25'),
(1007,4,106,4,'2025-01-28'),
(1008,5,102,1,'2025-02-02');
