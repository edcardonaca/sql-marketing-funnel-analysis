# Análisis de Marketing y Conversión con SQL | Maven Fuzzy Factory

## Objetivo de negocio

Fuzzy Factory es una tienda de e-commerce (datos ficticios, uso educativo) que vende peluches. El negocio necesita responder tres preguntas centrales para decidir en qué invertir:

1. **¿Qué canales de marketing traen tráfico, y cuáles realmente traen clientes que compran?**
2. **¿Dónde se pierde la mayor parte de los visitantes en el camino a la compra?**
3. **¿Qué tan rentable es cada producto y cada canal, considerando costos y reembolsos?**

Este proyecto responde estas preguntas usando SQL puro (vía DuckDB) sobre datos de sesiones web, marketing y ventas, y cierra con un dashboard en Power BI.

## Dashboard

![Dashboard de funnel y canales](dashboard/dashboard_funnel_canales.png)

## Hallazgos clave

- **El mayor cuello de botella del negocio está en la página de producto, no en el checkout.** Del funnel completo (`/home` → `/products` → producto específico → `/cart` → `/shipping` → `/billing` → compra), la caída más grande de todo el proceso ocurre entre ver un producto específico y agregarlo al carrito: **-54.83%**. Más de la mitad de la gente interesada en un peluche puntual nunca lo agrega al carrito.
- **El canal con más tráfico no es el que mejor convierte.** `gsearch` trae el 67% de las sesiones pero convierte al 6.75%; el tráfico directo (gente que ya conoce la marca) convierte mejor (7.34%) con 4 veces menos volumen. `socialbook`, en cambio, es ineficiente en las dos dimensiones a la vez: poco tráfico y la conversión más baja (3.21%).
- **Mobile convierte 3 veces peor que desktop** (3.09% vs. 8.50%), a pesar de ser el 31% del tráfico total. Es una brecha demasiado grande para explicarse solo por el tipo de tráfico — apunta a fricción real en la experiencia de compra mobile.
- **La rentabilidad no siempre sigue al volumen de ventas.** *The Birthday Sugar Panda* vende menos unidades que *The Hudson River Mini bear* pero genera casi $80,000 más en ingresos — el ranking por unidades y por ingresos no coincide a partir del tercer lugar.
- Cada orden deja en promedio **$37.64 de margen (62.74%)** sobre un ticket de $59.99, y los reembolsos representan un 4.4% de los ingresos totales — un nivel saludable, no una señal de alarma.

**Recomendación priorizada:** antes de invertir más presupuesto en adquisición (especialmente en `gsearch`, que ya domina el tráfico), el mayor retorno probablemente está en optimizar la página de producto para reducir la fuga hacia el carrito, y en revisar la experiencia de compra en mobile.

## Dataset

**Maven Fuzzy Factory** — dataset de e-commerce con 6 tablas relacionadas:

| Tabla | Contenido |
|---|---|
| `website_sessions` | Cada visita al sitio, con canal de marketing (UTM) y dispositivo |
| `website_pageviews` | Cada página vista dentro de una sesión — permite reconstruir el embudo |
| `orders` | Órdenes de compra, con ingreso y costo |
| `order_items` | Detalle de productos por orden |
| `order_item_refunds` | Reembolsos |
| `products` | Catálogo de productos |

Periodo cubierto: marzo 2012 – marzo 2015 (~3 años). Los CSVs no se incluyen en este repo por peso (ver `.gitignore`); el dataset es de uso público y se puede descargar desde Maven Analytics o Kaggle buscando "Maven Fuzzy Factory".

## Estructura del repositorio

```
├── notebooks/
│   ├── 01_exploracion.ipynb        # Calidad de datos y primer vistazo
│   ├── 02_queries_negocio.ipynb    # Preguntas de negocio (Bloque A y B)
│   └── 03_funnel_conversion.ipynb  # Window functions y funnel (Bloque C)
├── sql/                             # Las 9 queries del proyecto, comentadas y con resultado
│   ├── 01_conversion_general.sql
│   ├── 02_ticket_margen_promedio.sql
│   ├── 03_productos_mas_vendidos.sql
│   ├── 04_trafico_por_canal.sql
│   ├── 05_conversion_por_canal.sql
│   ├── 06_reembolsos.sql
│   ├── 07_desktop_vs_mobile.sql
│   ├── 08_primera_sesion_usuario.sql
│   └── 09_funnel_conversion.sql
├── dashboard/
│   ├── Dashboard2.pbix
│   ├── dashboard_funnel_canales.png
│   ├── resumen_canal_dispositivo.csv
│   └── resumen_funnel.csv
└── README.md
```

## Herramientas

- **DuckDB** — ejecuta SQL directo sobre los CSVs, sin necesidad de montar un servidor de base de datos.
- **Python + Jupyter** — para orquestar las queries y documentar el proceso.
- **Power BI** — dashboard final.

## Cómo correr este proyecto

```bash
pip install duckdb jupyter nbformat --break-system-packages
```

1. Descarga el dataset "Maven Fuzzy Factory" y coloca los 6 CSVs en una carpeta `data/` en la raíz del repo.
2. Los notebooks referencian los datos como `../data/archivo.csv`, así que deben ejecutarse desde dentro de la carpeta `notebooks/`.

```bash
cd notebooks
jupyter notebook
```
