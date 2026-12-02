-- Выполните после ExamShop.sql в том же файле SQLite.
DROP VIEW IF EXISTS StockByManufacturer;
CREATE VIEW StockByManufacturer
AS
SELECT Manufacturer,
       COUNT(*) AS ProductTypes,
       SUM(ProductCount) AS UnitsInStock,
       ROUND(SUM(Price * ProductCount), 2) AS StockValue
FROM Products
GROUP BY Manufacturer;

SELECT *
FROM StockByManufacturer
ORDER BY StockValue DESC, Manufacturer;
