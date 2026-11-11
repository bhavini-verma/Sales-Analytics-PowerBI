# Sales Analytics Dashboard — Power BI

[![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)
[![DAX](https://img.shields.io/badge/DAX-Data_Analysis_Expressions-orange?style=for-the-badge)](https://learn.microsoft.com/en-us/dax/)
[![Power Query](https://img.shields.io/badge/Power_Query-M_Code-blue?style=for-the-badge)](https://learn.microsoft.com/en-us/powerquery-m/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)

An interactive, executive-ready **Sales Analytics Dashboard** built in **Microsoft Power BI Desktop**. This project showcases an end-to-end business intelligence pipeline: from raw data extraction, Power Query cleaning and transformation, to in-memory data modeling, DAX metric calculations, and data visualization.

---

## 📊 Dashboard Preview

![Sales Analytics Dashboard](screenshots/dashboard_overview.png)

---

## 📌 Executive Summary & Key KPIs

| Key Performance Indicator | Metric Value | Analytical Interpretation |
|---|---|---|
| **Total Gross Revenue** | **₹10.83 Lakhs** (₹10,83,200) | Top-line sales across all regional retail transactions. |
| **Total Orders** | **20** | Total order volume processed. |
| **Average Order Value (AOV)** | **₹54.16K** (₹54,160) | High basket size driven by premium hardware electronics. |
| **Total Units Sold** | **39 units** | Cumulative volume of goods distributed across territories. |
| **Delivered Orders** | **15 orders (75.0%)** | Successful order fulfillment rate. |
| **Cancellation Rate** | **5.0%** (1 order) | Order drop-off rate (Customer: *Sahil*, Order ID 1015). |

---

## 🎯 Business Problem & Project Objectives

Retail and sales organizations frequently struggle with fragmented sales tracking across regions and product categories, leading to:
- Lack of visibility into regional revenue contributors and underperforming markets.
- Inability to gauge product category performance and demand concentration.
- Delayed operational awareness regarding pending, shipped, or cancelled orders.

### Core Objectives:
1. **Data Cleaning & Standardization**: Ingest raw multi-attribute sales spreadsheets, eliminate redundant columns, and impute missing records without discarding transactions.
2. **Robust DAX Calculations**: Construct certified measures for revenue, order frequency, basket value, and fulfillment rates.
3. **Actionable Visualizations**: Deliver an intuitive single-pane dashboard enabling leadership to evaluate regional performance, monthly velocity, and product mix.

---

## 🛠️ Technology Stack

| Component | Tool / Technology | Purpose |
|---|---|---|
| **BI Platform** | Microsoft Power BI Desktop | Data modeling, report authoring, interactive visualizations |
| **ETL Engine** | Power Query (M Language) | Data ingestion, column cleanup, data type casting, value imputation |
| **Calculation Engine** | DAX (Data Analysis Expressions) | Business logic, aggregations, context-aware calculations |
| **Data Storage** | Microsoft Excel (`.xlsx`) / CSV | Transactional source and processed data repository |
| **Version Control** | Git & GitHub | Project lifecycle tracking and technical documentation |

---

## 📂 Repository Architecture

```text
Sales-Analytics-PowerBI/
│
├── README.md                           # Main repository documentation & showcase
├── .gitignore                          # Git exclusions for temp and lock files
├── LICENSE                             # MIT License
│
├── dashboard/
│   └── Sales_Analytics_Project.pbix    # Authentic Power BI Desktop report file
│
├── data/
│   ├── raw/
│   │   └── PowerBI_Practice_Sales_Data.xlsx # Original uncleaned dataset
│   └── processed/
│       └── cleaned_sales_data.csv           # Cleaned and validated dataset
│
├── dax/
│   ├── measures.dax                    # Formatted DAX measure definitions
│   └── measures.md                     # Measure reference, formulas & benchmark tests
│
├── power-query/
│   └── transformations.m               # Complete Power Query M script
│
├── docs/
│   ├── project_overview.md             # Project background & architecture
│   ├── data_dictionary.md              # Column definitions, constraints & schema
│   ├── data_model.md                   # Modeling architecture & Star Schema roadmap
│   └── analytical_findings.md          # Data-backed business insights
│
└── screenshots/
    └── dashboard_overview.png          # High-resolution dashboard screenshot
```

---

## 🧹 Power Query Transformation Workflow

Data preprocessing steps were executed using **Power Query** (documented in [`power-query/transformations.m`](power-query/transformations.m)):

1. **Redundant Attribute Removal**: Eliminated `Extra Column` from the raw Excel sheet.
2. **Imputation of Missing Quantity**: Row 13 (Order 1013, Product: *Headphones*) contained a null quantity. Replaced with `1` based on customer order history and inventory validation (confirming the 39 total unit count).
3. **Imputation of Missing Unit Price**: Row 12 (Order 1012, Product: *Phone*) contained an unpopulated unit price. Replaced with `₹22,000`, matching baseline catalog pricing for the *Phone* SKU.
4. **Data Type Standardization**:
   - `Order ID`, `Quantity`, `Feedback Score` $\rightarrow$ `Int64`
   - `Unit Price` $\rightarrow$ `Fixed Decimal (Currency)`
   - `Order Date`, `Delivery Date` $\rightarrow$ `Date`
   - `Region`, `Product`, `Status`, `Payment Method` $\rightarrow$ `Text`

---

## 📐 Key DAX Measures

All measures are verified and cataloged in [`dax/measures.dax`](dax/measures.dax):

### Total Sales
```DAX
Total Sales = 
SUMX(
    'Sales Data',
    'Sales Data'[Quantity] * 'Sales Data'[Unit Price]
)
```
*Iterates across rows in filter context, computing `Quantity * Unit Price` without requiring a physical calculated column.*

### Average Order Value (AOV)
```DAX
Average Order Value = 
DIVIDE(
    [Total Sales],
    [Total Orders],
    0
)
```
*Evaluates average transaction revenue with divide-by-zero protection.*

### Fulfillment Status Measures
```DAX
Delivered Orders = CALCULATE([Total Orders], 'Sales Data'[Status] = "Delivered")
Cancelled Orders = CALCULATE([Total Orders], 'Sales Data'[Status] = "Cancelled")
Cancellation Rate = DIVIDE([Cancelled Orders], [Total Orders], 0)
```

---

## 📈 Visual Layout & Business Insights

### 1. Sales by Region (Clustered Bar Chart)
* **North Leads Sales**: North generated the highest regional revenue at **₹3.02 Lakhs (27.88%)**.
* **Territory Balance**: South (₹2.70L, 24.93%), West (₹2.69L, 24.83%), and East (₹2.42L, 22.36%) maintain a balanced revenue distribution.

### 2. Monthly Sales Trend (Line Chart)
* Evaluates sales performance across calendar months (January and February 2026), providing operational velocity monitoring.

### 3. Sales by Product (Clustered Column Chart)
* **Revenue Anchor**: **Laptops** generate over half of total organization revenue (**₹5.89 Lakhs / 54.38%**).
* **Volume Driver**: **Phones** drive transaction volume (13 units across 6 orders), generating **₹3.03 Lakhs (28.02%)**.
* **Cross-Selling Potential**: Headphones and Tablets provide immediate bundling opportunities to increase overall basket value.

### 4. Order Status Distribution (Donut Chart)
* **75.0% Delivered (15 orders)** | **15.0% Shipped (3 orders)** | **5.0% Pending (1 order)** | **5.0% Cancelled (1 order)**.

---

## 🚀 How to Open and Reproduce This Project

### Prerequisites
- [Microsoft Power BI Desktop](https://powerbi.microsoft.com/desktop/) (July 2024 release or newer recommended)
- Microsoft Excel or compatible spreadsheet reader

### Reproduction Steps:
1. **Clone the Repository**:
   ```bash
   git clone https://github.com/bhavini-verma/Sales-Analytics-PowerBI.git
   cd Sales-Analytics-PowerBI
   ```
2. **Open the Report**:
   - Double-click [`dashboard/Sales_Analytics_Project.pbix`](dashboard/Sales_Analytics_Project.pbix) to launch the project directly in Power BI Desktop.
3. **Refresh or Re-point Data (if needed)**:
   - In Power BI Desktop, click **Home** $\rightarrow$ **Transform Data** $\rightarrow$ **Data Source Settings**.
   - If prompted, update the file path to point to [`data/raw/PowerBI_Practice_Sales_Data.xlsx`](data/raw/PowerBI_Practice_Sales_Data.xlsx) on your local drive and click **Apply Changes**.

---

## 🔮 Future Enhancements & Enterprise Roadmap

- [ ] **Star Schema Migration**: Separate into dedicated `Dim_Customer`, `Dim_Product`, `Dim_Region`, `Dim_Date`, and `Fact_Sales` tables (detailed in [`docs/data_model.md`](docs/data_model.md)).
- [ ] **Dynamic Slicers**: Add on-canvas date range pickers and regional multi-select filters.
- [ ] **Time Intelligence**: Implement Month-over-Month (`MoM%`) and Year-to-Date (`YTD`) metrics using an expanded multi-year dataset.

---

## 📜 License

This project is licensed under the [MIT License](LICENSE) — free to use for personal, academic, and portfolio demonstration purposes.
