--- Thong ke co ban & GROUP by ---
---bt1---
SELECT 
	BusinessType, 
	ProductLine, 
	SUM(AnnualRevenue) AS TotalRevenue
FROM DimReseller
GROUP BY BusinessType, ProductLine
HAVING SUM(AnnualRevenue) > 10000000

---bt2---
SELECT
	CustomerKey,
	OrderDate,
	COUNT(OrderDate) AS OrderNumber
FROM FactInternetSales
GROUP BY CustomerKey, OrderDate
HAVING OrderDate >= '2012-01-01'

---bt3---
SELECT
	YEAR(OrderDate) AS OrderYear,
	SUM(SalesAmount) AS TotalRevenue
FROM FactInternetSales
GROUP BY YEAR(OrderDate)


---xu ly gia tri null---
---bt1---
SELECT * FROM DimEmployee
WHERE EndDate is not NULL

---bt2---
SELECT * FROM DimEmployee
WHERE MiddleName is NULL AND YEAR(HireDate) = 2008

---bt3---
SELECT ProductKey, EnglishProductName, ListPrice, AvgPrice
FROM (
    SELECT 
        ProductKey, 
        EnglishProductName, 
        ListPrice,
        AVG(ListPrice) OVER(PARTITION BY Color, Size) AS AvgPrice
    FROM DimProduct
) AS SubQuery
WHERE ListPrice > AvgPrice

---bai tap xu ly dang ngay thang---
---bt1---
SELECT AVG(WorkingMonth)
FROM (
	SELECT *, DATEDIFF(month, StartDate, EndDate) AS WorkingMonth
	FROM DimEmployee
	WHERE EndDate is NOT NULL
) AS SubQuery

---bt2---
SELECT *,
	DATEADD(DAY,15,OrderDate) AS PlanShipDate
FROM FactResellerSales
WHERE Month(OrderDate) = 11 AND Year(OrderDate) = 2013

---Toan tu logic - Like statement---
---bt1---
SELECT 
	ProductKey,
	EnglishProductName,
	ListPrice,
	StandardCost
FROM DimProduct
WHERE EnglishProductName LIKE '___d__t%'

---bt2---
SELECT *
FROM DimProduct
WHERE ProductAlternateKey LIKE 'LJ%' AND EnglishProductName LIKE 'Long%'

---bt3---
SELECT *
FROM DimProduct
WHERE ProductAlternateKey LIKE 'F_____S%6'

---bt4---
SELECT *
FROM DimProduct
WHERE EnglishProductName LIKE 'Mountain%Bike%'

---bt5---
SELECT *
FROM DimCustomer
WHERE EmailAddress LIKE 's[^ae]%'

---bt6---
SELECT *
FROM DimCustomer
WHERE EmailAddress LIKE 'a[^bc]_%'

---bt7---
SELECT *
FROM DimEmployee 
WHERE LoginID LIKE 'adventure-[^1234567890]%'
	
---bt8---
SELECT *
FROM DimProduct
WHERE ProductAlternateKey LIKE 'B_[^0-9a-f][a-z]___'

---bai tap xu ly chuoi chua hoc---