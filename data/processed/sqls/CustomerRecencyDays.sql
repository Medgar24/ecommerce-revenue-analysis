SELECT
    Customer_ID,
    julianday('2011-12-10') - julianday(MAX(InvoiceDate)) AS recency_days,
    COUNT(DISTINCT Invoice) AS frequency,
    SUM(Revenue) AS monetary
FROM transactions
WHERE Customer_ID IS NOT NULL
GROUP BY Customer_ID
ORDER BY monetary DESC
LIMIT 10;