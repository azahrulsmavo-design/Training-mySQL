# Power BI Capstone Guide: Quarterly Business Review Assessment

## 1. Prerequisites
Before starting this dashboard, ensure you have:
1.  Completed the SQL cleaning module.
2.  exported the "Cleaned Dataset" (Result of Capstone Part A) to a CSV or have the SQL query ready to use in "Get Data".

## 2. Load and Transform (Power Query)
1.  **Get Data**: Connect to your source (PostgreSQL Database or the CSV export).
2.  **Transform Data**:
    *   Check column data types:
        *   `SalesAmount`, `Profit`: Decimal Number.
        *   `OrderDate`: Date.
        *   `Region`, `Category`: Text.
    *   **Sanity Check**: Ensure no `null` values in key columns.

## 3. Data Modeling
1.  **Import Date Table**: Load the `Date.csv` file.
2.  **Mark as Date Table**:
    *   Right-click `Date` table -> "Mark as Date Table" -> Select `DateKey` or `Date` column (must be unique).
3.  **Relationships**:
    *   Drag `Date[Date]` to `Orders[OrderDate]` (One-to-Many).
    *   *Note*: Since we are using a flat "Cleaned Dataset" from SQL, we might not have separate Product/Customer tables here. That is fine for this specific test. If you imported the raw tables (Orders, Products, Customers), ensure Star Schema relationships are active.

## 4. DAX Measures
Create a new table called `_Key Measures` to store these.

### Core Metrics
```dax
Total Revenue = SUM(Orders[SalesAmount])
```
```dax
Total Orders = COUNTROWS(Orders)
```
```dax
Total Profit = SUM(Orders[Profit])
```
```dax
Profit Margin % = DIVIDE([Total Profit], [Total Revenue], 0)
```

### Time Intelligence
```dax
Revenue QTD = TOTALQTD([Total Revenue], 'Date'[Date])
```
```dax
Revenue Last Quarter = CALCULATE([Total Revenue], DATEADD('Date'[Date], -1, QUARTER))
```
```dax
QoQ Growth % = 
VAR CurrentRev = [Total Revenue]
VAR PrevRev = [Revenue Last Quarter]
RETURN
    DIVIDE(CurrentRev - PrevRev, PrevRev)
```

## 5. Dashboard Building (One Page)
**Theme**: Use a dark, professional theme (e.g., "Innovate" or "Executive").

### Layout
1.  **Top Header**: Title "Quarterly Business Review", Logo, Date Slicer (Filter by Quarter).
2.  **Top Row (KPI Cards)**:
    *   Total Revenue (with small trendline if possible).
    *   Total Profit.
    *   Total Orders.
    *   Profit Margin % (Color code: Green if > 20%, Red if < 10%).
3.  **Middle Row**:
    *   **Left**: Line Chart "Revenue Trend by Quarter" (Axis: Date[Quarter], Values: Total Revenue).
    *   **Right**: Bar Chart "Revenue by Region & Category" (Axis: Region/Category, Values: Total Revenue).
4.  **Bottom Row**:
    *   **Insight Box**: A dynamic text box or manual text summarizing findings (e.g., "Q4 Revenue grew by 15% driven by Electronics").

## 6. Validation
*   Check if the **QoQ Growth** measure calculates correctly when you select "Q2 2024".
*   Verify that clicking a bar in the "Region" chart cross-filters the KPI cards.
