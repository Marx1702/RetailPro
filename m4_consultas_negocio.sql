-- ==============================================================================
-- Archivo: m4_consultas_negocio.sql
-- Base de Datos: retailpro (SQL Server)
-- Descripción: Consultas de métricas clave para la reunión comercial de RetailPro
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- Consulta 1 — Resumen ejecutivo mensual
-- ------------------------------------------------------------------------------
-- Optimización: Usa la columna directa 'total_venta' y la columna 'fecha' corregida.
SELECT 
    MONTH(fecha) AS mes_venta,
    SUM(total_venta) AS total_facturado,
    COUNT(id_venta) AS cantidad_pedidos,
    AVG(total_venta) AS ticket_promedio
FROM 
    dbo.ventas
GROUP BY 
    MONTH(fecha)
ORDER BY 
    mes_venta;


-- ------------------------------------------------------------------------------
-- Consulta 2 — Ranking de productos
-- ------------------------------------------------------------------------------
-- Optimización: Incorpora el nombre del producto para el reporte comercial.
SELECT TOP 5
    dv.id_producto,
    p.nombre AS nombre_producto,
    SUM(dv.cantidad) AS unidades_vendidas,
    SUM(dv.cantidad * dv.precio_unitario) AS total_generado
FROM 
    dbo.detalle_ventas dv
    INNER JOIN dbo.productos p ON dv.id_producto = p.id_producto
GROUP BY 
    dv.id_producto, 
    p.nombre
ORDER BY 
    total_generado DESC;


-- ------------------------------------------------------------------------------
-- Consulta 3 — Clientes recurrentes
-- ------------------------------------------------------------------------------
-- valor geográfico (ubicación) al análisis de retención.
SELECT 
    v.id_cliente,
    c.ubicacion AS ubicacion_cliente,
    COUNT(v.id_venta) AS cantidad_pedidos,
    SUM(v.total_venta) AS total_gastado
FROM 
    dbo.ventas v
    INNER JOIN dbo.clientes c ON v.id_cliente = c.id_cliente
GROUP BY 
    v.id_cliente, 
    c.ubicacion
HAVING 
    COUNT(v.id_venta) > 1
ORDER BY 
    cantidad_pedidos DESC;


-- ------------------------------------------------------------------------------
-- Consulta 4 — Meses por encima/por debajo del promedio
-- ------------------------------------------------------------------------------
WITH ResumenMensual AS (
    SELECT 
        MONTH(fecha) AS mes_venta,
        SUM(total_venta) AS total_mensual
    FROM 
        dbo.ventas
    GROUP BY 
        MONTH(fecha)
)
SELECT 
    mes_venta,
    total_mensual,
    CASE 
        WHEN total_mensual > (SELECT AVG(total_mensual) FROM ResumenMensual) THEN 'Por encima'
        WHEN total_mensual < (SELECT AVG(total_mensual) FROM ResumenMensual) THEN 'Por debajo'
        ELSE 'Igual al promedio'
    END AS rendimiento_mensual
FROM 
    ResumenMensual
ORDER BY 
    mes_venta;

--El verdadero líder de ventas: El producto estrella del ranking histórico no es el ID 7, sino el Celular (id_producto 10). Generó un total de $3,600.00, lo que representa aproximadamente el 34.5% de la facturación total acumulada del negocio ($10,415.00).

--Análisis de fidelización: Al revisar la consulta de recurrencia, descubrimos que el 100% de la cartera de clientes de prueba es recurrente. Los 10 clientes registrados han realizado exactamente 2 pedidos cada uno, mostrando un comportamiento de compra inusualmente uniforme y un éxito total en retención.

--Análisis de estacionalidad: El promedio de facturación mensual para los meses activos (Enero a Junio) es de $1,735.83. Bajo esta métrica:

--Enero ($5,005.00) se cataloga como mes "Por encima" del promedio.
--Febrero ($1,390.00), Marzo ($1,350.00), Abril ($700.00) ,Mayo ($770.00) y Junio ($1,200.00) quedan clasificados como "Por debajo" del promedio histórico mensual.
