```sql 
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'miniBD' )
BEGIN 
	CREATE DATABASE miniBD
	COLLATE Latin1_General_100_CI_AS_SC_UTF8;
END
GO

--- Creacion de tablas ---
IF OBJECT_ID('clientes', 'u') IS NOT NULL DROP TABLE clientes;
CREATE TABLE clientes(
 idcliente int not null,
 nombre nvarchar(100),
 edad int,
 ciudad nvarchar(100),
 CONSTRAINT pk_clientes
 PRIMARY KEY (idcliente));
 GO

 IF OBJECT_ID('productos', 'u') IS NOT NULL DROP TABLE productos;
 CREATE TABLE productos(
  Idproducto int primary key,
  NombreProducto NVARCHAR(200),
  Categoria NVARCHAR(200),
  Precio DECIMAL(12,2))
  GO

  --- INSERCION DE REGISTROS EN LAS TABLAS ---
  USE  miniBD
  INSERT INTO clientes 
  VALUES (1, 'Ana Torres', 25, 'CDMX');

  INSERT INTO clientes (idcliente, nombre, edad, ciudad)
  VALUES(2, 'Luis Perez', 34, 'Guadalajara');

  INSERT INTO clientes (idcliente, edad, nombre, ciudad)
  VALUES (3, 29, 'soy la vaca', null);

  INSERT INTO clientes (idcliente, nombre, edad)
  VALUES (4, 'Natacha', 41);

  INSERT INTO clientes (idcliente, nombre, edad, ciudad)
  VALUES (5, 'Sofia Lopez', 19, 'Chapulhuacan'),
		 (6, 'Laura', 38, NULL),
		 (7, 'Victor Calderon', 25, 'Noxtongo')
GO

CREATE OR ALTER PROCEDURE sp_add_customer 
@Id INT, @Nombre NVARCHAR(100), @edad INT, @ciudad NVARCHAR(100)
AS
BEGIN
	INSERT INTO clientes (idcliente, nombre, edad, ciudad)
	VALUES (@Id, @Nombre, @edad, @ciudad)
END;
GO

EXEC sp_add_customer 8, 'Carlos Ruiz', 41, 'Monterrey'
EXEC sp_add_customer 9, 'Pepe Tacos', 31, 'Oyo de Mexico'

select * from clientes

select count(*) as [Numero de Clientes]
FROM clientes

-- Mostrar toods los clientes ordenados por edad de menor a mayor 
SELECT UPPER (Nombre) AS [Cliente], edad, UPPER (ciudad) as [Ciudad]
FROM clientes
ORDER BY edad DESC;

SELECT UPPER (Nombre) AS [Cliente], edad, UPPER (ciudad) as [Ciudad]
FROM clientes
WHERE ciudad = 'Guadalajara'

SELECT UPPER (Nombre) AS [Cliente], edad, UPPER (ciudad) as [Ciudad]
FROM clientes
WHERE edad >= 30;

SELECT UPPER (Nombre) AS [Cliente], edad, UPPER (ciudad) as [Ciudad]
FROM clientes
WHERE ciudad is null

SELECT UPPER (Nombre) AS [Cliente], edad, 
ISNULL (UPPER(ciudad), 'DESCONOCIDO') as [Ciudad]
FROM clientes

SELECT UPPER (Nombre) AS [Cliente], edad, 
ISNULL (UPPER(ciudad), 'DESCONOCIDO') as [Ciudad]
FROM clientes
WHERE edad between 20 and 35 and ciudad in ('Guadalajara', 'Noxtongo')

--- ACTUALISACION DE DATOS ---

UPDATE clientes
	SET ciudad = 'Xochitlan' 
	WHERE idcliente = 5

UPDATE clientes
	SET ciudad = 'Sin ciudad' 
	WHERE ciudad is null

UPDATE clientes
	SET edad = 30 
	WHERE idcliente between 3 and 6 

UPDATE clientes
	SET ciudad = 'Metropilitana' 
	WHERE ciudad in('CDMX', 'Guadalajara', 'Noxtongo')

UPDATE clientes
	SET nombre = 'Juana', 
	edad = 27, 
	ciudad = 'Ciudad gotica'
	WHERE idcliente = 2

UPDATE clientes
	SET nombre = 'Cliente premium' 
	WHERE nombre like 'A%'

UPDATE clientes
	SET nombre = 'silver' 
	WHERE nombre like '%er%'

UPDATE clientes
	SET edad = (edad * 2)
	WHERE edad >= 30 and ciudad = 'Metropoli'

---eliminar datos---
delete from clientes
where edad BETWEEN 25 AND 30;

delete from clientes
where nombre like '%r'

TRUNCATE TABLE clientes

--- Store procedure ---

CREATE OR ALTER PROCEDURE sp_update_customers
@id int, @nombre nvarchar(100),
@edad int, @ciudad nvarchar(100)
AS
BEGIN
	UPDATE clientes
	SET nombre = @nombre,
		edad = @edad,
		ciudad = @ciudad
	WHERE idcliente = @id
END 

EXEC sp_update_customers 7, 'Benito', 24, 'Lima'

EXECUTE sp_update_customers 
@ciudad = 'Martinez',
@edad = 56,
@id = 3,
@nombre = 'torombolo'

--- Ejerccio completo donde se pueda insertar datos en una tabla principal (encabezado)
--- y una tabla detalle utilizando un sp

CREATE TABLE ventas (
	IDVenta int IDENTITY (1,1) PRIMARY KEY, 
	FechaVenta DATETIME NOT NULL DEFAULT GETDATE(),
	Cliente NVARCHAR (100) NOT NULL,
	Total DECIMAL (10,2) NULL
)

--- Tabla detalle ---
CREATE TABLE DetalleVenta(
 IdDetalle INT IDENTITY(1,1) PRIMARY KEY,
 IdVenta INT NOT NULL, 
 Producto NVARCHAR (100) NOT NULL, 
 Cantidad INT NOT NULL, 
 Precio DECIMAL (10,2) NOT NULL,
 CONSTRAINT pk_detalleVenta_venta
 FOREIGN KEY (IdVenta)
 REFERENCES Ventas(IdVenta)
);

--- crear un tipo de tabla(table type) este tipo de tabla servira como estructura 
--- para enviar los detalles al sp

CREATE TYPE TipoDetalleVenta AS TABLE(
 Producto NVARCHAR(100),
 Cantidad INT,
 Precio DECIMAL(10,2)
);
go
-- CREAR EL STORE PROCEDURE
-- EL SP INSERTARA EL ENCABEZADO Y LUEGO TODOS LOS DETALLES 
-- UTILIZANDO EL TIPO DE TABLA

CREATE OR ALTER PROCEDURE InsertarVentasConDetalle
  @Cliente nvarchar (100),
  @Detalles TipoDetalleVenta READONLY 
  AS
  BEGIN 
      SET NOCOUNT ON;

	  DECLARE @IdVenta INT;
	  BEGIN TRY 
	       BEGIN TRANSACTION;
		   
		   --INSERTAR EN LA TABLA PRINCIPAL
		   INSERT INTO ventas (Cliente)
		   VALUES(@Cliente);

		   --OBTENER EL ID RECIEN GENERADO 
		   SET @IdVenta = SCOPE_IDENTITY();

		   --INSERTAR LOS DETALLES (TABLA DETALLES)
		   INSERT INTO DetalleVenta(IdVenta, Producto, Cantidad, precio)
		   SELECT @IdVenta, Producto, Cantidad, Precio
		   FROM @Detalles;

		   --CALCULAR EL TOTAL DE VENTA
		   UPDATE Ventas
		   SET Total = (SELECT SUM(Cantidad * Precio) FROM @Detalles)
		   Where IdVenta = @IdVenta;

		   COMMIT TRANSACTION;

		END TRY
		BEGIN CATCH
		    ROLLBACK TRANSACTION;
			THROW;
		END CATCH;
		END;

--- Ejecutar el sp con datos de pruebas 
--- Declarar una variable tipo tabla 
DECLARE @MisDetalles AS TipoDetalleVenta

--- Insertar productps en el type Table 
INSERT INTO @MisDetalles (Producto, Cantidad, Precio)
VALUES
('Laptop', 1, 1500),
('Teclado', 2, 1500),
('Mause', 1, 1500),
('Pantalla', 5, 1500)

--- Ejecutar el sp
EXEC InsertarVentasConDetalle @Cliente='Uriel', @Detalles=@MisDetalles
GO
select * from 
select * from ventas;
select * from DetalleVenta;
```

