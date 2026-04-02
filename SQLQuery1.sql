SELECT * FROM Stage_Northwing.dbo.Stage_Cliente
SELECT * FROM Stage_Northwing.[dbo].[Stage_Ventas]
--------------------------------------------------------
SELECT * FROM [Load_Northwing].[dbo].[Customers]
SELECT * FROM [Load_Northwing].[dbo].[Orders]
---------------------------------------------------------
SELECT * FROM [Datamart_Northwing].[dbo].[fact_sales]
-------------------------------------------------------
SELECT * from Datamart_Northwing.dbo.dim_customer
where customerid_nk = 'clien'

SELECT * from Datamart_Northwing.dbo.fact_sales
where customer_key = 2102

SELECT * FROM Datamart_Northwing.dbo.fact_sales
WHERE order_number in ('11080', '11081' )





-----------------------------------------------------
DELETE Datamart_Northwing.dbo.fact_sales
-------------------------------------------------------
TRUNCATE TABLE Stage_Northwing.dbo.Stage_Cliente
TRUNCATE TABLE Stage_Northwing.[dbo].[Stage_Ventas]

TRUNCATE TABLE [Load_Northwing].[dbo].[Customers]
TRUNCATE TABLE [Load_Northwing].[dbo].[Orders]
TRUNCATE TABLE [Load_Northwing].[dbo].[Order Details]

