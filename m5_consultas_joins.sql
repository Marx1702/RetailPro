-- ==============================================================================
-- Archivo: m5_consultas_joins.sql
-- Base de Datos: retailpro
-- Descripción: Consultas con JOINs para enriquecimiento de datos y vistas de Power BI
-- Compatibilidad: Microsoft SQL Server (T-SQL)
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- Consulta 1 — Vista base del proyecto (INNER JOIN)
-- Combina toda la información en una sola vista plana o "sábana" de datos
-- ------------------------------------------------------------------------------
SELECT 
    v.fecha,
    c.id_cliente,
    c.genero AS segmento_cliente,
    c.ubicacion AS region,
    p.nombre AS nombre_producto,
    p.categoria,
    dv.cantidad,
    dv.precio_unitario,
    (dv.cantidad * dv.precio_unitario) AS total_linea,
    s.tipo AS canal_venta
FROM 
    dbo.ventas v
INNER JOIN 
    dbo.detalle_ventas dv ON v.id_venta = dv.id_venta
INNER JOIN 
    dbo.clientes c ON v.id_cliente = c.id_cliente
INNER JOIN 
    dbo.productos p ON dv.id_producto = p.id_producto
INNER JOIN 
    dbo.sucursales s ON v.id_sucursal = s.id_sucursal;

--Resultado obtenido: Una tabla con todas las columnas de interés para análisis y visualización en Power BI,
--incluyendo fecha de venta, información del cliente, detalles del producto, cantidad vendida, precio unitario, total por línea y canal de venta.


-- ------------------------------------------------------------------------------
-- Consulta 2 — Clientes sin ventas (LEFT JOIN)
-- Identifica clientes registrados en la BD que nunca concretaron una compra
-- ------------------------------------------------------------------------------
SELECT 
    c.id_cliente,
    c.genero,
    c.ubicacion,
    c.edad
FROM 
    dbo.clientes c
LEFT JOIN 
    dbo.ventas v ON c.id_cliente = v.id_cliente
WHERE 
    v.id_venta IS NULL;

--Resultado obtenido: Una lista vacia ya que todos los clientes han realizado al menos una compra, lo que indica que no hay clientes sin ventas en la base de datos.

-- ------------------------------------------------------------------------------
-- Consulta 3 — Productos sin ventas (LEFT JOIN)
-- Identifica el inventario inmovilizado o artículos sin demanda
-- ------------------------------------------------------------------------------
SELECT 
    p.nombre AS nombre_producto,
    p.categoria,
    p.precio
FROM 
    dbo.productos p
LEFT JOIN 
    dbo.detalle_ventas dv ON p.id_producto = dv.id_producto
WHERE 
    dv.id_detalle IS NULL;

--Resultado obtenido: Nos ha devuelto un solo objeto que no ha salido en ninguna venta, lo que indica que hay un producto sin ventas en la base de datos.
-- ------------------------------------------------------------------------------
-- Consulta 4 — Consolidado por canal (UNION ALL)
-- Unifica flujos de ventas y agrupa el total facturado por origen (Tipo de Sucursal)
-- ------------------------------------------------------------------------------
WITH ConsolidadoCanales AS (
    -- Bloque 1: Ventas en sucursales tipo "Shopping"
    SELECT 
        'Shopping' AS canal,
        v.total_venta
    FROM 
        dbo.ventas v
    INNER JOIN 
        dbo.sucursales s ON v.id_sucursal = s.id_sucursal
    WHERE 
        s.tipo = 'Shopping'
        
    UNION ALL
    
    -- Bloque 2: Ventas en sucursales tipo "Centro"
    SELECT 
        'Centro' AS canal,
        v.total_venta
    FROM 
        dbo.ventas v
    INNER JOIN 
        dbo.sucursales s ON v.id_sucursal = s.id_sucursal
    WHERE 
        s.tipo = 'Centro'
)
SELECT 
    canal,
    SUM(total_venta) AS total_facturado
FROM 
    ConsolidadoCanales
GROUP BY 
    canal;

--Resultado obtenido: Un resumen consolidado de las ventas totales por canal.
