-- Pregunta: Para cada usuario, ¿cuál fue su primera sesión y terminó en compra?
-- Por qué importa: es la base para medir "conversión de primera visita" vs. conversión
-- general. Un negocio que depende de que la gente vuelva varias veces antes de comprar
-- tiene una dinámica de marketing distinta a uno donde la gente compra en su primer contacto.
-- ROW_NUMBER() PARTITION BY user_id ORDER BY created_at marca la sesión más antigua de
-- cada usuario con rn = 1.

WITH primera_sesion AS (
    SELECT
        website_session_id,
        user_id,
        created_at,
        ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY created_at) AS rn
    FROM website_sessions
)
SELECT
    ps.website_session_id,
    ps.user_id,
    ps.created_at,
    CASE WHEN o.order_id IS NOT NULL THEN 1 ELSE 0 END AS convirtio_en_primera_sesion
FROM primera_sesion ps
LEFT JOIN orders o ON o.website_session_id = ps.website_session_id
WHERE ps.rn = 1;

-- Resultado agregado: 394,318 usuarios únicos, de los cuales 26,164 compraron en su
-- primerísima sesión (6.64%) — muy cercano a la tasa de conversión general (6.83%),
-- lo que indica que la mayoría de las compras ocurren en la primera visita, no que el
-- negocio dependa fuertemente de sesiones repetidas para convertir.
