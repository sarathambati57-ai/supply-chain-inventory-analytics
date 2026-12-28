# Supply Chain & Inventory Analytics

An analytics project exploring supply chain performance and inventory through dashboards and SQL queries. The original work used Excel, Power BI, Tableau and SQL to examine sales, stock, suppliers and delivery.

## Dashboard focus
Inventory: sales trends and growth, stock units and value, stock health, categories, warehouses and customer regions. Supply chain: orders, revenue, on-time delivery, lead time, fill rate, shipping cost and supplier performance.

## Privacy and scope
Original source rows and data-bearing screenshots are excluded. The original Excel dashboard and packaged Tableau workbooks are not included; they still require privacy review. The presentation uses placeholders in place of data-bearing images.

## Repository contents
- `Supply-Chain-Inventory-Template.pbit`: Power BI report and model template without imported source rows.
- `Supply-Chain-Data-Schema.xlsx`: header-only source structures, not the original Excel dashboard.
- `Inventory.sql` and `Supply_Chain.sql`: KPI queries; adapt schema names and fixed date criteria to your database.
- `Supply-Chain-Analytics-Privacy-Edition.pptx`: project overview with privacy placeholders.
- Two `PowerBI-*-Layout-No-Data.png` files: empty report layouts, not performance results.
## Power BI setup
Open the PBIT in Power BI Desktop. Its source points to `C:\SupplyChain\data.xlsx`; provide a compatible workbook there or change the source in Data source settings. The schema workbook has headers only: Dim_Customer is a named table and the other sources are worksheets. Use a separate compatible workbook with permitted data and refresh.

The template has a fixed 2023-2024 calendar and date filters that may need adjustment. It has not been validated with a populated replacement dataset. With no rows, the sales-growth formula can show -100%; that card is omitted from the inventory layout image.

## Dashboard layouts
These screenshots show structure only, with no source data.

![Inventory layout without data](PowerBI-Inventory-Layout-No-Data.png)

![Supply chain layout without data](PowerBI-Supply-Layout-No-Data.png)
