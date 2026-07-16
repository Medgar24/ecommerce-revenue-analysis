SELECT Country, SUM(Revenue) AS total_revenue
FROM transactions
GROUP BY Country
ORDER BY total_revenue DESC;