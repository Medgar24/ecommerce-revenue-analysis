CREATE TABLE transactions (
    Transaction_ID INTEGER PRIMARY KEY,
    Customer_ID    INTEGER,
    StockCode      TEXT,
    Country        TEXT,
    Price          REAL,
    Invoice        TEXT,
    Quantity       INTEGER,
    Revenue        REAL,
    FOREIGN KEY (Customer_ID) REFERENCES customers(Customer_ID),
    FOREIGN KEY (StockCode)   REFERENCES products(StockCode)
);