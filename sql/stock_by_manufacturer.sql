-- Дополнение для Егоров Вадим Викторович. Сначала выполните ExamShop.sql.
USE ExamShop;
GO

CREATE OR ALTER VIEW dbo.StockByManufacturer
AS
SELECT Manufacturer,
       COUNT(*) AS ProductTypes,
       SUM(CONVERT(bigint, ProductCount)) AS UnitsInStock,
       SUM(CONVERT(decimal(19, 4), Price) * ProductCount) AS StockValue
FROM dbo.Products
GROUP BY Manufacturer;
GO

SELECT *
FROM dbo.StockByManufacturer
ORDER BY StockValue DESC, Manufacturer;
GO
