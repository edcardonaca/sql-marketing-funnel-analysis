-- Pregunta central del proyecto: Funnel de conversión por página.
-- Por qué importa: le dice al negocio EXACTAMENTE en qué paso del proceso de compra
-- pierde más gente. Es la pregunta #1 de cualquier equipo de e-commerce, porque un
-- pequeño % de mejora en el paso con más caída suele valer más que traer más tráfico.
--
-- Cómo se construye: por sesión, marcamos con MAX(CASE WHEN ...) si llegó a cada paso
-- del embudo (1 si sí, 0 si no). Luego sumamos esas banderas para contar cuántas
-- sesiones llegaron a cada paso, y calculamos la caída entre paso y paso.

WITH pasos_por_sesion AS (
    SELECT
        website_session_id,
        MAX(CASE WHEN pageview_url IN
            ('/home','/lander-1','/lander-2','/lander-3','/lander-4','/lander-5')
            THEN 1 ELSE 0 END) AS vio_entrada,
        MAX(CASE WHEN pageview_url = '/products' THEN 1 ELSE 0 END) AS vio_products,
        MAX(CASE WHEN pageview_url IN
            ('/the-original-mr-fuzzy','/the-forever-love-bear',
             '/the-birthday-sugar-panda','/the-hudson-river-mini-bear')
            THEN 1 ELSE 0 END) AS vio_producto_especifico,
        MAX(CASE WHEN pageview_url = '/cart' THEN 1 ELSE 0 END) AS vio_cart,
        MAX(CASE WHEN pageview_url = '/shipping' THEN 1 ELSE 0 END) AS vio_shipping,
        MAX(CASE WHEN pageview_url IN ('/billing','/billing-2') THEN 1 ELSE 0 END) AS vio_billing,
        MAX(CASE WHEN pageview_url = '/thank-you-for-your-order' THEN 1 ELSE 0 END) AS vio_thankyou
    FROM website_pageviews
    GROUP BY website_session_id
)
SELECT
    SUM(vio_entrada)              AS entrada,
    SUM(vio_products)             AS products,
    SUM(vio_producto_especifico)  AS producto_especifico,
    SUM(vio_cart)                 AS cart,
    SUM(vio_shipping)             AS shipping,
    SUM(vio_billing)              AS billing,
    SUM(vio_thankyou)             AS thank_you
FROM pasos_por_sesion;

-- Resultado y caída paso a paso (sobre 472,871 sesiones totales):
--   entrada               472,871  100.00%              -
--   products              261,231   55.24%   caída 44.76%
--   producto_especifico   210,214   44.45%   caída 19.53%
--   cart                   94,953   20.08%   caída 54.83%  <-- MAYOR CAÍDA
--   shipping               64,484   13.64%   caída 32.09%
--   billing                52,058   11.01%   caída 19.27%
--   thank_you              32,313    6.83%   caída 37.93%
--
-- Insight principal: la mayor caída del funnel ocurre entre ver la página de un producto
-- específico y llegar al carrito (-54.83%): más de la mitad de la gente que ve un producto
-- nunca lo agrega al carrito. Es el punto de mayor oportunidad de mejora — antes que
-- optimizar checkout o traer más tráfico, vale la pena revisar la página de producto
-- (precio visible, fotos, botón de compra, urgencia/confianza).
