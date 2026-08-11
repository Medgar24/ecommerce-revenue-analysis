-- E-Commerce Revenue & Customer Analysis, Business Questions (SQLite)

-- Total net revenue (headline KPI)
SELECT SUM(Revenue) FROM transactions;
-- A1: ~£19.0M total net revenue

-- Q2: When does the business make its money? (seasonality)
-- Revenue over time (monthly trend / seasonality)
SELECT strftime('%Y-%m', InvoiceDate) AS month, SUM(Revenue) AS revenue
FROM transactions
GROUP BY month ORDER BY month;
-- A2: peaks every November (~2x baseline) pre-Christmas wholesale spike

-- Q3: What are the best-selling products?
-- Top 10 products by revenue (non-product codes excluded)
SELECT p.Description, SUM(t.Revenue) AS revenue
FROM transactions t
JOIN products p ON t.StockCode = p.StockCode
WHERE p.StockCode NOT IN ('POST','DOT','C2','M','m','BANK CHARGES','AMAZONFEE','CRUK','ADJUST')
GROUP BY p.Description
ORDER BY revenue DESC LIMIT 10;
-- A3: Regency Cakestand at £314k

-- Q4: Where are the customers? (geography)
-- Revenue by country
SELECT Country, SUM(Revenue) AS revenue
FROM transactions
GROUP BY Country ORDER BY revenue DESC;
-- A4: UK is ~85%. Dwarfs Western Western European.

-- Q5: How concentrated is the revenue among customers?
-- Revenue per customer
SELECT Customer_ID, SUM(Revenue) AS monetary
FROM transactions
WHERE Customer_ID IS NOT NULL
GROUP BY Customer_ID ORDER BY monetary DESC LIMIT 10;
-- A5: top 10 identified customers drive ~16% of revenue

-- Q6: Who are the customers, behaviorally? (the RFM foundation)
-- RFM per customer (recency, frequency, monetary)
SELECT
    Customer_ID,
    CAST(julianday('2011-12-10') - julianday(MAX(InvoiceDate)) AS INTEGER) AS recency,
    COUNT(DISTINCT Invoice) AS frequency,
    SUM(Revenue) AS monetary
FROM transactions
WHERE Customer_ID IS NOT NULL
GROUP BY Customer_ID; 
-- A6: Feeds RFM segmentation, 5,939 customers scored into segments

-- Q7: Which product categories drive revenue?
-- Revenue by category (merchandise only)
SELECT p.Category, SUM(t.Revenue) AS revenue
FROM transactions t
JOIN products p ON t.StockCode = p.StockCode
WHERE p.StockCode NOT IN ('POST','DOT','C2','M','m','BANK CHARGES','AMAZONFEE','CRUK','ADJUST')
GROUP BY p.Category ORDER BY revenue DESC;
-- A7:  Home Décor and Kitchen make ~50% of the revenue

