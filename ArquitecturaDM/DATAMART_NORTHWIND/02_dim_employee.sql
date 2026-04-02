select se.Empleado_Codigo,
CAST(Empleado_NombreCompleto AS NVARCHAR(61)) AS Empleado_NombreCompleto,
CAST(se.Empleado_Region AS NVARCHAR(15)) AS Empleado_Region, 
CAST(se.Empleado_Ciudad AS nvarchar(15)) AS Empleado_Cuidad,
CAST(se.Empleado_Pais AS nvarchar(15)) AS Empleado_Pais
FROM[Stage_Northwing].[dbo].[Stage_Empleado] AS se;

INSERT INTO [Stage_Northwing].[dbo].[Dim_Empleado_Mod]
([Empleado_Codigo], [Empleado_NombreCompleto], [Empleado_Ciudad], [Empleado_Region], [Empleado_Pais], [ETLLoad])
VALUES
(?, ?, ?, ?, ?, GETDATE())


UPDATE [DATAMART_NORTHWIND].[dbo].[Dim_Employee]
SET [DATAMART_NORTHWIND].[dbo].[Dim_Employee].full_name = S.Empleado_NombreCompleto,
	[DATAMART_NORTHWiND].[dbo].[Dim_Employee].region = S.Empleado_Region,
	[DATAMART_NORTHWiND].[dbo].[Dim_Employee].city = S.Empleado_Ciudad,
	[DATAMART_NORTHWiND].[dbo].[Dim_Employee].country = S.Empleado_Pais
FROM [DATAMART_NORTHWiND].[dbo].[Dim_Employee]
JOIN
	[STAGE_NORTHWIND].[dbo].[Stage_Empleado] AS S
	ON [DATAMART_NORTHWIND].[dbo].[Dim_Employee].employee_key = S.Empleado_Codigo
WHERE [DATAMART_NORTHWIND].[dbo].[Dim_Employee].employeeid_nk = ?

DELETE FROM Datamart_Northwind.dbo.dim_product;
DBCC CHECKIDENT ('Datamart_Northwind.dbo.dim_product', RESEED, 0);

--Insertar registros en Northwnd_Metadata en la tabla ETLExecution
INSERT INTO ETLExecution(UserName, MachineName, PackageName, ETLLoad)
                VALUES(?,?,?,GETDATE())

--Obtener el �ltimo ID de la tabla ETLExecution
SELECT TOP(1) ID FROM ETLExecution
WHERE PackageName = ?
ORDER BY ID DESC

--Actualizar la tabla ETLExecution
UPDATE ETLExecution
SET [ETLCountNewRegister] = ?,
    [ETLCountModifiedRegister] = ?
WHERE ID = ?


--Actualizar la tabla ETLExecution
UPDATE ETLExecution
SET [ETLCountRowus]=([ETLCountNewRegister]+[ETLCountModifiedRegister])
WHERE ID = ?