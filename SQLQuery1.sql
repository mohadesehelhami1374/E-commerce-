SELECT * FROM dbo.Sales;
SELECT SUM(Sales_Amount) as Total_Revenue
from dbo.Sales;

SELECT 
YEAR(InvoiceDate) as Year,
Month(InvoiceDate) as Month,
SUM(Sales_Amount) as Revenue
From dbo.Sales
Group by Year(InvoiceDate), Month(InvoiceDate)
ORDER BY YEAR, MONTH; 

SELECT 
YEAR(InvoiceDate) as Year,
Month(InvoiceDate) as Month,
SUM(Sales_Amount) as Revenue
From dbo.Sales
Group by Year(InvoiceDate), Month(InvoiceDate)
ORDER BY Revenue DESC;

SELECT TOP 10
	description,
	SUM(Quantity) as Total_Sold,
	SUM(Sales_Amount) as Revenue 
from dbo.Sales
Group by description
ORDER BY Total_Sold DESC; 

SELECT 
	Country,
	SUM(Sales_Amount) as Revenue 
from dbo.Sales
GROUP By Country
ORDER BY Revenue DESC;

SELECT TOP 10 
	CustomerID,
	SUM(Sales_Amount) as Total_Spent 
FROM dbo.Sales
GROUP BY CustomerID
ORDER BY Total_Spent DESC;


SELECT COUNT(DISTINCT(InvoiceNo)) AS Total_Orders 
from dbo.Sales;

SELECT 
	SUM(Sales_Amount) / COUNT(DISTINCT(InvoiceNo)) as Avg_Order_Value
FROM dbo.Sales; 