-- E-Commerce Analysis: Database Schema
-- Three table star schema: transactions (fact) + products, customers (dimensions)

-- products.Category is filled in my the AI created 'Category' column
CREATE TABLE products (
    StockCode TEXT PRIMARY KEY,
    Description TEXT,
    Category TEXT  -- added by the AI categorization step 
);



CREATE TABLE customers (
    Customer_ID INTEGER PRIMARY KEY,
    Country TEXT
);

-- 22% of Customer_IDs are null in the transactions table
-- Keeping them here preserves their revenue data, geo, and product insight.
-- Null Customer ID rows are excluded from customer level RFM ofc
CREATE TABLE transactions (
    Transaction_ID INTEGER PRIMARY KEY,
    Customer_ID INTEGER,
    StockCode TEXT,
    Country TEXT,
    Price REAL,
    Invoice TEXT,
    Quantity INTEGER,
    Revenue REAL,
    InvoiceDate TEXT,
    FOREIGN KEY (Customer_ID) REFERENCES customers(Customer_ID),
    FOREIGN KEY (StockCode) REFERENCES products(StockCode)
);


