SELECT products.Description, SUM(transactions.Revenue) AS total_revenue
FROM products
JOIN transactions ON products.StockCode = transactions.StockCode
GROUP BY products.Description
ORDER BY total_revenue DESC
LIMIT 10;