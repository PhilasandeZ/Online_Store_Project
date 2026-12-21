-----Show all orders with customer names (Inner Join).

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



------Show all customers, including those with no orders (Left Join).

USE Online_Store_DB;
GO

SELECT
c.CustomerName,
o.OrderID
FROM silver.customers c
LEFT JOIN silver.orders o
ON c.CustomerID = o.CustomerID;


-----Show all orders even if customers details are missing


USE Online_Store_DB;
GO

SELECT
c.CustomerName,
o.OrderID
FROM silver.customers c
RIGHT JOIN silver.orders o
ON c.CustomerID = o.CustomerID;


------- USE FULL OUTER JOIN
USE Online_Store_DB;
GO

SELECT
c.CustomerName,
o.OrderID
FROM silver.customers c
FULL OUTER JOIN silver.orders o
ON c.CustomerID = o.CustomerID;


--------Calculate total amount spent by each customer
USE Online_Store_DB;
GO

SELECT 
c.CustomerName,
SUM(p.Price * od.Quantity) AS TotalSpent

FROM silver.customers c
JOIN silver.orders o
ON c.CustomerID = O.CustomerID
JOIN silver.order_details od
ON o.OrderID = od.OrderID
JOIN silver.products p
ON od.ProductID = p.ProductID
GROUP BY c.CustomerName;


-----Find the most expensive product ordered.

USE Online_Store_DB;
GO

SELECT TOP 1
p.ProductName,
p.Price

FROM silver.products p
INNER JOIN silver.order_details od
ON p.ProductID = od.ProductID
ORDER BY p.Price DESC;


--------Find Two Cheapest product ordered.

USE Online_Store_DB;
GO

SELECT TOP 2
p.ProductName,
p.Price

FROM silver.products p
INNER JOIN silver.order_details od
ON p.ProductID = od.ProductID
ORDER BY p.Price ASC;


----------Find Customer who spent more than R10 000.

USE Online_Store_DB;
GO

SELECT 
c.CustomerName,
SUM(p.Price * od.Quantity) AS Totalspent

FROM silver.customers c
INNER JOIN silver.orders o
ON c.CustomerID = o.CustomerID
INNER JOIN silver.order_details od
ON od.OrderID = o.OrderID
INNER JOIN silver.products p
ON od.ProductID = p.ProductID
GROUP BY c.CustomerID, c.CustomerName
HAVING SUM(p.Price * od.Quantity) > 10000;


