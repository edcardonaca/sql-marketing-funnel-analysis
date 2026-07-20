-- Pregunta: Desktop vs. mobile: ¿hay diferencia en tasa de conversión?
-- Por qué importa: si mobile convierte mucho peor pero trae tráfico significativo,
-- es una señal de que la experiencia mobile del sitio (checkout, velocidad, diseño)
-- necesita atención antes de invertir más en adquisición mobile.

SELECT
    s.device_type,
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
--   desktop  327,027 sesiones  27,805 órdenes  8.50%
--   mobile   145,844 sesiones   4,508 órdenes  3.09%
--
-- Insight: desktop convierte casi 3x mejor que mobile. Mobile es el 31% del tráfico
-- pero solo el 14% de las órdenes — hay una brecha grande que sugiere problemas de
-- experiencia de compra en mobile (posible foco de optimización, no solo de tráfico).
