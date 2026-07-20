-- Pregunta: ¿Cuánto se ha perdido en reembolsos, total y como % de ingresos?
-- Por qué importa: el ingreso "bruto" de orders no es el ingreso real del negocio si no
-- se descuenta lo devuelto. Es una pregunta directa de rentabilidad.

SELECT
    ROUND((SELECT SUM(refund_amount_usd) FROM order_item_refunds), 2) AS total_reembolsado_usd,
    ROUND((SELECT SUM(price_usd) FROM orders), 2)                     AS ingresos_totales_usd,
    ROUND(
        100.0 * (SELECT SUM(refund_amount_usd) FROM order_item_refunds)
              / (SELECT SUM(price_usd) FROM orders)
    , 2) AS pct_reembolsado;

-- Resultado: $85,338.69 reembolsados sobre $1,938,509.75 de ingresos = 4.4% del ingreso.
-- Insight: 4.4% es un nivel de reembolsos razonable para e-commerce, no una señal de alarma,
-- pero vale la pena monitorearlo por producto/canal en un análisis futuro.
