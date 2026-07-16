SELECT SUM(Revenue) AS total_identified_revenue
FROM transactions
WHERE Customer_ID IS NOT NULL;