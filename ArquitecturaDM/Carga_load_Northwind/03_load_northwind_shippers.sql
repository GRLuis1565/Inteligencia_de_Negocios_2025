--- Crear la tabla Shippers

CREATE TABLE [dbo].[Shippers](
	[ShipperID] [int] NOT NULL,
	[CompanyName] [nvarchar](40) NOT NULL,
	[Phone] [nvarchar](24) NULL,
	[ETLLoad] datetime,
	[ETLExecution] int)
GO

--- Insertar registros en la tabla ETLExecution 
Insert into ETLExecution(UserName, MachineName, PackageName, ETLLoad)
Values (?,?,?,GETDATE());

--- Seleccionar el ultimo ID
SELECT TOP 1 ID FROM ETLExecution
WHERE PackageName = ?
ORDER BY ID DESC

UPDATE ETLExecution
SET ETLCountRowus = ?
WHERE Id = ?