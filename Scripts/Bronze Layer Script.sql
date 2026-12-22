------Creating a Database for the online store

CREATE DATABASE Online_Store_DB;
GO


------- Creating a schemas

USE Online_Store_DB;
GO

CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

create schema gold;
GO

-------CHECKING SCHEMAS I have.

SELECT name
FROM Online_Store_DB.sys.schemas;
GO

-----TABLES (csv files) ADDED Tables check

SELECT name
FROM Online_Store_DB.sys.tables
GO


---------------------------------------------------------------------------------
---------------------------------------------------------------------------------

--------------------------------SILVER LAYER-------------------------------------
-------------------------------Data Cleaning-------------------------------------
---------------------------------------------------------------------------------
---------------------------------------------------------------------------------
----1. DELETE BLANK ROWS

USE Online_Store_DB;
GO

---customers

DECLARE @sql NVARCHAR(MAX) =
'DELETE FROM silver.customers WHERE ' +
(SELECT STRING_AGG(
    'NULLIF(LTRIM(RTRIM(CAST(' + QUOTENAME(name) + ' AS NVARCHAR(MAX)))), '''') IS NULL',
    ' AND ')
 FROM sys.columns
 WHERE object_id = OBJECT_ID('silver.customers'));

EXEC sp_executesql @sql;

----categories
DECLARE @sql NVARCHAR(MAX) =
'DELETE FROM silver.categories WHERE ' +
(SELECT STRING_AGG(
    'NULLIF(LTRIM(RTRIM(CAST(' + QUOTENAME(name) + ' AS NVARCHAR(MAX)))), '''') IS NULL',
    ' AND ')
 FROM sys.columns
 WHERE object_id = OBJECT_ID('silver.categories'));

EXEC sp_executesql @sql;


-----products

DECLARE @sql NVARCHAR(MAX) =
'DELETE FROM silver.products WHERE ' +
(SELECT STRING_AGG(
    'NULLIF(LTRIM(RTRIM(CAST(' + QUOTENAME(name) + ' AS NVARCHAR(MAX)))), '''') IS NULL',
    ' AND ')
 FROM sys.columns
 WHERE object_id = OBJECT_ID('silver.products'));

EXEC sp_executesql @sql;


----orders

DECLARE @sql NVARCHAR(MAX) =
'DELETE FROM silver.orders WHERE ' +
(SELECT STRING_AGG(
    'NULLIF(LTRIM(RTRIM(CAST(' + QUOTENAME(name) + ' AS NVARCHAR(MAX)))), '''') IS NULL',
    ' AND ')
 FROM sys.columns
 WHERE object_id = OBJECT_ID('silver.orders'));

EXEC sp_executesql @sql;








