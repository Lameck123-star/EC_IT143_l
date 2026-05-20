
/*
    IT143
    Week 3.4 AdventureWorks – Create Answers
    Student: Adonyo Lameck
    Estimated Runtime: 2–3 minutes

    Description:
    This script answers eight AdventureWorks questions
    using SQL joins, aggregates, and metadata queries.
*/

USE AdventureWorks2022;
GO

------------------------------------------------------------
-- Question 1
-- Author: Emmanuel Alpha Obeng
-- Question:
-- Which customers have placed orders in the database?
------------------------------------------------------------

SELECT
    c.CustomerID,
    p.FirstName,
    p.LastName,
    soh.SalesOrderID
FROM Sales.Customer c
INNER JOIN Person.Person p
    ON c.PersonID = p.BusinessEntityID
INNER JOIN Sales.SalesOrderHeader soh
    ON c.CustomerID = soh.CustomerID
ORDER BY p.LastName;

------------------------------------------------------------
-- Question 2
-- Author: Mitchell Reid
-- Question:
-- Show all products and their list prices.
------------------------------------------------------------

SELECT
    ProductID,
    Name,
    ListPrice
FROM Production.Product
ORDER BY ListPrice DESC;

------------------------------------------------------------
-- Question 3
-- Author: Lawson Mumbamarwo
-- Question:
-- Which employees belong to each department?
------------------------------------------------------------

SELECT
    p.FirstName,
    p.LastName,
    d.Name AS DepartmentName
FROM HumanResources.EmployeeDepartmentHistory edh
INNER JOIN HumanResources.Department d
    ON edh.DepartmentID = d.DepartmentID
INNER JOIN HumanResources.Employee e
    ON edh.BusinessEntityID = e.BusinessEntityID
INNER JOIN Person.Person p
    ON e.BusinessEntityID = p.BusinessEntityID
WHERE edh.EndDate IS NULL
ORDER BY DepartmentName;

------------------------------------------------------------
-- Question 4
-- Author: Roland Archibong
-- Question:
-- What are the top 10 most expensive products?
------------------------------------------------------------

SELECT TOP 10
    Name,
    ListPrice
FROM Production.Product
ORDER BY ListPrice DESC;

------------------------------------------------------------
-- Question 5
-- Author: Chance Maurice NIYONZIMA
-- Question:
-- What is the total sales amount by territory?
------------------------------------------------------------

SELECT
    st.Name AS Territory,
    SUM(soh.TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader soh
INNER JOIN Sales.SalesTerritory st
    ON soh.TerritoryID = st.TerritoryID
GROUP BY st.Name
ORDER BY TotalSales DESC;

------------------------------------------------------------
-- Question 6
-- Author: Adonyo Lameck
-- Question:
-- Which products were ordered the most?
------------------------------------------------------------

SELECT TOP 10
    p.Name,
    SUM(sod.OrderQty) AS TotalOrdered
FROM Sales.SalesOrderDetail sod
INNER JOIN Production.Product p
    ON sod.ProductID = p.ProductID
GROUP BY p.Name
ORDER BY TotalOrdered DESC;

------------------------------------------------------------
-- Question 7
-- Author: Felipe Camargo
-- Question:
-- Show all tables in the AdventureWorks database.
------------------------------------------------------------

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

------------------------------------------------------------
-- Question 8
-- Author: Prince Agyei
-- Question:
-- Show all columns from the Product table.
------------------------------------------------------------

SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Product'
ORDER BY ORDINAL_POSITION;

GO
