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