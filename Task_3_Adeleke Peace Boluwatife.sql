SELECT TOP (1000) [OrderID]
      ,[Date]
      ,[CustomerID]
      ,[Product]
      ,[Quantity]
      ,[UnitPrice]
      ,[ShippingAddress]
      ,[PaymentMethod]
      ,[OrderStatus]
      ,[TrackingNumber]
      ,[ItemsInCart]
      ,[CouponCode]
      ,[ReferralSource]
      ,[TotalPrice]
  FROM [Decodelabs].[dbo].[Decodelabs_Project3_Cleaned_Data]
SELECT *
FROM dbo.Decodelabs_Project3_Cleaned_Data;
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Decodelabs_Project3_Cleaned_Data';
SELECT DISTINCT [OrderStatus]
FROM dbo.Decodelabs_Project3_Cleaned_Data;
SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Decodelabs_Project3_Cleaned_Data';
SELECT *
FROM dbo.Decodelabs_Project3_Cleaned_Data
WHERE OrderStatus = 'Delivered';
SELECT [OrderStatus], COUNT(*) AS Number_of_Orders
FROM dbo.Decodelabs_Project3_Cleaned_Data
GROUP BY [OrderStatus]
ORDER BY Number_of_Orders DESC;
SELECT [OrderID], [Product], [Quantity], [UnitPrice], [TotalPrice]
FROM dbo.Decodelabs_Project3_Cleaned_Data
ORDER BY [TotalPrice] DESC;
SELECT [OrderID], [Product], [Quantity], [UnitPrice], [TotalPrice]
FROM dbo.Decodelabs_Project3_Cleaned_Data
ORDER BY [TotalPrice] ASC;
SELECT COUNT(*) AS Total_Orders
FROM dbo.Decodelabs_Project3_Cleaned_Data;
SELECT COUNT(DISTINCT [CustomerID]) AS Unique_Customers
FROM dbo.Decodelabs_Project3_Cleaned_Data;
SELECT [PaymentMethod], COUNT(*) AS Number_of_Orders
FROM dbo.Decodelabs_Project3_Cleaned_Data
GROUP BY [PaymentMethod]
ORDER BY Number_of_Orders DESC;
SELECT SUM([TotalPrice]) AS Total_Sales
FROM dbo.Decodelabs_Project3_Cleaned_Data;
SELECT [Product], SUM([TotalPrice]) AS Total_Sales
FROM dbo.Decodelabs_Project3_Cleaned_Data
GROUP BY [Product]
ORDER BY Total_Sales DESC;
SELECT [Product], SUM([Quantity]) AS Total_Quantity_Sold
FROM dbo.Decodelabs_Project3_Cleaned_Data
GROUP BY [Product]
ORDER BY Total_Quantity_Sold DESC;
SELECT AVG([TotalPrice]) AS Average_Order_Value
FROM dbo.Decodelabs_Project3_Cleaned_Data;
SELECT [Product], AVG([UnitPrice]) AS Average_Unit_Price
FROM dbo.Decodelabs_Project3_Cleaned_Data
GROUP BY [Product]
ORDER BY Average_Unit_Price DESC;
SELECT [PaymentMethod],
       COUNT(*) AS Number_of_Orders,
       SUM([TotalPrice]) AS Total_Sales,
       AVG([TotalPrice]) AS Average_Order_Value
FROM dbo.Decodelabs_Project3_Cleaned_Data
GROUP BY [PaymentMethod]
ORDER BY Total_Sales DESC;
SELECT [ReferralSource],
       COUNT(*) AS Number_of_Orders,
       SUM([TotalPrice]) AS Total_Sales
FROM dbo.Decodelabs_Project3_Cleaned_Data
GROUP BY [ReferralSource]
ORDER BY Total_Sales DESC;
SELECT [OrderStatus],
       COUNT(*) AS Number_of_Orders,
       SUM([TotalPrice]) AS Total_Sales,
       AVG([TotalPrice]) AS Average_Order_Value
FROM dbo.Decodelabs_Project3_Cleaned_Data
GROUP BY [OrderStatus]
ORDER BY Total_Sales DESC;
SELECT [Product],
       COUNT(*) AS Number_of_Orders,
       SUM([Quantity]) AS Quantity_Sold,
       SUM([TotalPrice]) AS Total_Sales
FROM dbo.Decodelabs_Project3_Cleaned_Data
WHERE [OrderStatus] = 'Delivered'
GROUP BY [Product]
ORDER BY Total_Sales DESC;
SELECT [Date], COUNT(*) AS Number_of_Orders
FROM dbo.Decodelabs_Project3_Cleaned_Data
GROUP BY [Date]
ORDER BY [Date];
SELECT TOP 10
       [OrderID],
       [CustomerID],
       [Product],
       [Quantity],
       [TotalPrice]
FROM dbo.Decodelabs_Project3_Cleaned_Data
ORDER BY [TotalPrice] DESC;
SELECT [CustomerID],
       COUNT(*) AS Number_of_Orders,
       SUM([TotalPrice]) AS Total_Spent
FROM dbo.Decodelabs_Project3_Cleaned_Data
GROUP BY [CustomerID]
ORDER BY Total_Spent DESC;
SELECT [Product],
       COUNT(*) AS Number_of_Orders,
       SUM([Quantity]) AS Quantity_Sold,
       SUM([TotalPrice]) AS Total_Sales,
       AVG([UnitPrice]) AS Average_Unit_Price
FROM dbo.Decodelabs_Project3_Cleaned_Data
GROUP BY [Product]
ORDER BY Total_Sales DESC;
SELECT [CouponCode], COUNT(*) AS Number_of_Orders
FROM dbo.Decodelabs_Project3_Cleaned_Data
GROUP BY [CouponCode]
ORDER BY Number_of_Orders DESC;
SELECT [ShippingAddress], COUNT(*) AS Number_of_Orders
FROM dbo.Decodelabs_Project3_Cleaned_Data
GROUP BY [ShippingAddress]
ORDER BY Number_of_Orders DESC;