SELECT * FROM [Load_Northwing].[dbo].[Customers]
WHERE [CustomerID] = 'GIT'

SELECT * FROM [Load_Northwing].[dbo].[Orders]
WHERE [CustomerID] = 'GIT'

SELECT * FROM [Load_Northwing].[dbo].[Order Details]
WHERE [OrderID] = '11083'

SELECT * FROM [Load_Northwing].[dbo].[Order Details]
WHERE [OrderID] = '11084'
--------------------------------------------------------------

SELECT * FROM [Stage_Northwing].[dbo].[Stage_Cliente]
WHERE [Cliente_Codigo] = 'GIT'

SELECT * FROM [Stage_Northwing].[dbo].[Stage_Ventas]
WHERE [Cliente_Codigo] = 'GIT'
----------------------------------------------------------------

SELECT * FROM [Datamart_Northwing].[dbo].[dim_customer]
WHERE [customerid_nk] = 'GIT'

SELECT * FROM [Datamart_Northwing].[dbo].[fact_sales]
WHERE order_number = 11083

SELECT * FROM [Datamart_Northwing].[dbo].[fact_sales]
WHERE order_number = 11084

SELECT * FROM [Datamart_Northwing].[dbo].[fact_sales]
WHERE order_number in (11084, 11083)

SELECT * FROM [Datamart_Northwing].[dbo].[fact_sales]
WHERE [customer_key] = 4009

------------------------------------------------------------------

TRUNCATE TABLE [Load_Northwing].[dbo].[Customers]

TRUNCATE TABLE [Load_Northwing].[dbo].[Orders]

TRUNCATE TABLE [Load_Northwing].[dbo].[Order Details]
-------------------------------------------------------------------

TRUNCATE TABLE [Stage_Northwing].[dbo].[Stage_Cliente]

TRUNCATE TABLE [Stage_Northwing].[dbo].[Stage_Ventas]
------------------------------------------------------------------------

DELETE [Datamart_Northwing].[dbo].[dim_customer]

DELETE [Datamart_Northwing].[dbo].[fact_sales]



SELECT SUM (extended_amount) FROM [Datamart_Northwing].[dbo].[fact_sales]
WHERE order_number in (11084, 11083) 