-- Funciones integradas (Built-in functions)

| Función                               | Descripción                                      | Ejemplo                                            |
| ------------------------------------- | ------------------------------------------------ | -------------------------------------------------- |
| `LEN(cadena)`                         | Longitud del texto (sin contar espacios finales) | `LEN('SQL Server ') → 10`                          |
| `LTRIM(cadena)`                       | Elimina espacios a la izquierda                  | `'  Hola' → 'Hola'`                                |
| `RTRIM(cadena)`                       | Elimina espacios a la derecha                    | `'Hola  ' → 'Hola'`                                |
| `LOWER(cadena)`                       | Convierte a minúsculas                           | `'HOLA' → 'hola'`                                  |
| `UPPER(cadena)`                       | Convierte a mayúsculas                           | `'hola' → 'HOLA'`                                  |
| `SUBSTRING(cadena, inicio, longitud)` | Extrae una parte del texto                       | `SUBSTRING('SQLServer', 4, 6) → 'Server'`          |
| `LEFT(cadena, n)`                     | Devuelve los primeros *n* caracteres             | `LEFT('SQLServer', 3) → 'SQL'`                     |
| `RIGHT(cadena, n)`                    | Devuelve los últimos *n* caracteres              | `RIGHT('SQLServer', 6) → 'Server'`                 |
| `CHARINDEX(subcadena, cadena)`        | Devuelve la posición de una subcadena            | `CHARINDEX('S', 'SQL Server') → 1`                 |
| `REPLACE(cadena, buscar, reemplazo)`  | Reemplaza texto                                  | `REPLACE('SQL 2022', '2022', '2025') → 'SQL 2025'` |
| `REVERSE(cadena)`                     | Invierte el texto                                | `REVERSE('SQL') → 'LQS'`                           |
| `CONCAT(val1, val2, ...)`             | Une varios valores en una sola cadena            | `CONCAT('Cliente ', Nombre)`                       |
| `CONCAT_WS(sep, val1, val2, ...)`     | Une valores con un separador                     | `CONCAT_WS('-', 'MX', '001') → 'MX-001'`           |


