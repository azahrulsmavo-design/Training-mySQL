# TechCorp SQL & Power BI Training Manual

## 📌 Introduction
Welcome to your 4-Day Intensive Training. This program is designed to transform you into a job-ready BI Analyst by simulating a real-world retail scenario. You will work with "messy" data, clean it using SQL, and build an interactive dashboard in Power BI.

## 📂 Project Structure
*   **`setup.sql`**: Run this first! It creates the database and loads the raw (dirty) data.
*   **`SQL_Solutions.sql`**: Contains the answer key for your daily SQL exercises.
*   **`Date.csv`**: A helper file for Power BI time intelligence.
*   **`SQL_PowerBI_Training_Plan.md`**: The curriculum overview.

---

## 📖 Data Dictionary
We are using the **TechCorp Retail Dataset**. It follows a **Star Schema** structure.

### 1. `Orders` (Fact Table)
Contains transactional sales data. **Note: This table contains intentional data quality errors.**
*   `OrderID`: Unique identifier for the order (Primary Key).
*   `OrderDate`: Date the order was placed.
*   `CustomerID`: ID of the customer (Foreign Key).
*   `ProductID`: ID of the product (Foreign Key).
*   `Quantity`: Number of units sold.
*   `SalesAmount`: Total revenue for this line item.
*   `Region`: The region where the sale occurred (e.g., North, East).

### 2. `Products` (Dimension Table)
*   `ProductID`: Unique product ID.
*   `Category`: High-level category (Electronics, Furniture).
*   `SubCategory`: Specific product type.
*   `ProductName`: Name of the item.
*   `UnitCost`: Manufacturing cost per unit.

### 3. `Customers` (Dimension Table)
*   `CustomerID`: Unique customer ID.
*   `CustomerName`: Full name.
*   `Segment`: Customer type (Consumer, Corporate).
*   `JoinDate`: Date the customer registered.

---

## 🗓️ Training Roadmap (How to Study)


### 🐳 Docker Setup (Optional)
If you prefer using Docker instead of installing PostgreSQL locally:
1.  Ensure Docker Desktop is running.
2.  Open a terminal in this folder.
3.  Run: `docker-compose up -d`
4.  Data will be automatically loaded!
5.  Connect using:
    *   **Host**: localhost
    *   **Port**: 5432
    *   **User**: user
    *   **Password**: password
    *   **Database**: training_db

### ✅ Phase 1: Setup (Manual Method)
1.  Open your SQL Tool (pgAdmin / DBeaver).
2.  Open `setup.sql`.
3.  Run the script to create the tables.
4.  Verify by running: `SELECT * FROM Orders;`


### ✅ Phase 2: SQL Mastery (Day 1 & 2)
**Goal**: Learn to extract and clean data.

**Step 1: Data Quality Check (Module 0)**
*   *Challenge*: Find orders with no matching customer. Find duplicate Order IDs.
*   *Action*: Write queries to identify these "dirty" records.
*   *Reference*: See Module 0 in `SQL_Solutions.sql`.

**Step 2: Analysis & Aggregation (Module 1-3)**
*   *Challenge*: Calculate total revenue per Region. Find the most profitable Category.
*   *Action*: Practice `GROUP BY`, `HAVING`, and `JOIN`.

**Step 3: Advanced Cleaning (Module 4)**
*   *Challenge*: Create a clean dataset for Power BI.
*   *Action*: Write the "Capstone Part A" query to remove duplicates and orphans.

**Step 4: LeetCode Challenge (Bonus)**
*   *Challenge*: **Rising Temperature (LeetCode 197)**. Find all dates' Ids with higher temperatures compared to its previous dates (yesterday).
*   *Action*: Write a query using `JOIN` and `DATE_ADD()` (or equivalent date function).
*   *Data*: Use the `Weather` table in `setup.sql`.
*   *Reference*: See the solution at the end of `SQL_Solutions.sql`.

### ✅ Phase 3: Power BI Implementation (Day 3 & 4)
**Goal**: Build the "Quarterly Business Review" Dashboard.

**Step 1: Connect & Model**
*   Import the result of your "Clean" SQL query (or the `dataset/Orders.csv` if preferred).
*   Import `Date.csv` as your Calendar table.
*   Create Relationships (verify One-to-Many).

**Step 2: DAX Measures**
*   Create measures for `Total Revenue`, `Total Profit`, `YoY Growth%`.
*   *Tip*: Use `CALCULATE` and `SAMEPERIODLASTYEAR`.

**Step 3: Visualization**
*   Build the dashboard following the **[Capstone Guide](file:///C:/Users/Azahr/.gemini/antigravity/brain/e1fa348c-5af9-4a4e-aaee-ad020aa69c8a/PowerBI_Capstone_Guide.md)**.
*   Verify your insights (e.g., "Which region is underperforming?").

---

## ❓ FAQ
*   **Why are there two 'North' regions?**
    *   This is a data quality test! You need to assume `North` and `north` should be treated as the same.
*   **How do I calculate Profit?**
    *   Profit = `SalesAmount - (Quantity * UnitCost)`. You will need to JOIN `Orders` and `Products`.
