USE rutaexpress_logistica;

-- 1. Panorama financiero y logístico general
SELECT 
    COUNT(o.id_orden) AS total_ordenes,
    ROUND(SUM(o.ingreso_venta_mxn), 2) AS ingresos_totales,
    ROUND(SUM(o.ingreso_venta_mxn - o.costo_producto_mxn), 2) AS margen_bruto_mxn,
    ROUND(SUM(o.costo_envio_mxn + COALESCE(d.costo_retorno_mxn, 0)), 2) AS costo_logistico_total,
    ROUND(SUM(o.ingreso_venta_mxn - o.costo_producto_mxn - o.costo_envio_mxn - COALESCE(d.costo_retorno_mxn, 0)), 2) AS margen_neto_mxn,
    SUM(CASE WHEN (o.ingreso_venta_mxn - o.costo_producto_mxn - o.costo_envio_mxn - COALESCE(d.costo_retorno_mxn, 0)) < 0 THEN 1 ELSE 0 END) AS ordenes_margen_negativo
FROM ordenes_envio o
LEFT JOIN devoluciones_logistica d ON o.id_orden = d.id_orden;

-- 2. Rendimiento, tiempos reales de entrega y devoluciones por transportista
SELECT 
    t.nombre_transportista,
    t.sla_dias_prometidos,
    ROUND(AVG(o.dias_entrega_real), 2) AS dias_entrega_real_prom,
    COUNT(o.id_orden) AS total_envios,
    COUNT(d.id_devolucion) AS total_devoluciones,
    ROUND(COUNT(d.id_devolucion) * 100.0 / COUNT(o.id_orden), 2) AS tasa_devolucion_pct,
    ROUND(SUM(o.costo_envio_mxn + COALESCE(d.costo_retorno_mxn, 0)), 2) AS gasto_logistico_mxn
FROM ordenes_envio o
JOIN transportistas t ON o.id_transportista = t.id_transportista
LEFT JOIN devoluciones_logistica d ON o.id_orden = d.id_orden
GROUP BY t.nombre_transportista, t.sla_dias_prometidos
ORDER BY tasa_devolucion_pct DESC;

-- 3. Margen neto por región y zona extendida
SELECT 
    z.region,
    CASE WHEN o.zona_extendida = 1 THEN 'Zona Extendida' ELSE 'Cobertura Estándar' END AS tipo_zona,
    COUNT(o.id_orden) AS total_envios,
    ROUND(AVG(o.costo_envio_mxn), 2) AS flete_promedio_mxn,
    ROUND(SUM(o.ingreso_venta_mxn - o.costo_producto_mxn - o.costo_envio_mxn - COALESCE(d.costo_retorno_mxn, 0)) * 100.0 / SUM(o.ingreso_venta_mxn), 2) AS margen_neto_pct
FROM ordenes_envio o
JOIN zonas_destino z ON o.id_zona = z.id_zona
LEFT JOIN devoluciones_logistica d ON o.id_orden = d.id_orden
GROUP BY z.region, o.zona_extendida
ORDER BY margen_neto_pct ASC;