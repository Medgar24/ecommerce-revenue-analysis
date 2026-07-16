SELECT strftime('%Y-%m', InvoiceDate) AS month, SUM(Revenue) AS total_revenue
FROM transactions
GROUP BY month
ORDER BY month;