```sql
-- Funciones de cadena
select 
Nombre as [Nombre Fuente],
ltrim(upper (Nombre)) as Mayusculas,
LOWER (Nombre) as Minuscula,
Len (Nombre) as Logitud,
SUBSTRING (Nombre, 1,3) as prefijo, 
ltrim(Nombre) as [Sin espacios izquierda],
concat (Nombre, '-', Edad) as [Nombre Edad],
UPPER(REPLACE(TRIM(Ciudad), 'chapulhuacan', 'chapu')) as [Cuidad normal]
from clientes;

select * from clientes

insert into clientes (IdCliente, Nombre, Edad, Ciudad)
values (8,'Luis Lopez', 32, 'Achichilco');

insert into clientes (IdCliente, Nombre, Edad, Ciudad)
values (9,'German Galindo', 32, 'Achichilco2');

insert into clientes (IdCliente, Nombre, Edad, Ciudad)
values (10, 'Jaen Porfirio', 19, 'Achichilco3');

insert into clientes (IdCliente, Nombre, Edad, Ciudad)
values (11, 'Roberto Estrada   ', 19, 'chapulhuacan');

--crear una tabla a partir de una consulta 
select top 0
idCliente, 
Nombre as [Nombre Fuente],
ltrim(upper (Nombre)) as Mayusculas,
LOWER (Nombre) as Minuscula,
Len (Nombre) as Logitud,
SUBSTRING (Nombre, 1,3) as prefijo, 
ltrim(Nombre) as [Sin espacios izquierda],
concat (Nombre, '-', Edad) as [Nombre Edad],
UPPER(REPLACE(TRIM(Ciudad), 'chapulhuacan', 'chapu')) as [Cuidad normal]
into stage_clientes
from clientes;
--agrega un constraint a la tabla (primary key)
ALTER TABLE stage_clientes
add CONSTRAINT pk_stage_clientes 
Primary key(idCliente);

--insertar datos apartir de una consulta 
select * from stage_clientes;
insert into stage_clientes(idcliente,
[Nombre Fuente],
Mayusculas, 
Minuscula,
Logitud, 
prefijo, 
[Sin espacios izquierda],
[Nombre Edad],
[Cuidad normal])

select 
idCliente, 
Nombre as [Nombre Fuente],
ltrim(upper (Nombre)) as Mayusculas,
LOWER (Nombre) as Minuscula,
Len (Nombre) as Logitud,
SUBSTRING (Nombre, 1,3) as prefijo, 
ltrim(Nombre) as [Sin espacios izquierda],
concat (Nombre, '-', Edad) as [Nombre Edad],
UPPER(REPLACE(TRIM(Ciudad), 'chapulhuacan', 'chapu')) as [Cuidad normal]
from clientes;

drop table stage_clientes


```

| Función                               | Descripción                        |
| ------------------------------------- | ---------------------------------- |
| `GETDATE()`                           | Devuelve la fecha y hora actual    |
| `DATEADD(intervalo, cantidad, fecha)` | Suma o resta unidades de tiempo    |
| `DATEDIFF(intervalo, fecha1, fecha2)` | Calcula la diferencia entre fechas |

```sql
--- Funciones de fecha 
use NORTHWND
go
select OrderDate
GETDATE () AS [Fecha Actual],
DATEADD (Day, 10, or OrderDate) AS [FechaMas10Dias],
DATEPART (QUARTER, OrderDate) AS [trimestre],
DATEPART(MONTH, OrderDate) AS [MESCONNUMERO],
Datename(DAYOFYEAR,OrderDate) AS [MESCONNOMBRE],
DATENAME(WEEKDAY, OrderDate) AS [NOMBREDIA]
DATEDIFF(DAY, OrderDate, GETDATE()) AS [DiasTrascurridos],
DATEDIFF(YEAR, OrderDate, GETDATE()) AS [Añostrancurridos],
DATEDIFF(YEAR, '2003-07-13', GETDATE()) AS [EdadJaen],
from Orders;
```
Manejo de valores nulos
| Función                                 | Descripción                                 | Ejemplo                                                     |
| --------------------------------------- | ------------------------------------------- | ----------------------------------------------------------- |
| `ISNULL(expresión, valor)`              | Reemplaza `NULL` por un valor definido.     | `SELECT ISNULL(phone, 'Sin teléfono');`                     |
| `COALESCE(expresión1, expresión2, ...)` | Devuelve el primer valor no nulo.           | `SELECT COALESCE(email, secondary_email, 'No disponible');` |
| `NULLIF(expresión1, expresión2)`        | Devuelve `NULL` si los valores son iguales. | `SELECT NULLIF(salary, 0);`                                 |