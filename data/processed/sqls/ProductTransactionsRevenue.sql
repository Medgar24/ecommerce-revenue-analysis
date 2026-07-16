SELECT products.Description, transactions.Quantity, transactions.Revenue
FROM products
JOIN transactions ON products.StockCode = transactions.StockCode
LIMIT 10;