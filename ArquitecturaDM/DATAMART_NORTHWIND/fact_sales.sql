TRUNCATE TABLE [Datamart_Northwing].[dbo].[fact_sales];

Select * from [Datamart_Northwing].[dbo].[fact_sales]

-------------------------------------------------------------------------------

SELECT 
    dd.date_key,
    dc.customer_key,
    dp.product_key,
    de.employee_key,
    ds.shipper_key,
    sv.Ventas_NOrden AS order_number,
    sv.Ventas_Unidades AS order_qty,
    CAST(sv.Ventas_PUnitario AS DECIMAL(19,4)) AS unit_price,
    CAST(
        CASE 
            WHEN (sv.Ventas_PUnitario * sv.Ventas_Unidades) = 0 THEN 0
            ELSE sv.Ventas_Descuento / (sv.Ventas_PUnitario * sv.Ventas_Unidades)
        END 
    AS DECIMAL(5,4)) AS discount
    
FROM [dbo].[Stage_Ventas] AS sv

JOIN [Datamart_Northwing].[dbo].[dim_customer] AS dc
    ON CAST(sv.Cliente_Codigo AS NVARCHAR(10)) = dc.customerid_nk
    AND dc.is_current = 1

JOIN [Datamart_Northwing].[dbo].[dim_employee] AS de
    ON sv.Empleado_Codigo = de.employeeid_nk

JOIN [Datamart_Northwing].[dbo].[dim_product] AS dp
    ON sv.Producto_Codigo = dp.productid_nk

JOIN [Datamart_Northwing].[dbo].[dim_date] AS dd
    ON CAST(sv.Ventas_OrderDate AS DATE) = dd.date

JOIN [Datamart_Northwing].[dbo].[dim_shipper] AS ds
    ON sv.Repartidor_Codigo = ds.shipperid_nk

WHERE sv.Cliente_Codigo IS NOT NULL
  AND sv.Producto_Codigo IS NOT NULL
  AND sv.Empleado_Codigo IS NOT NULL
  AND sv.Ventas_OrderDate IS NOT NULL
  AND sv.Repartidor_Codigo IS NOT NULL
-----------------------------------------------------------------------------

SELECT 
    dd.date_key,
    dc.customer_key,
    dp.product_key,
    de.employee_key,
    ds.shipper_key,
    sv.Ventas_NOrden AS order_number,
    sv.Ventas_Unidades AS order_qty,
    CAST(sv.Ventas_PUnitario AS DECIMAL(19,4)) AS unit_price,
    CAST(
        CASE 
            WHEN (sv.Ventas_PUnitario * sv.Ventas_Unidades) = 0 THEN 0
            ELSE sv.Ventas_Descuento / (sv.Ventas_PUnitario * sv.Ventas_Unidades)
        END 
    AS DECIMAL(5,4)) AS discount
    
FROM [dbo].[Stage_Ventas] AS sv

JOIN [Datamart_Northwing].[dbo].[dim_customer] AS dc
    ON CAST(sv.Cliente_Codigo AS NVARCHAR(10)) = dc.customerid_nk
    AND dc.is_current = 1

JOIN [Datamart_Northwing].[dbo].[dim_employee] AS de
    ON sv.Empleado_Codigo = de.employeeid_nk

JOIN [Datamart_Northwing].[dbo].[dim_product] AS dp
    ON sv.Producto_Codigo = dp.productid_nk

JOIN [Datamart_Northwing].[dbo].[dim_date] AS dd
    ON CAST(sv.Ventas_OrderDate AS DATE) = dd.date

JOIN [Datamart_Northwing].[dbo].[dim_shipper] AS ds
    ON sv.Repartidor_Codigo = ds.shipperid_nk

WHERE sv.Cliente_Codigo IS NOT NULL
  AND sv.Producto_Codigo IS NOT NULL
  AND sv.Empleado_Codigo IS NOT NULL
  AND sv.Ventas_OrderDate IS NOT NULL
  AND sv.Repartidor_Codigo IS NOT NULL
  ------------------------------------------------------------------
