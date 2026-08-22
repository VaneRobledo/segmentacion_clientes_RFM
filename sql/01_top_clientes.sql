-- Top 10 clientes por monto total gastado
SELECT
    "Customer ID"       AS customer_id,
    Country             AS country,
    ROUND(SUM(TotalPrice), 2) AS total_gastado,
    COUNT(DISTINCT Invoice)   AS cantidad_compras
FROM transacciones
WHERE "Customer ID" IS NOT NULL
GROUP BY "Customer ID"
ORDER BY total_gastado DESC
LIMIT 10;
