--- DimProducto ---
SELECT [Producto_Codigo]
      ,CAST([Producto_Nombre] as nvarchar(40)) AS [Producto_Nombre]
      ,CAST([CategoriaProducto_Codigo] AS nvarchar (15)) AS [Categoria_nombre]
      ,CAST([ProveedorNombre] AS nvarchar (40)) AS [ProveedorNombre]
      ,[ETLLoad]
      ,[ETLExecution]
  FROM [Stage_Northwing].[dbo].[Stage_Producto]

  INSERT INTO ETLExecution(UserName, MachineName, PackageName, ETLLoad) VALUES(?,?,?,GETDATE())

  --Insertar registros en la tabla [STAGE_NORTHWND].[dbo].[Dim_Producto_Mod]
INSERT INTO [STAGE_NORTHWIND].[dbo].[Dim_Producto_Mod]
([Producto_Codigo], [Producto_Nombre], [Producto_Nombre_Categoria], [ProveedorNombre], [ETLLoad])
VALUES
(?, ?, ?, ?, GETDATE())