-- Supply Chain dashboard: unfiltered Power BI measures and visuals.
USE supply_chain_dashboard;

-- KPI cards: percentages are on a 0-100 scale.
SELECT
COUNT(DISTINCT Order_ID) AS Orders,
SUM(Revenue) AS Total_Revenue,
SUM(Revenue) / NULLIF(COUNT(DISTINCT Order_ID), 0) AS Avg_Order_Value,
100 * (SUM(Revenue) - SUM(COGS)) / NULLIF(SUM(Revenue), 0) AS Gross_Margin_Pct,
100 * COUNT(DISTINCT CASE WHEN Delivery_Status = 'On-Time' THEN Order_ID END)
/ NULLIF(COUNT(DISTINCT Order_ID), 0) AS On_Time_Pct,
100 * SUM(Shipped_Quantity) / NULLIF(SUM(Order_Quantity), 0) AS Fill_Rate_Pct,
AVG(DATEDIFF(Actual_Delivery_Date, Order_Date)) AS Avg_Lead_Time,
SUM(Shipping_Cost) AS Shipping_Cost
FROM Fact_Orders;

-- Monthly revenue and distinct orders.
SELECT Month_Start, SUM(Revenue) AS Total_Revenue,
COUNT(DISTINCT Order_ID) AS Orders
FROM Fact_Orders
GROUP BY Month_Start
ORDER BY Month_Start;

-- Delivery status by distinct orders.
SELECT Delivery_Status, COUNT(DISTINCT Order_ID) AS Orders
FROM Fact_Orders
GROUP BY Delivery_Status
ORDER BY Orders DESC;

-- Orders by ship mode.
SELECT Ship_Mode, COUNT(DISTINCT Order_ID) AS Orders
FROM Fact_Orders
GROUP BY Ship_Mode
ORDER BY Orders DESC;

-- Top seven carriers by shipping cost.
SELECT Carrier, SUM(Shipping_Cost) AS Shipping_Cost
FROM Fact_Orders
GROUP BY Carrier
ORDER BY Shipping_Cost DESC
LIMIT 7;

-- Orders by customer region.
SELECT c.Customer_Region, COUNT(DISTINCT o.Order_ID) AS Orders
FROM Fact_Orders AS o
JOIN Dim_Customer AS c ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_Region
ORDER BY Orders DESC;

-- Top seven suppliers by revenue, with on-time percentage.
-- The percentage visual is filtered to the top seven by revenue.
SELECT s.Supplier_Name, SUM(o.Revenue) AS Total_Revenue,
100 * COUNT(DISTINCT CASE WHEN o.Delivery_Status = 'On-Time' THEN o.Order_ID END)
/ NULLIF(COUNT(DISTINCT o.Order_ID), 0) AS On_Time_Pct
FROM Fact_Orders AS o
JOIN Dim_Supplier AS s ON s.Supplier_ID = o.Supplier_ID
GROUP BY s.Supplier_Name
ORDER BY Total_Revenue DESC
LIMIT 7;