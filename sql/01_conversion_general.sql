-- Pregunta: ¿Cuántas sesiones y órdenes totales hay? ¿Cuál es la tasa de conversión general?
-- Por qué importa: es el KPI base del negocio. Todo lo demás (canal, dispositivo, producto)
-- se compara contra este número para saber si "suma" o "resta" respecto al promedio.

SELECT
    (SELECT COUNT(*) FROM website_sessions) AS sesiones,
    (SELECT COUNT(*) FROM orders)           AS ordenes,
    ROUND(
        100.0 * (SELECT COUNT(*) FROM orders)
               / (SELECT COUNT(*) FROM website_sessions)
    , 2) AS tasa_conversion_pct;

-- Resultado: 472,871 sesiones -> 32,313 órdenes -> 6.83% de conversión general.
