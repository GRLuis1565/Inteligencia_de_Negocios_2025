/* ====================================================================
Datamart de ventas (Nortwing) - DDL Inicio de Base de datos 
Databases: Datamart_Northwing, Nortwing_Metadata,
            Stage_Northwing, Load_Northwing
            Autor: Luis Gabriel 
==================================================================== */

Use master 
GO

-- 1 Creacion de la base de datos 

IF DB_ID('Datamart_Northwing') IS NULL
BEGIN
    CREATE DATABASE Northwing_Metadata;
END
GO

IF DB_ID('Northwing_Metadata') IS NULL
BEGIN
    CREATE DATABASE Northwing_Metadata;
END
GO

IF DB_ID('Stage_Northwing') IS NULL
BEGIN
    CREATE DATABASE Northwing_Metadata;
END
GO

IF DB_ID('Load_Northwing') IS NULL
BEGIN
    CREATE DATABASE Northwing_Metadata;
END
GO
