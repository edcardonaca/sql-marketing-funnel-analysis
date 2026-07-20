# Dashboard — estado y cómo continuarlo

El armado del `.pbix` en Power BI Desktop queda pendiente porque requiere la app instalada
localmente (no se puede generar un archivo `.pbix` real desde este entorno). Lo que sí se
dejó listo para que conectar el dashboard sea prácticamente copiar y pegar:

## Archivos listos para importar

- **`resumen_canal_dispositivo.csv`** — sesiones, órdenes e ingresos cruzados por canal
  (`utm_source`) y tipo de dispositivo. Es la fuente para las visualizaciones de "conversión
  por canal" y "desktop vs. mobile" (preguntas 5 y 7 del `GUIA.md`).
- **`resumen_funnel.csv`** — los 7 pasos del funnel de conversión en orden, con el conteo de
  sesiones que llegó a cada uno (pregunta 9). Ya viene ordenado por la columna `orden`, listo
  para un gráfico de embudo o de barras horizontal.

Ambos se generaron con DuckDB directamente desde los CSVs originales en `data/`, con la misma
lógica que las queries de `sql/05_conversion_por_canal.sql`, `sql/07_desktop_vs_mobile.sql` y
`sql/09_funnel_conversion.sql` — si cambian los datos de origen, basta con volver a correr esas
queries y regenerar estos dos CSVs.

## Pasos para armar el dashboard (Power BI Desktop)

1. Abrir Power BI Desktop → **Obtener datos → Texto/CSV** → importar los dos archivos de esta
   carpeta.
2. Visual 1 — **Gráfico de embudo** con `resumen_funnel.csv`: eje = `paso` (ordenado por
   `orden`), valor = `sesiones`. Este es el visual que muestra la caída del 54.83% entre
   producto específico y carrito.
3. Visual 2 — **Barras agrupadas** con `resumen_canal_dispositivo.csv`: eje = `canal`,
   valores = `sesiones` y `ordenes` (o una medida calculada de `ordenes/sesiones` para tasa
   de conversión).
4. Visual 3 — **Tabla o tarjetas** con los KPIs generales del README (conversión 6.83%,
   ticket promedio $59.99, margen 62.74%, reembolsos 4.4%).
5. Exportar como `.pbix` y guardarlo en esta misma carpeta.

## Checklist

- [x] Datos agregados generados y verificados contra las queries de `sql/`
- [ ] `.pbix` armado en Power BI Desktop
- [ ] Captura de pantalla o export en PDF del dashboard final
