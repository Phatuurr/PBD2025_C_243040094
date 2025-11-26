USE RetailStoreDB;

SELECT Name, ProductNumber, ListPrice 
FROM Production.Product;

SELECT Name AS [Nama Barang], ListPrice AS 'Harga Jual'
FROM Production.Product;

SELECT Name, ListPrice, (ListPrice * 1.1) AS HargaBaru
FROM Production.Product;

SELECT Name + ' (' + ProductNumber + ')' AS ProdukLengkap
FROM Production.Product;

SELECT Name, Color, ListPrice
FROM Production.Product
WHERE Color = 'Red';

SELECT Name, ListPrice
FROM Production.Product
WHERE ListPrice > 1000;

SELECT Name, Color, ListPrice
FROM Production.Product
WHERE Color = 'Black' AND ListPrice > 500;

SELECT Name, Color
FROM Production.Product
WHERE Color IN ('Red', 'Blue', 'Black')
ORDER BY Color ASC;

SELECT Name, ProductNumber
FROM Production.Product
WHERE Name LIKE '%Road%';

SELECT COUNT(*) AS TotalProduk
FROM Production.Product;

SELECT Color, COUNT(*) AS JumlahProduk
FROM Production.Product
GROUP BY Color;

SELECT ProductID, SUM(OrderQty) AS TotalTerjual, AVG(UnitPrice) AS
RataRataHarga
FROM Sales.SalesOrderDetail
GROUP BY ProductID;

SELECT Color, Size, COUNT(*) AS Jumlah
FROM Production.Product
GROUP BY Color, Size;

SELECT Color, Name, COUNT(*)
FROM Production.Product
GROUP BY Color;

SELECT Color, COUNT(*) AS Jumlah
FROM Production.Product
WHERE ListPrice > 500 
GROUP BY Color 
HAVING COUNT(*) > 10;

SELECT ProductID, SUM(OrderQty) AS TotalQty
FROM Sales.SalesOrderDetail
GROUP BY ProductID
HAVING SUM(OrderQty) > 10;

SELECT SpecialOfferID, AVG(OrderQty) AS RataRataBeli
FROM Sales.SalesOrderDetail
GROUP BY SpecialOfferID
HAVING AVG(OrderQty) < 5;

SELECT Color
FROM Production.Product
GROUP BY Color
HAVING MAX(ListPrice) > 3000;

SELECT DISTINCT JobTitle
FROM HumanResources.Employee;

SELECT Name, ListPrice
FROM Production.Product
ORDER BY ListPrice DESC;

SELECT TOP 5 Name, ListPrice
FROM Production.Product
ORDER BY ListPrice DESC;

SELECT Name, ListPrice
FROM Production.Product
ORDER BY ListPrice DESC
OFFSET 10 ROWS
FETCH NEXT 5 ROWS ONLY;


--Gunakan tabel Sales.SalesOrderDetail (Tabel detail transaksi).
--1. Tampilkan ProductID dan total uang yang didapat (LineTotal) dari produk
--tersebut.
--2. Hanya hitung transaksi yang OrderQty (jumlah beli) >= 2.
--3. Kelompokkan berdasarkan ProductID.
--4. Filter agar hanya menampilkan produk yang total uangnya (SUM(LineTotal))di atas $50,000.
--5. Urutkan dari pendapatan tertinggi.
--6. Ambil 10 produk teratas saja.

SELECT TOP 10 ProductID,SUM(LineTotal) AS LineTotal
FROM Sales.SalesOrderDetail
WHERE OrderQty >= 2
GROUP BY ProductID
HAVING SUM(LineTotal) > 50000
ORDER BY LineTotal DESC;