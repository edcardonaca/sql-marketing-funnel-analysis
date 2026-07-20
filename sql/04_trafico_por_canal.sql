-- Pregunta: ¿Qué canal de marketing trae más sesiones?
-- Por qué importa: primer paso para entender dónde está invirtiendo (o debería invertir)
-- el negocio en adquisición. Ojo: esto es SOLO volumen, no dice nada de calidad todavía
-- (eso se responde en la pregunta 5, con conversión).

SELECT
    COALESCE(utm_source, '(directo)')       AS utm_source,
    COALESCE(utm_campaign, '(sin campaña)') AS utm_campaign,
    COUNT(*) AS sesiones
FROM website_sessions
GROUP BY 1, 2
ORDER BY sesiones DESC;

-- Resultado (top):
--   gsearch / nonbrand        282,706 sesiones
--   (directo) / (sin campaña)  83,328 sesiones
--   bsearch / nonbrand         54,909 sesiones
--   gsearch / brand            33,329 sesiones
--   bsearch / brand              7,914 sesiones
--   socialbook / desktop_targeted 5,590 sesiones
--   socialbook / pilot           5,095 sesiones
--
-- Insight: gsearch (Google Search) domina el tráfico por lejos, casi 3x el tráfico
-- directo que le sigue. socialbook es marginal en volumen.
