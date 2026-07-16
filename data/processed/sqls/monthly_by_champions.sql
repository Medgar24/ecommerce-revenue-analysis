SELECT
    strftime('%Y-%m', t.InvoiceDate) AS month,
    SUM(t.Revenue) AS total_revenue,
    SUM(CASE WHEN r.segment = 'Champions' THEN t.Revenue ELSE 0 END) AS champions_revenue
FROM transactions t
JOIN rfm_segments r ON t.Customer_ID = r.Customer_ID
JOIN products p ON t.StockCode = p.StockCode
WHERE p.StockCode NOT IN ('POST','DOT','C2','M','m','BANK CHARGES','AMAZONFEE','CRUK','ADJUST')
GROUP BY month
ORDER BY month;