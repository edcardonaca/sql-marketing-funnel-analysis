-- Pregunta: ¿Qué canal de marketing tiene mejor tasa de conversión (no solo más tráfico)?
-- Por qué importa: es la pregunta real de un gerente de marketing. Un canal puede traer
-- mucho volumen pero convertir mal (desperdiciar presupuesto), y viceversa.
-- Usamos LEFT JOIN para no perder las sesiones que nunca compraron.

SELECT
    COALESCE(s.utm_source, '(directo)') AS canal,
    COUNT(DISTINCT s.website_session_id) AS sesiones,
    COUNT(DISTINCT o.order_id)           AS ordenes,
    ROUND(
        100.0 * COUNT(DISTINCT o.order_id) / COUNT(DISTINCT s.website_session_id)
    , 2) AS tasa_conversion_pct
FROM website_sessions s
LEFT JOIN orders o ON o.website_session_id = s.website_session_id
GROUP BY 1
ORDER BY sesiones DESC;

-- Resultado:
--   gsearch      316,035 sesiones  21,333 órdenes  6.75%
--   (directo)     83,328 sesiones   6,118 órdenes  7.34%
--   bsearch       62,823 sesiones   4,519 órdenes  7.19%
--   socialbook    10,685 sesiones     343 órdenes  3.21%
--
-- Insight clave: el tráfico directo (gente que ya conoce la marca) convierte MEJOR que
-- gsearch, a pesar de traer 4x menos volumen. socialbook trae poco tráfico Y convierte
-- peor que todos — es el canal menos eficiente en ambas dimensiones.
