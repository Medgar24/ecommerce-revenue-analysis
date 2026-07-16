SELECT
    Customer_ID,
    COUNT(DISTINCT Invoice) AS frequency,
    SUM(Revenue) AS monetary
FROM transactions
WHERE Customer_ID IS NOT NULL
GROUP BY Customer_ID
ORDER BY monetary DESC
LIMIT 10;