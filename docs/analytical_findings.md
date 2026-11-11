# Business Findings & Executive Analytics

This report provides analytical insights derived from the **Sales-Analytics-PowerBI** dashboard. Every insight is supported by verified mathematical calculations on the underlying 20-order sales dataset.

---

## 1. Executive Summary

| Executive KPI | Value | Business Interpretation |
|---|---|---|
| **Total Gross Revenue** | **₹10,83,200** (~₹10.83 Lakhs) | Healthy initial run rate across 20 orders in Q1 2026. |
| **Total Orders Fulfilled/Placed** | **20** | Consistent order placement across all 4 operational regions. |
| **Average Order Value (AOV)** | **₹54,160** | High ticket average driven by premium hardware sales (Laptops & Phones). |
| **Total Inventory Units Sold** | **39 Units** | Average basket size of 1.95 items per order. |
| **Order Fulfillment Rate** | **75.0%** (15 / 20) | Strong fulfillment rate with 15 successfully delivered orders. |
| **Cancellation Rate** | **5.0%** (1 / 20) | Low cancellation rate with only 1 order cancelled. |

---

## 2. Regional Performance Analysis

```
Region Sales Breakdown:
North:  ₹3,02,000 (27.88%)  ██████████████
South:  ₹2,70,000 (24.93%)  ████████████
West:   ₹2,69,000 (24.83%)  ████████████
East:   ₹2,42,200 (22.36%)  ███████████
```

### Key Regional Findings:
1. **North Region Dominance**: North leads overall sales at **₹3,02,000 (27.88%)**, propelled by high-volume laptop orders (e.g. Order 1001, 1011).
2. **Balanced Regional Distribution**: Sales distribution across South (24.93%), West (24.83%), and East (22.36%) is remarkably balanced, with each region contributing roughly a quarter of overall revenue.
3. **East Region Growth Opportunity**: East is currently the lowest-grossing territory (₹2,42,200), primarily due to lower average transaction counts (4 orders). Targeted promotional campaigns in East could boost order frequency.

---

## 3. Product Portfolio Analysis

| Product Category | Orders Placed | Units Sold | Total Revenue (₹) | % Contribution | Average Price Point |
|---|---|---|---|---|---|
| **Laptop** | 7 | 10 | ₹5,89,000 | **54.38%** | ₹58,900 |
| **Phone** | 6 | 13 | ₹3,03,500 | **28.02%** | ₹23,346 |
| **Tablet** | 4 | 6 | ₹1,54,000 | **14.22%** | ₹25,667 |
| **Headphones** | 3 | 10 | ₹36,700 | **3.39%** | ₹3,670 |

### Key Product Findings:
1. **The Laptop Engine**: Laptops generate more than half of the organization's entire top-line revenue (**54.38%**), despite representing only 25.6% of physical units sold.
2. **Phone Volume**: Phones serve as the secondary revenue pillar (**28.02%**) and the highest volume electronics category (13 units sold).
3. **Accessories as Margin Attachments**: Headphones exhibit the lowest revenue contribution (**3.39%**), presenting an upsell bundling opportunity (e.g., offering discounted headphones with every Laptop/Phone transaction).

---

## 4. Fulfillment & Operational Monitoring

* **Delivered**: 15 orders (75.0%)
* **Shipped (In-Transit)**: 3 orders (15.0%)
* **Pending**: 1 order (5.0%)
* **Cancelled**: 1 order (5.0%) — Customer *Sahil* (Order 1015, North, Phone).

**Recommendation**: Post-cancellation root cause analysis should be automated for cancelled orders to identify whether drop-offs are related to delivery lead times or payment friction.
