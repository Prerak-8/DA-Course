IF DB_ID(N'DataDigger') IS NULL
 CREATE DATABASE DataDigger;
GO
USE DataDigger;
GO
DROP TABLE IF EXISTS dbo.OrderDetails;
DROP TABLE IF EXISTS dbo.Orders;
DROP TABLE IF EXISTS dbo.Products;
DROP TABLE IF EXISTS dbo.Customers;
GO
CREATE TABLE dbo.Customers (
 CustomerID INT IDENTITY(1,1) PRIMARY KEY,
 Name VARCHAR(100) NOT NULL,
 Email VARCHAR(150) NOT NULL UNIQUE,
 Address VARCHAR(255)
);
CREATE TABLE dbo.Products (
 ProductID INT IDENTITY(1,1) PRIMARY KEY,
 ProductName VARCHAR(150) NOT NULL,
 Price DECIMAL(10,2) NOT NULL,
 Stock INT DEFAULT 0
);
GO
CREATE TABLE dbo.Orders (
 OrderID INT IDENTITY(1,1) PRIMARY KEY,
 CustomerID INT NOT NULL,
 OrderDate DATE NOT NULL,
 TotalAmount DECIMAL(10,2) NOT NULL,
 FOREIGN KEY (CustomerID) REFERENCES dbo.Customers(CustomerID)
 ON DELETE CASCADE ON UPDATE CASCADE
);
CREATE TABLE dbo.OrderDetails (
 OrderDetailID INT IDENTITY(1,1) PRIMARY KEY,
 OrderID INT NOT NULL,
 ProductID INT NOT NULL,
 Quantity INT NOT NULL,
 SubTotal DECIMAL(10,2) NOT NULL,
 FOREIGN KEY (OrderID) REFERENCES dbo.Orders(OrderID)
 ON DELETE CASCADE ON UPDATE CASCADE,
 FOREIGN KEY (ProductID) REFERENCES dbo.Products(ProductID)
 ON DELETE CASCADE ON UPDATE CASCADE
);
GO
INSERT INTO dbo.Customers (Name, Email, Address) VALUES
('Alice Johnson','alice.johnson@email.com','123 Maple Street, Mumbai, MH 400001'),
('Bob Smith','bob.smith@email.com','456 Oak Avenue, Delhi, DL 110001'),
('Charlie Brown','charlie.brown@email.com','789 Pine Road, Bangalore, KA 560001'),
('Diana Prince','diana.prince@email.com','321 Cedar Lane, Chennai, TN 600001'),
('Ethan Hunt','ethan.hunt@email.com','654 Birch Drive, Kolkata, WB 700001');
GO
INSERT INTO dbo.Products (ProductName, Price, Stock) VALUES
('Wireless Mouse',799,50), ('Mechanical Keyboard',2499,30),
('USB-C Hub',1299,0), ('Laptop Stand',899,75), ('Webcam HD',1899,20);
GO
INSERT INTO dbo.Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, DATEADD(DAY,-5, CAST(GETDATE() AS DATE)), 799),
(2, DATEADD(DAY,-15, CAST(GETDATE() AS DATE)), 2499),
(3, DATEADD(DAY,-25, CAST(GETDATE() AS DATE)), 2497),
(1, DATEADD(DAY,-40, CAST(GETDATE() AS DATE)), 899),
(4, DATEADD(DAY,-10, CAST(GETDATE() AS DATE)), 1899);
GO
INSERT INTO dbo.OrderDetails (OrderID, ProductID, Quantity, SubTotal) VALUES
(1,1,1,799), (2,2,1,2499), (3,1,2,1598), (3,4,1,899), (5,5,1,1899);
GO
