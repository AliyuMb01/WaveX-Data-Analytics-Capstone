SELECT 
    SUM(CAST(REPLACE(REPLACE(`Sales($)`, ',', ''), '$', '') AS DECIMAL(10,2))) AS Total_Revenue,
    SUM(CAST(REPLACE(REPLACE(`Tax+ShippingCost`, ',', ''), '$', '') AS DECIMAL(10,2))) AS Total_Tax_Shipping_Cost
FROM sales_data;
SELECT 
    `Product ID`, 
    SUM(CAST(QuantitySold AS DECIMAL(10,2))) AS Total_Units_Sold,
    SUM(CAST(REPLACE(REPLACE(`Sales($)`, ',', ''), '$', '') AS DECIMAL(10,2))) AS Product_Revenue
FROM sales_data
GROUP BY `Product ID`
ORDER BY Total_Units_Sold DESC;
SELECT 
    d.DistributorID,
    d.FirstName,
    d.LastName,
    d.Country_City,
    SUM(CAST(REPLACE(REPLACE(s.`Sales($)`, ',', ''), '$', '') AS DECIMAL(10,2))) AS Total_Sales_Contributed
FROM sales_data s
INNER JOIN distributors d 
    ON s.DistributorID = d.DistributorID
GROUP BY d.DistributorID, d.FirstName, d.LastName, d.Country_City
ORDER BY Total_Sales_Contributed DESC;
SELECT 
    PaymentID, 
    COUNT(OrderID) AS Number_of_Transactions,
    SUM(CAST(REPLACE(REPLACE(`Sales($)`, ',', ''), '$', '') AS DECIMAL(10,2))) AS Total_Revenue_Through_Payment
FROM sales_data
GROUP BY PaymentID
ORDER BY Number_of_Transactions DESC;