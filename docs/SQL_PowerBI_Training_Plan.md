# SQL & Power BI Training Concept Plan (Revised)
## 1. Dataset Overview: "TechCorp Retail Sales"
We will use an expanded "Dirty" dataset to simulate real-world BI scenarios.

### Schema Structure (Star Schema)
1.  **`Orders` (Fact Table)**: Transactional data with quality issues.
    *   `OrderID`, `OrderDate`, `CustomerID`, `ProductID`, `Quantity`, `SalesAmount` (Revenue), `Region`.
    *   *Quality Issues*: Duplicate rows, Nulls, Missing Foreign Keys (Orphans), Inconsistent casing ("East" vs "east").
2.  **`Products` (Dimension)**: Product details.
    *   `ProductID`, `Category`, `SubCategory`, `ProductName`, `UnitCost`.
3.  **`Customers` (Dimension)**: Customer details.
    *   `CustomerID`, `CustomerName`, `Segment`, `JoinDate`.
4.  **`Date` (Dimension)**: **[NEW]** Calendar table for Time Intelligence.
    *   `DateKey`, `Year`, `Month`, `MonthName`, `Quarter`.

---

## 2. SQL Training Curriculum
**Goal**: Mastery of data extraction, **cleaning**, and preparation.

### Module 0: Data Profiling & Quality (The "Sanity Check") **[NEW]**
*   **Concepts**:
    *   Check for Duplicates: `COUNT(*)` vs `COUNT(DISTINCT)`.
    *   Identify NULLs: `WHERE column IS NULL`.
    *   Find Orphans (Missing FK): `LEFT JOIN ... WHERE right_table.id IS NULL`.
    *   Standardization: `UPPER()`, `LOWER()`, `TRIM()`.
*   **Practice**:
    *   "Find all Orders where the CustomerID does not exist in the Customers table."
    *   "Count how many duplicate OrderIDs exist."

### Module 1: Foundations (The "Basic Extraction")
*   **Concepts**: `SELECT`, `FROM`, `DISTINCT`, `WHERE`.
*   **Practice**:
    *   "List unique standardized Regions (e.g., all 'East')."

### Module 2: Aggregation & Grouping
*   **Concepts**: `GROUP BY`, `SUM`, `COUNT`, `HAVING`.
*   **Practice**:
    *   "Calculate Total Revenue per Region."

### Module 3: Multi-Table Analysis & Logic
*   **Concepts**: `INNER JOIN` (Analysis) vs `LEFT JOIN` (Auditing), `COALESCE`.
*   **Practice**:
    *   "Calculate Profit: `SUM(Orders.SalesAmount - (Orders.Quantity * Products.UnitCost))`."
    *   "List all interactions, replacing NULL Region with 'Unknown' using `COALESCE`."

### Module 4: Advanced Analytics
*   **Concepts**: Window Functions (`RANK`, `ROW_NUMBER` for deduping).
*   **Practice**:
    *   "Remove duplicate rows using `ROW_NUMBER() OVER(PARTITION BY OrderID...)`."

---

## 3. Power BI Training Curriculum
**Goal**: Building a robust Data Model and meaningful Dashboard.

### Module 1: ETL & Power Query
*   **Task**: Connect & Clean.
*   **Concepts**:
    *   Handling "Dirty" text (Region: "East" vs "east").
    *   Filtering out NULLs/Errors.
*   **Practice**: Standardize Region column to Title Case.

### Module 2: Data Modeling (The "Core")
*   **Task**: Star Schema construction.
*   **Concepts**:
    *   **Relationships**: Fact to Dimensions (One-to-Many).
    *   **Date Table**: Mark as Date Table, connect to `OrderDate`.
    *   **Cardinality**: Understand why duplicates in Dimensions break models.

### Module 3: DAX (Measures vs Columns)
*   **Task**: Business Logic.
*   **Concepts**: Evaluation Context, Time Intelligence.
*   **Practice**:
    *   `Total Revenue = SUM(Orders[SalesAmount])`
    *   `Total Profit = SUMX(Orders, Orders[SalesAmount] - RELATED(Products[UnitCost]) * Orders[Quantity])`
    *   `YoY Growth % = DIVIDE([Total Revenue] - [Revenue LY], [Revenue LY])`

### Module 4: Visualization & Storytelling
*   **Task**: Dashboarding.
*   **Concepts**: Drill-downs, Slicers (Year/Quarter), KPIS cards.

---

## 4. Integration Project (Capstone)
**Scenario**: "The CEO wants a Quarterly Business Review (QBR) dashboard."

### Part A: SQL (Data Prep)
*   Write a query to extract a clean, validated dataset (excluding orphans/duplicates) summarizing **Monthly Sales by Category**.

### Part B: Power BI (Dashboard)
*   **One-Page Dashboard Requirements**:
    1.  **KPIs**: Total Revenue, Total Profit, Total Orders, Profit Margin %.
    2.  **Trend**: Quarterly Revenue Trend (Line Chart).
    3.  **Breakdown**: Bar chart of Revenue by Region & Category.
    4.  **Insight**: Text box with 3 key takeaways (e.g., "East region is driving 60% of profit").
*   *Bonus*: simple Next Quarter Forecast.
