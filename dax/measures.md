# DAX Measures Reference & Mathematical Verification

This document provides technical documentation, formula logic, filter context behavior, and deterministic benchmark validation for all DAX measures implemented in the **Sales-Analytics-PowerBI** model.

---

## 1. Summary of DAX Measures

| Measure Name | Business Purpose | DAX Formula Pattern | Validated Result |
|---|---|---|---|
| **Total Sales** | Gross revenue across orders | `SUMX('Sales Data', [Quantity] * [Unit Price])` | **₹10,83,200** |
| **Total Orders** | Total transaction count | `COUNTROWS('Sales Data')` | **20** |
| **Total Quantity** | Total units sold | `SUM('Sales Data'[Quantity])` | **39** |
| **Average Order Value (AOV)** | Mean transaction ticket size | `DIVIDE([Total Sales], [Total Orders], 0)` | **₹54,160.00** |
| **Delivered Orders** | Count of fulfilled transactions | `CALCULATE([Total Orders], 'Sales Data'[Status] = "Delivered")` | **15** |
| **Shipped Orders** | Count of orders in transit | `CALCULATE([Total Orders], 'Sales Data'[Status] = "Shipped")` | **3** |
| **Pending Orders** | Count of awaiting orders | `CALCULATE([Total Orders], 'Sales Data'[Status] = "Pending")` | **1** |
| **Cancelled Orders** | Count of voided transactions | `CALCULATE([Total Orders], 'Sales Data'[Status] = "Cancelled")` | **1** |
| **Cancellation Rate** | Percentage of cancelled orders | `DIVIDE([Cancelled Orders], [Total Orders], 0)` | **5.0%** |
| **Delivery Rate** | Percentage of delivered orders | `DIVIDE([Delivered Orders], [Total Orders], 0)` | **75.0%** |

---

## 2. In-Depth Measure Breakdown

### 2.1 Total Sales

```DAX
Total Sales = 
SUMX(
    'Sales Data',
    'Sales Data'[Quantity] * 'Sales Data'[Unit Price]
)
```
* **Context Transition & Evaluation**: `SUMX` is an iterator function. Rather than creating a physical calculated column for `[Line Total]` (which would increase in-memory storage footprint in the VertiPaq engine), `SUMX` executes row-by-row iteration across the active filter context, computes `Quantity * Unit Price`, and sums the results.
* **Filter Context Behavior**: Dynamically slices by any attribute, including `Region`, `Product`, `Payment Method`, or `Order Date`.

---

### 2.2 Average Order Value (AOV)

```DAX
Average Order Value = 
DIVIDE(
    [Total Sales],
    [Total Orders],
    0
)
```
* **Safe Division**: The third parameter `0` prevents `NaN` or divide-by-zero errors when visual slicers filter out all transactions for a given segment.

---

### 2.3 Status Segmentation Measures

```DAX
Delivered Orders = 
CALCULATE(
    [Total Orders],
    'Sales Data'[Status] = "Delivered"
)

Cancelled Orders = 
CALCULATE(
    [Total Orders],
    'Sales Data'[Status] = "Cancelled"
)

Cancellation Rate = 
DIVIDE(
    [Cancelled Orders],
    [Total Orders],
    0
)
```
* **Filter Modification**: `CALCULATE` modifies the current filter context by injecting a filter on `'Sales Data'[Status]`.
* **Fulfillment Analysis**: With 15 delivered orders out of 20, the business boasts a **75% delivery completion rate** with a low **5% cancellation rate**.

---

## 3. Dimensional Breakdown Table (Verified Totals)

### By Region
| Region | Orders | Quantity | Total Sales (₹) | % of Total Sales |
|---|---|---|---|---|
| **North** | 6 | 10 | ₹3,02,000 | 27.88% |
| **South** | 5 | 8 | ₹2,70,000 | 24.93% |
| **West** | 5 | 15 | ₹2,69,000 | 24.83% |
| **East** | 4 | 6 | ₹2,42,200 | 22.36% |
| **Total** | **20** | **39** | **₹10,83,200** | **100.00%** |

### By Product
| Product | Orders | Quantity | Total Sales (₹) | % of Total Sales |
|---|---|---|---|---|
| **Laptop** | 7 | 10 | ₹5,89,000 | 54.38% |
| **Phone** | 6 | 13 | ₹3,03,500 | 28.02% |
| **Tablet** | 4 | 6 | ₹1,54,000 | 14.22% |
| **Headphones** | 3 | 10 | ₹36,700 | 3.39% |
| **Total** | **20** | **39** | **₹10,83,200** | **100.00%** |
