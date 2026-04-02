--USANDO LA BASE DE DATOS STAGE_NORTHWND
USE Stage_Northwing
GO

--VALIDANDO SI EXISTE LA TABLA Stage_Empleado
IF EXISTS(SELECT NAME FROM SYS.tables WHERE NAME='Stage_Empleado')
BEGIN
    DROP TABLE Stage_Empleado
END
GO

--CREANDO LA TABLA [Stage_Empleado]
CREATE TABLE [dbo].[Stage_Empleado](
    [Empleado_Codigo] [int] NOT NULL,
    [Empleado_Apellido] [varchar](40) NOT NULL,
    [Empleado_Nombre] [varchar](20) NULL,
    [Empleado_NombreCompleto] [varchar](70) NOT NULL,
    [Empleado_Direccion] [varchar](120) NULL,
    [Empleado_Ciudad] [varchar](15) NULL,
    [Empleado_Region] [varchar](15) NULL,
    [Empleado_Pais] [varchar](15) NULL,
    [Empleado_Postal] [varchar](10) NULL,
    [ETLLoad] [datetime] NULL,
    [ETLExecution] [int] NULL
)
GO

--- Consulta origen de datos --- 


SELECT EmployeeID,
		CAST (LastName AS VARCHAR(40)) AS [LastName],
		CAST (FirstName AS VARCHAR(40)) AS [FirstName],
		CONCAT(CAST(FirstName AS VARCHAR(20)),' ', CAST (LastName AS VARCHAR(40))) AS [FullName],
		CAST ([Address] AS VARCHAR(120)) AS [Address],
		CAST ([City] AS VARCHAR(15)) AS [City],
		ISNULL(CAST([Region] AS VARCHAR(15)), 'SR') AS [Region],
		CAST ([Country] AS VARCHAR(15)) AS [Country],
		CAST ([PostalCode] AS VARCHAR(40)) AS [PostalCode]
FROM [Load_Northwing].[dbo]. Employees;


--- 
Insert INTO ETLExecution (UserName,MachineName,PackageName,ETLLoad)
VALUES (?,?,?, GETDATE())

--- Obteniedo el ultimo valor del Metadata ---
Select TOP(1) ID
FROM ETLExecution
Where PackageName = ?

--- Obtener el maximo etlexecution de la tabla load_northwind.dbo.employee
SELECT MAX(ETLExecution) FROM Load_Northwing.dbo.Employees

--- Actualisar cantidad de filas en metadata
UPDATE ETLExecution 
SET ETLCountRowus = ?
WHERE ID = ?

Select * from Stage_Northwing.[dbo].[Stage_Empleado]

Truncate table Stage_Empleado

truncate table [Load_Northwing].[dbo].[Employees]
truncate table [Stage_Northwing].[dbo].[Stage_Empleado]
truncate table [NORTHWING_METADATA].[dbo].[ETLExecution]