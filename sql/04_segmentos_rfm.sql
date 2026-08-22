-- Resumen de segmentos RFM: cantidad de clientes y valor por segmento
SELECT
    Segment                              AS segmento,
    COUNT(*)                             AS cantidad_clientes,
    ROUND(AVG(Recency), 1)               AS recencia_promedio,
    ROUND(AVG(Frequency), 1)             AS frecuencia_promedio,
    ROUND(AVG(Monetary), 2)              AS monto_promedio,
    ROUND(SUM(Monetary), 2)              AS monto_total_segmento
FROM rfm
GROUP BY Segment
ORDER BY monto_total_segmento DESC;
