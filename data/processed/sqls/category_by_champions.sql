SELECT
    p.Category,
    SUM(t.Revenue) AS total_revenue,
    SUM(CASE WHEN r.segment = 'Champions' THEN t.Revenue ELSE 0 END) AS champions_revenue
FROM transactions t
JOIN products p ON t.StockCode = p.StockCode
JOIN rfm_segments r ON t.Customer_ID = r.Customer_ID
WHERE p.StockCode NOT IN ('POST','DOT','C2','M','m','BANK CHARGES','AMAZONFEE','CRUK','ADJUST')
GROUP BY p.Category
ORDER BY total_revenue DESC;