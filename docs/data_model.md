# Data Model Architecture & Enterprise Modeling Strategy

This document details the data architecture of the **Sales-Analytics-PowerBI** project, explaining the current single-table structure and how it scales into an enterprise Star Schema.

---

## 1. Current Architecture: Flat Model

In the current scope of this portfolio project, data is contained in a single consolidated fact/dimension table named `Sales Data`:

```
┌────────────────────────────────────────────────────────┐
│                      Sales Data                        │
├────────────────────────────────────────────────────────┤
│ [PK] Order ID                                          │
│ Customer Name, Email                                   │
│ Region                                                 │
│ Product                                                │
│ Order Date, Delivery Date                              │
│ Quantity, Unit Price                                   │
│ Status, Payment Method, Feedback Score                 │
├────────────────────────────────────────────────────────┤
│ [Measures]                                             │
│ - Total Sales                                          │
│ - Total Orders                                         │
│ - Total Quantity                                       │
│ - Average Order Value                                  │
│ - Delivered Orders, Cancelled Orders, etc.             │
└────────────────────────────────────────────────────────┘
```

### Why a Single Table for this Scope?
1. **Low Cardinality & Volume**: With 20 transactions, a consolidated table operates with zero cross-table relationship overhead in Power BI's VertiPaq memory engine.
2. **Simplified Ingestion**: Minimizes Power Query ETL pipeline complexity for foundational practice and demonstrative purposes.
3. **Built-in Power BI Auto Date Hierarchy**: Allows date slicing by Year, Quarter, Month, and Day directly from `Order Date`.

---

## 2. Enterprise Progression: Transitioning to Star Schema

In production enterprise scenarios (handling millions of transactions across multi-year histories), normalising into a dimensional **Star Schema** provides critical benefits:

```
          ┌─────────────────────┐
          │     Dim_Customer    │
          ├─────────────────────┤
          │ [PK] CustomerKey    │
          │ Customer Name       │
          │ Email               │
          └──────────┬──────────┘
                     │ 1
                     │ 
                     │ *
┌────────────────┐   │   ┌─────────────────────┐   *   │ 1 ┌────────────────┐
│   Dim_Region   │───┼──▶│     Fact_Sales      │◀──────┼───│  Dim_Product   │
├────────────────┤ 1 │ * ├─────────────────────┤       │   ├────────────────┤
│ [PK] RegionKey │   │   │ [PK] Order ID       │       └───│ [PK] ProductKey│
│ Region Name    │   │   │ [FK] CustomerKey    │           │ Product Name   │
└────────────────┘   │   │ [FK] ProductKey     │           │ Unit Price     │
                     │   │ [FK] RegionKey      │           └────────────────┘
                     │   │ [FK] OrderDateKey   │
                     │   │ Quantity            │
                     │   │ Status, Payment     │
                     │   └──────────▲──────────┘
                     │              │ *
                     │              │ 
                     │              │ 1
          ┌──────────┴──────────────┴──────────┐
          │              Dim_Date              │
          ├────────────────────────────────────┤
          │ [PK] DateKey (YYYYMMDD)            │
          │ Date, Year, Month, MonthName       │
          │ Quarter, Fiscal Year, Weekday      │
          └────────────────────────────────────┘
```

### Architectural Advantages of Star Schema:
* **High Compression Ratio**: Repetitive text attributes (e.g. `Laptop`, `North`) are stored once in dimension dictionaries, allowing fact tables to hold lean 4-byte surrogate integer keys.
* **Optimized Filter Context**: 1-to-Many single-directional filter propagation prevents circular dependencies, ambiguity, and bidirectional performance degradation.
* **Standard Date Dimension**: Enables advanced Time Intelligence functions (`SAMEPERIODLASTYEAR`, `DATEADD`, `TOTALYTD`) without depending on default auto-generated hidden date tables.
