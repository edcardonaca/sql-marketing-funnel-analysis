-- Pregunta: ¿Cuáles son los productos más vendidos, en cantidad y en ingresos?
-- Por qué importa: cantidad e ingresos no siempre rankean igual. Si un producto barato
-- vende mucho volumen pero otro más caro vende menos unidades y genera más ingresos,
-- la estrategia de inventario/marketing debería tratarlos distinto.
-- Nota: products solo tiene 4 filas y se lanzaron en fechas distintas (2012-2014),
-- así que esta comparación es de ventas totales acumuladas, no de "velocidad de venta".

SELECT
    p.product_name,
    COUNT(*)                       AS unidades_vendidas,
    ROUND(SUM(oi.price_usd), 2)    AS ingresos_usd
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY unidades_vendidas DESC;

-- Misma query ordenada por ingresos en vez de unidades:
-- ORDER BY ingresos_usd DESC

-- Resultado (por unidades):
--   The Original Mr. Fuzzy        24,226 u.  $1,211,057.74
--   The Forever Love Bear          5,796 u.    $347,702.04
--   The Hudson River Mini bear     5,018 u.    $150,489.82
--   The Birthday Sugar Panda       4,985 u.    $229,260.15
--
-- Insight: el ranking NO coincide. Por unidades, Hudson River Mini bear (3°) supera a
-- Birthday Sugar Panda (4°), pero por ingresos el orden se invierte: Birthday Sugar Panda
-- genera casi $80k más que Hudson River Mini bear vendiendo menos unidades — tiene un
-- precio/margen unitario más alto.
