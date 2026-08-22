-- Evolución de ventas totales por mes
SELECT
    strftime('%Y-%m', InvoiceDate) AS mes,
    ROUND(SUM(TotalPrice), 2)      AS ventas_totales,
    COUNT(DISTINCT Invoice)        AS cantidad_facturas
FROM transacciones
GROUP BY mes
ORDER BY mes;
