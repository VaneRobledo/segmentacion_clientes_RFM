-- Ventas totales y cantidad de clientes por país
SELECT
    Country                              AS country,
    ROUND(SUM(TotalPrice), 2)            AS ventas_totales,
    COUNT(DISTINCT "Customer ID")        AS cantidad_clientes,
    ROUND(SUM(TotalPrice) * 1.0
        / COUNT(DISTINCT "Customer ID"), 2) AS ventas_por_cliente
FROM transacciones
WHERE "Customer ID" IS NOT NULL
GROUP BY Country
ORDER BY ventas_totales DESC;
