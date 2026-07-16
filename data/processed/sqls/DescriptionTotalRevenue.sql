SELECT products.Description, SUM(transactions.Revenue) AS total_revenue
FROM products
JOIN transactions ON products.StockCode = transactions.StockCode
WHERE products.StockCode NOT IN ('POST','DOT','C2','M','m','BANK CHARGES','AMAZONFEE','CRUK','ADJUST')
GROUP BY products.Description
ORDER BY total_revenue DESC
LIMIT 10;