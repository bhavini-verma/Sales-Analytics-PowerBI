# Technical Project Overview & Architecture

## 1. Project Background

The **Sales-Analytics-PowerBI** project is an end-to-end business intelligence solution engineered to evaluate sales performance, revenue drivers, customer behavior, and fulfillment status across regional distribution markets.

This project demonstrates the complete modern data analytics lifecycle:
1. **Raw Data Ingestion**: Importing uncleaned transactional spreadsheets (`.xlsx`).
2. **Data Transformation & Cleaning**: Using Power Query (M Language) to clean headers, enforce strong typing, drop redundant attributes, and handle missing values without dropping critical transaction records.
3. **Data Modeling**: Structuring data in Power BI Desktop's in-memory columnar database (VertiPaq engine).
4. **Analytical Calculation Engine**: Writing optimized DAX measures utilizing filter context modification, iterators (`SUMX`), and safe division (`DIVIDE`).
5. **Interactive UI / UX**: Developing an intuitive, executive-ready dashboard visual hierarchy answering clear business questions.

---

## 2. Technical Stack

* **Reporting & Modeling**: Microsoft Power BI Desktop
* **Data Preparation / ETL**: Power Query & M Engine
* **Calculations & Analytics**: DAX (Data Analysis Expressions)
* **Data Store**: Microsoft Excel (`.xlsx`), Processed CSV (`.csv`)
* **Version Control**: Git & GitHub

---

## 3. Project Directory Map

```text
Sales-Analytics-PowerBI/
│
├── README.md                           # Main repository documentation & showcase
├── .gitignore                          # Git exclusions for temp and lock files
├── LICENSE                             # MIT License
│
├── dashboard/
│   └── Sales_Analytics_Project.pbix    # Core Power BI Desktop report & data model
│
├── data/
│   ├── raw/
│   │   └── PowerBI_Practice_Sales_Data.xlsx # Original raw Excel workbook
│   └── processed/
│       └── cleaned_sales_data.csv           # Validated, transformed CSV data
│
├── dax/
│   ├── measures.dax                    # Clean, formatted DAX measure formulas
│   └── measures.md                     # Measure reference, logic & mathematical tests
│
├── power-query/
│   └── transformations.m               # Complete Power Query M script
│
├── docs/
│   ├── project_overview.md             # Architecture & tech stack overview
│   ├── data_dictionary.md              # Column definitions, types & constraints
│   ├── data_model.md                   # Data model architecture & Star Schema roadmap
│   └── analytical_findings.md          # Data-backed business insights & findings
│
└── screenshots/
    └── dashboard_overview.png          # High-resolution report view
```
