UPDATE dbo.OrderDetails SET Quantity = 2, SubTotal = 3798 WHERE OrderDetailID = 5;
GO
DELETE FROM dbo.OrderDetails WHERE OrderDetailID = 2;
GO
SELECT c.Name, COUNT(o.OrderID) AS Orders
FROM dbo.Customers c
LEFT JOIN dbo.Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.Name;
GO