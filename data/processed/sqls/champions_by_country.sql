SELECT c.country,
COUNT(*) AS total_customers,
SUM(CASE WHEN r.segment = 'Champions' THEN 1 ELSE 0 END) AS champions_count
FROM customers c
JOIN rfm_segments r ON c.Customer_ID = r.Customer_ID
GROUP BY c.Country
ORDER BY total_customers DESC;