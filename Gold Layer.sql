-----Show all orders with customer names.

USE Online_Store_DB;
GO

SELECT
o.OrderID,
c.CustomerName,
o.OrderDate
FROM silver.orders o
INNER JOIN silver.customers c
ON o.CustomerID = c.CustomerID;
GO


