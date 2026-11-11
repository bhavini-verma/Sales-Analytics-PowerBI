# Data Dictionary: Sales-Analytics-PowerBI

This data dictionary outlines the schema, attributes, constraints, transformations, and business descriptions for the dataset utilized in the **Sales-Analytics-PowerBI** project.

---

## 1. Table Overview: `Sales Data`

* **Source File**: `data/raw/PowerBI_Practice_Sales_Data.xlsx` (Sheet1)
* **Processed Target**: `Sales Data` (in Power BI VertiPaq memory model)
* **Granularity**: 1 record per customer sales order transaction
* **Total Transactions**: 20 records

---

## 2. Attribute Specifications

| Column Name | Raw Data Type | Final Power BI Data Type | Nullable | Example Value | Description & Business Rules |
|---|---|---|---|---|---|
| **Order ID** | Integer | Whole Number (`Int64`) | No | `1001` | Unique primary transaction identifier. Continuous sequential numbering from 1001 to 1020. |
| **Customer Name** | String | Text (`string`) | No | `Rahul` | First name of customer placing the transaction. |
| **Email** | String | Text (`string`) | No | `rahul@gmail.com` | Customer communication email address. |
| **Region** | String | Text (`string`) | No | `North` | Geographic sales territory. Standard values: `North`, `South`, `East`, `West`. |
| **Product** | String | Text (`string`) | No | `Laptop` | Merchandise item ordered. Standard values: `Laptop`, `Phone`, `Tablet`, `Headphones`. |
| **Quantity** | Integer | Whole Number (`Int64`) | No (Cleaned) | `2` | Number of product units purchased. Missing value in row 13 imputed to `1`. |
| **Unit Price** | Decimal | Currency / Fixed Decimal | No (Cleaned) | `55000` | Selling price per single product unit in Indian Rupees (INR ₹). Missing value in row 12 imputed to `22000`. |
| **Order Date** | Date / Text | Date (`date`) | No | `2026-01-05` | Timestamp date on which customer placed order. Range: `2026-01-05` to `2026-02-22`. |
| **Delivery Date** | Date / Text | Date (`date`) | Yes | `2026-01-08` | Date of order arrival at customer destination. Null for cancelled orders. |
| **Status** | String | Text (`string`) | No | `Delivered` | Operational fulfillment state: `Delivered`, `Shipped`, `Pending`, `Cancelled`. |
| **Payment Method** | String | Text (`string`) | No | `UPI` | Payment instrument: `UPI`, `Card`, `Net Banking`. |
| **Feedback Score** | Integer | Whole Number (`Int64`) | Yes | `5` | Post-purchase customer rating on a 1–5 scale. |
| *Extra Column* | String | *Removed* | N/A | `Remove` | Incomplete/redundant helper column dropped during Power Query extraction. |

---

## 3. Data Cleaning & Imputation Protocol

1. **Drop Redundant Columns**: Column `Extra Column` removed during initial ingestion step.
2. **Imputation of Missing Unit Price (Row 12 / Order 1012)**:
   * **Target Order**: Customer *Meera*, Product *Phone*, Region *South*.
   * **Resolution**: Replaced null with `₹22,000`, matching baseline catalog pricing for the *Phone* SKU (e.g., Order 1002).
3. **Imputation of Missing Quantity (Row 13 / Order 1013)**:
   * **Target Order**: Customer *Dev*, Product *Headphones*, Region *East*.
   * **Resolution**: Replaced null with `1`, consistent with single unit transaction baseline and verified KPI total of 39 units.
