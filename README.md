# RutaExpress México — Análisis de Rentabilidad Logística, Costos de Envío y SLA

## Resumen Ejecutivo
Análisis end-to-end de la rentabilidad logística, desempeño de transportistas, tiempos de entrega (SLA) y tasa de devoluciones para **RutaExpress México** (2,500 órdenes de envío entre enero y noviembre de 2026, 4 paqueterías y 5 regiones comerciales).

## Arquitectura y Herramientas
* **Python (`pandas`, `numpy`, `pymysql`):** Generación de datos sintéticos con reglas de negocio, normalización UTF-8 y carga automatizada a MySQL.
* **MySQL:** Base de datos relacional (`rutaexpress_logistica`) con tablas `ordenes_envio`, `transportistas`, `zonas_destino` y `devoluciones_logistica`, consultas analíticas de margen y SLA.
* **Power BI & DAX:** Modelo en esquema de estrella y dashboard interactivo de 2 páginas:
  * *Página 1 — Vista Ejecutiva:* KPIs financieros, costo logístico por transportista y matriz de rentabilidad por región y zona extendida.
  * *Página 2 — Operación, SLA y Devoluciones:* Días de entrega real vs. SLA prometido, tasa de devolución y principales motivos de incidencia con segmentadores dinámicos.

## Hallazgos Clave
1. **Erosión de margen por costos logísticos:** Sobre **2,500 órdenes** (`$3,607,016.87` MXN en ingresos totales), el margen bruto es de `$1,516,423.91` MXN, pero el gasto logístico acumulado (`$571,043.57` MXN) reduce el margen neto a `$945,380.34` MXN (**26.21%**), dejando **424 órdenes con margen negativo**.
2. **Impacto de Zonas Extendidas:** El margen neto promedio cae de **27.82%** en Cobertura Estándar a **19.37%** en Zona Extendida. La región más afectada es **Sur-Sureste (Oax / Chis)** en Zona Extendida, con flete promedio de `$356.09` MXN y margen neto de **14.20%** (frente a **29.26%** en Centro Cobertura Estándar).
3. **Desempeño por Transportista y SLA:** **Logística Sur** (`18.01%` de devolución, `5.96` días reales vs. `5` prometidos) y **Redpack** (`15.60%` de devolución, `4.98` días reales vs. `4` prometidos) concentran las mayores tasas de incidencia, frente a **Estafeta Express** (`7.95%`) y **Paquetexpress** (`6.75%`).
4. **Principales Motivos de Devolución:** **Retraso en entrega** (`99` casos) y **Paquete dañado en tránsito** (`78` casos) lideran las devoluciones, seguidos de **Dirección no localizada** (`73`) y **Cliente rechazó pedido** (`34`).

## Recomendaciones de Negocio
* **Ajustar política de envíos en Zona Extendida:** Establecer umbrales mínimos de compra o recargos dinámicos en Sur-Sureste y Norte para proteger las 424 órdenes que hoy generan pérdida.
* **Reasignar volumen de paqueterías:** Auditar el SLA de **Logística Sur** y **Redpack** y evaluar migrar rutas críticas hacia **Paquetexpress** o **Estafeta Express**.
* **Mitigar daños y retrasos:** Implementar alertas preventivas cuando un envío supere el SLA prometido y reforzar empaque en categorías sensibles.

## Vista Previa del Dashboard
*(Asegúrate de nombrar así tus capturas dentro de `img/`)*
![Página 1 - Vista Ejecutiva](img/pagina1_ejecutiva.png)
![Página 2 - Operación y SLA](img/pagina2_operacion_sla.png)

## Estructura del Repositorio
* `01_generar_datos_logistica.ipynb` — Generación de CSVs y carga a MySQL
* `02_analisis_logistica.sql` — Consultas SQL de rentabilidad, SLA y zonas
* `transportistas.csv`, `zonas_destino.csv`, `ordenes_envio.csv`, `devoluciones_logistica.csv`
* `img/` — Capturas del tablero en Power BI