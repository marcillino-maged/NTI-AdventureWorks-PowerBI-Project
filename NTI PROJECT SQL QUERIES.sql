create view [dbo].[viw_dim|product]
as 
select  p.ProductID ,p.ProductNumber, p.[name] [ProductName] 
        , p.Color , p.ReorderPoint , p.StandardCost 
		, p.ListPrice , p.Weight , p.ProductLine 
		, p.Class , p.Style , p.ProductSubcategoryID 
		, PSC.ProductCategoryId ,psc.[Name] [subcategoryname]
        , pc.[Name]  [categoryname]       
from Production.Product p with (nolock)
left join Production.ProductSubcategory psc with (nolock)
on p.ProductSubcategoryID = psc.ProductSubcategoryID
left join Production.ProductCategory pc with (nolock)
on psc.ProductCategoryID = pc.ProductCategoryID 
go
---------------------------------------------------------------------------------------------------------------------------------------------------------------


create view [dbo].[vw_dim|Shipmethod] 
as 
select shipmethodid , [Name] [shipmethod]
from purchasing.shipmethod with (NOLOCK)
GO

----------------------------------------------------------------------------------------------------------------------------------------------------------------


create view [dbo].[vw_dim|territory]
as
select TerritoryID ,[Name] [territoryName] 
       , CountryRegionCode
	   , [Group] 
from Sales.SalesTerritory with (NOLOCK) 

-----------------------------------------------------------------------------------------------------------------------------------------------------------------

create view [dbo].[vw_DIM|salesperson]
as
select [BusinessEntityID] [salesPersonID] 
       , Title
	   , FirstName
	   , MiddleName
	   , LastName
	   ,JobTitle
	   , City
	   , CountryRegionName 
	   ,TerritoryName 
	   ,TerritoryGroup
from sales.vSalesPerson 

------------------------------------------------------------------------------------------------------------------------------------------------------------------

CREATE VIEW [dbo].[vw_Fact_OrderDetails]
AS
SELECT 
    SOD.[SalesOrderID], 
    SOD.[SalesOrderDetailID], 
    SOD.[OrderQty], 
    SOD.[ProductID], 
    SOD.[UnitPrice], 
    SOD.[LineTotal], 
    SOH.[OrderDate], 
    SOH.[DueDate], 
    SOH.[ShipDate], 
    SOH.[Status] AS [StatusID], 
    SOH.[OnlineOrderFlag], 
    SOH.[SalesPersonID], 
    SOH.[TerritoryID], 
    SOH.[ShipMethodID], 
    (SOD.[LineTotal] / SOH.[SubTotal]) * SOH.[TaxAmt] AS [Taxamt], 
    (SOD.[LineTotal] / SOH.[SubTotal]) * SOH.[Freight] AS [Pro_Rated_Freight], 
    (SOD.[LineTotal] / SOH.[SubTotal]) * SOH.[TotalDue] AS [Total_Due], 
    SOH.[Freight] AS [Total_Freight], 
    SOH.[TotalDue]
FROM [Sales].[SalesOrderDetail] AS SOD WITH(NOLOCK)
LEFT JOIN [Sales].[SalesOrderHeader] AS SOH WITH(NOLOCK) 
    ON SOD.SalesOrderID = SOH.SalesOrderID
GO


---------------------------------------------------------------------------------------------------------------------------------------

create view [dbo].[vw_Dim|Status]
as
with CTE 
as
(
select 1 [Statusid],[dbo].[ufngetsalesorderstatustext](1) [StatusName]
union all 
select  [Statusid] + 1,[dbo].[ufngetsalesorderstatustext]([statusId]+1) [StatusName]
from CTE
where [statusID]<=6
)
select [statusId], [StatusName]
 from CTE 
 go
 ----------------------------------------------------------------------------------------------------------------
