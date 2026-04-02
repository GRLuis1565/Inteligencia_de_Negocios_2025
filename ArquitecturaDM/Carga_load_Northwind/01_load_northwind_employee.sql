--- Crear la tabla employyes ---

CREATE TABLE [dbo].[Employees](
	[EmployeeID] [int] NOT NULL,
	[LastName] [nvarchar](20) NOT NULL,
	[FirstName] [nvarchar](10) NOT NULL,
	[Title] [nvarchar](30) NULL,
	[TitleOfCourtesy] [nvarchar](25) NULL,
	[BirthDate] [datetime] NULL,
	[HireDate] [datetime] NULL,
	[Address] [nvarchar](60) NULL,
	[City] [nvarchar](15) NULL,
	[Region] [nvarchar](15) NULL,
	[PostalCode] [nvarchar](10) NULL,
	[Country] [nvarchar](15) NULL,
	[HomePhone] [nvarchar](24) NULL,
	[Extension] [nvarchar](4) NULL,
	[Photo] [image] NULL,
	[Notes] [ntext] NULL,
	[ReportsTo] [int] NULL,
	[PhotoPath] [nvarchar](255) NULL,
	[ETLLoad] datetime,
	[ETLExecution] int)
GO

Drop Table Employees

Truncate table Employees

--- Consultar la tabla Employee ----

select * from Employees

--- Consultar la tabla ETLExecution 
Select * From Northwing_Metadata.dbo.ETLExecution

--- Insertar registros en la tabla ETLExecution 
Insert into ETLExecution(UserName, MachineName, PackageName, ETLLoad)
Values (?,?,? GETDATE())

Select * from NORTHWING_METADATA.dbo.ETLExecution
Select * from Load_Northwing.dbo.Employees
-------------------------------------------------------------
Truncate Table NORTHWING_METADATA.dbo.ETLExecution
Truncate table Load_Northwing.dbo.Employees



--- ACTUALISAR la tabla etlexecution
--- Para insertar la cantidad de filas 

UPDATE ETLExecution
SET ETLCountRowus = ?
WHERE Id = ?