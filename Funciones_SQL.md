# Funciones SQL

**Alumno:** Luis Gabriel 
**Matrícula:** 22300122 
**Materia:** Inteligencia de Negocios  
**Fecha:** 09 de octubre de 2025  

---

# 1. Funciones de Cadenas

Las funciones de cadenas en SQL Server permiten **manipular, analizar o transformar texto** dentro de las consultas.  
Estas funciones son útiles para tareas como concatenar, extraer, convertir o modificar datos tipo `VARCHAR` o `CHAR`.

Algunas de las funciones más comunes son:

| Función | Descripción |
|----------|--------------|
| `LEN(cadena)` | Devuelve la longitud de una cadena. |
| `UPPER(cadena)` | Convierte una cadena a mayúsculas. |
| `LOWER(cadena)` | Convierte una cadena a minúsculas. |
| `SUBSTRING(cadena, inicio, longitud)` | Extrae una parte de una cadena. |
| `CONCAT(cad1, cad2, …)` | Une varias cadenas en una sola. |
| `REPLACE(cadena, buscar, reemplazar)` | Sustituye una parte de la cadena por otra. |

---

## Sintaxis

```sql
-- Obtener la longitud de una cadena
SELECT LEN('SQL Server');

-- Convertir texto a mayúsculas
SELECT UPPER('base de datos');

-- Extraer subcadena
SELECT SUBSTRING('Inteligencia', 1, 5);

SELECT 
    'Ejemplo' AS TextoOriginal,
    LEN('Ejemplo') AS Longitud,
    UPPER('Ejemplo') AS Mayusculas,
    LOWER('EJEMPLO') AS Minusculas,
    SUBSTRING('Ejemplo', 1, 3) AS Subcadena,
    REPLACE('Hola Mundo', 'Mundo', 'SQL') AS Reemplazo;
```

# 2. Funciones de Fechas

Las funciones de fecha se usan para obtener, formatear o calcular información temporal como día, mes, año o diferencias entre fechas.

| **Función** | **Descripción** |
|--------------|-----------------|
| `GETDATE()` | Devuelve la fecha y hora actual del sistema. |
| `DATEPART(parte, fecha)` | Devuelve una parte específica de la fecha (año, mes, día, etc.). |
| `DATEDIFF(parte, fecha1, fecha2)` | Calcula la diferencia entre dos fechas. |
| `DATEADD(parte, número, fecha)` | Suma o resta unidades de tiempo a una fecha. |
| `FORMAT(fecha, formato)` | Da formato a una fecha según el patrón especificado. |

``` sql
SELECT GETDATE();
SELECT DATEPART(YEAR, GETDATE());
SELECT DATEDIFF(DAY, '2025-01-01', GETDATE());

SELECT 
    GETDATE() AS FechaActual,
    DATEPART(YEAR, GETDATE()) AS Año,
    DATEPART(MONTH, GETDATE()) AS Mes,
    DATEPART(DAY, GETDATE()) AS Dia,
    DATEADD(DAY, 10, GETDATE()) AS Fecha_Mas_10_Dias,
    DATEDIFF(DAY, '2025-01-01', GETDATE()) AS Dias_Desde_Inicio_Año;
```

# 3. Control de Valores Nulos

SQL Server maneja valores nulos (NULL) cuando un dato es desconocido o no existe.
Para controlar o reemplazar estos valores, se utilizan funciones como ISNULL() y COALESCE().

| **Función** | **Descripción** |
|--------------|-----------------|
| `ISNULL(expresión, valor_reemplazo)` | Sustituye el valor NULL por otro valor especificado. |
| `COALESCE(valor1, valor2, …)` | Devuelve el primer valor que no sea NULL. |


```sql
SELECT ISNULL(nombre, 'Sin nombre') FROM Empleados;
SELECT COALESCE(telefono, celular, 'No disponible') FROM Contactos;

CREATE TABLE #Clientes (
    Id INT,
    Nombre VARCHAR(50),
    Correo VARCHAR(50)
);

INSERT INTO #Clientes VALUES 
(1, 'Ana', 'ana@mail.com'),
(2, 'Luis', NULL),
(3, NULL, 'juan@mail.com');

SELECT 
    Id,
    ISNULL(Nombre, 'Sin Nombre') AS Nombre,
    ISNULL(Correo, 'Sin Correo') AS Correo
FROM #Clientes;
```

4. Uso de MERGE

El comando MERGE permite sincronizar dos tablas, realizando operaciones de INSERT, UPDATE o DELETE dependiendo de si los datos coinciden o no entre origen y destino.

MERGE es útil para mantener actualizadas tablas relacionadas o para implementar integraciones de datos de manera controlada.

```sql 
MERGE tabla_destino AS destino
USING tabla_origen AS origen
ON destino.id = origen.id
WHEN MATCHED THEN 
    UPDATE SET destino.columna = origen.columna
WHEN NOT MATCHED THEN
    INSERT (columna1, columna2) VALUES (origen.columna1, origen.columna2)
WHEN NOT MATCHED BY SOURCE THEN
    DELETE;

CREATE TABLE #Productos (
    Id INT PRIMARY KEY,
    Nombre VARCHAR(50),
    Precio DECIMAL(10,2)
);

CREATE TABLE #Productos_Nuevos (
    Id INT,
    Nombre VARCHAR(50),
    Precio DECIMAL(10,2)
);

INSERT INTO #Productos VALUES (1, 'Mouse', 200), (2, 'Teclado', 350);
INSERT INTO #Productos_Nuevos VALUES (2, 'Teclado Gamer', 500), (3, 'Monitor', 2500);

MERGE #Productos AS destino
USING #Productos_Nuevos AS origen
ON destino.Id = origen.Id
WHEN MATCHED THEN 
    UPDATE SET destino.Nombre = origen.Nombre, destino.Precio = origen.Precio
WHEN NOT MATCHED THEN
    INSERT (Id, Nombre, Precio) VALUES (origen.Id, origen.Nombre, origen.Precio);
```

5. Uso de CASE

La instrucción CASE permite realizar evaluaciones condicionales dentro de las consultas, similar a un IF en otros lenguajes.

CASE evalúa una expresión y devuelve un valor dependiendo de si la condición es verdadera o falsa.

```sql 
SELECT 
    CASE 
        WHEN condición THEN resultado1
        WHEN condición2 THEN resultado2
        ELSE resultado_default
    END AS Alias
FROM tabla;

SELECT 
    Nombre,
    Precio,
    CASE 
        WHEN Precio < 300 THEN 'Económico'
        WHEN Precio BETWEEN 300 AND 1000 THEN 'Intermedio'
        ELSE 'Premium'
    END AS Categoria
FROM #Productos;
```

