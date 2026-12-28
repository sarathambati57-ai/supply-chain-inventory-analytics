-- Inventory dashboard: unfiltered Power BI measures and visuals.
USE supply_chain_dashboard;
-- Sales cards: fixed 2024 start dates as in the Power BI measures.
SELECT
SUM(CASE WHEN Order_Date >= '2024-12-01' THEN Revenue END) AS Sales_MTD,
SUM(CASE WHEN Order_Date >= '2024-10-01' THEN Revenue END) AS Sales_QTD,
SUM(CASE WHEN Order_Date >= '2024-01-01' THEN Revenue END) AS Sales_YTD,
100 * (SUM(CASE WHEN Order_Date >= '2024-01-01' THEN Revenue END)
/ NULLIF(SUM(CASE WHEN Order_Date BETWEEN '2023-01-01' AND '2023-12-31' THEN Revenue END), 0) - 1) AS Sales_Growth_Pct
FROM Fact_Orders;

-- Stock cards: 31 December 2024 snapshot and product unit cost.
SELECT SUM(i.Stock_On_Hand) AS Stock_Units,
SUM(i.Stock_On_Hand * p.Unit_Cost) AS Stock_Value
FROM Fact_Inventory AS i
LEFT JOIN Dim_Product AS p ON p.Product_ID = i.Product_ID
WHERE i.Snapshot_Date = '2024-12-31';

-- Daily sales trend for December 2024.
SELECT Order_Date, SUM(Revenue) AS Total_Revenue
FROM Fact_Orders
WHERE Order_Date BETWEEN '2024-12-01' AND '2024-12-31'
GROUP BY Order_Date
ORDER BY Order_Date;
-- Stock health counts snapshot rows, not units.
SELECT CASE
WHEN Stock_On_Hand <= 0 THEN 'Out'
WHEN Stock_On_Hand < Reorder_Level THEN 'Under'
WHEN Stock_On_Hand > 3 * Reorder_Level THEN 'Over'
ELSE 'In stock' END AS Stock_Status, COUNT(*) AS Stock_Rows
FROM Fact_Inventory
WHERE Snapshot_Date = '2024-12-31'
GROUP BY Stock_Status;

-- Sales by product category.
SELECT p.Category, SUM(o.Revenue) AS Total_Revenue
FROM Fact_Orders AS o
JOIN Dim_Product AS p ON p.Product_ID = o.Product_ID
GROUP BY p.Category
ORDER BY Total_Revenue DESC;

-- Top five warehouses by revenue.
SELECT Warehouse_ID, SUM(Revenue) AS Total_Revenue
FROM Fact_Orders
GROUP BY Warehouse_ID
ORDER BY Total_Revenue DESC
LIMIT 5;

-- Sales by customer region.
SELECT c.Customer_Region, SUM(o.Revenue) AS Total_Revenue
FROM Fact_Orders AS o
JOIN Dim_Customer AS c ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_Region
ORDER BY Total_Revenue DESC;

-- Top ten customer countries by revenue.
SELECT c.Customer_Country, SUM(o.Revenue) AS Total_Revenue
FROM Fact_Orders AS o
JOIN Dim_Customer AS c ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_Country
ORDER BY Total_Revenue DESC
LIMIT 10;

-- Sales by customer segment.
SELECT c.Customer_Segment, SUM(o.Revenue) AS Total_Revenue
FROM Fact_Orders AS o
JOIN Dim_Customer AS c ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_Segment
ORDER BY Total_Revenue DESC;
