
  --Assignment: 6.3 Performance Analysis
  --Database: AdventureWorks
  --Purpose: Demonstrate execution plans, missing index recommendations,
  --index creation, and before/after performance comparison on two tables.

USE AdventureWorks2022;
GO

SET STATISTICS TIME, IO ON;
GO


-- QUERY 1: Person.Person (Filter on character column: FirstName)

-- 1. Run with Actual Execution Plan (Ctrl+M) BEFORE creating index.
--    Record Estimated Subtree Cost and execution time.
SELECT
    BusinessEntityID,
    PersonType,
    Title,
    FirstName,
    MiddleName,
    LastName
FROM Person.Person
WHERE FirstName = N'Kendall';
GO

-- 2. Create recommended nonclustered index (replace name/columns with SSMS suggestion)
CREATE NONCLUSTERED INDEX IX_Person_Person_FirstName
ON Person.Person (FirstName)
INCLUDE (PersonType, Title, MiddleName, LastName);
GO

-- 3. Re-run query AFTER creating index and compare subtree cost & runtime.
SELECT
    BusinessEntityID,
    PersonType,
    Title,
    FirstName,
    MiddleName,
    LastName
FROM Person.Person
WHERE FirstName = N'Kendall';
GO



-- QUERY 2: Person.Address (Filter on character column: City)

-- 1. Run with Actual Execution Plan (Ctrl+M) BEFORE creating index.
--    Record Estimated Subtree Cost and execution time.
SELECT
    AddressID,
    AddressLine1,
    City,
    StateProvinceID,
    PostalCode
FROM Person.Address
WHERE City = N'Bothell';
GO

-- 2. Create recommended nonclustered index (replace name/columns with SSMS suggestion)
CREATE NONCLUSTERED INDEX IX_Person_Address_City
ON Person.Address (City)
INCLUDE (AddressLine1, StateProvinceID, PostalCode);
GO

-- 3. Re-run query AFTER creating index and compare subtree cost & runtime.
SELECT
    AddressID,
    AddressLine1,
    City,
    StateProvinceID,
    PostalCode
FROM Person.Address
WHERE City = N'Bothell';
GO

SET STATISTICS TIME, IO OFF;
GO