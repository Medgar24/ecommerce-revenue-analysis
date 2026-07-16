SELECT StockCode, Description
FROM products
WHERE StockCode IN ('POST','DOT','M','C2','BANK CHARGES','BANKCHARGES','AMAZONFEE','ADJUST','DOTCOM','PADS','CRUK')
   OR Description LIKE '%POSTAGE%'
   OR Description LIKE '%BANK CHARGE%'
   OR Description LIKE '%MANUAL%';