-- Pregunta: ¿Cuál es el ticket promedio y el margen promedio por orden?
-- Por qué importa: la conversión sola no dice si el negocio es rentable. Un canal puede
-- traer muchas órdenes baratas y otro pocas pero con mejor margen.

SELECT
    ROUND(AVG(price_usd), 2)                          AS ticket_promedio_usd,
    ROUND(AVG(price_usd - cogs_usd), 2)                AS margen_promedio_usd,
    ROUND(100.0 * AVG(price_usd - cogs_usd) / AVG(price_usd), 2) AS margen_pct
FROM orders;

-- Resultado: ticket promedio $59.99, margen promedio $37.64 (62.74% de margen sobre precio).
